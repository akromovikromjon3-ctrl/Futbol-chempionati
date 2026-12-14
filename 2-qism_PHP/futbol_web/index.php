<?php
/**
 * index.php — Futbol chempionati (PHP + MySQL):
 *  4 ta tartibli oyna (tab):
 *   1) Qidirish (Futbolchi, Klub, Millat qidirish + Pozitsiya, Liga, Saralash; jadval qidirganda chiqadi)
 *   2) Barcha futbolchilar (253 ta futbolchini birdan ko'rish)
 *   3) Turnir jadvali (6 ta liga va 110 ta jamoa natijalari)
 *   4) Yangi futbolchi qo'shish / Tahrirlash
 *
 * Xavfsizlik: prepared statements, ORDER BY oq ro'yxat, htmlspecialchars (XSS), CSRF token.
 */
declare(strict_types=1);
session_start();
require_once __DIR__ . '/db.php';

/* ===================== 1. Yordamchi funksiyalar ===================== */

function e(mixed $v): string
{
    return htmlspecialchars((string)$v, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

function flash(string $msg, string $type = 'ok'): void
{
    $_SESSION['flash'] = ['msg' => $msg, 'type' => $type];
}

function url(array $params): string
{
    $params = array_filter($params, fn($v) => $v !== '' && $v !== null && $v !== 0);
    return 'index.php' . ($params ? '?' . http_build_query($params) : '');
}

function go(array $params = []): void
{
    header('Location: ' . url($params));
    exit;
}

function pul(int|string|float $n): string
{
    return number_format((float)$n, 0, '.', ' ');
}

function belgila(string $matn, string $q): string
{
    $safe = e($matn);
    if ($q === '') {
        return $safe;
    }
    $res = preg_replace('/' . preg_quote(e($q), '/') . '/iu', '<mark>$0</mark>', $safe);
    return $res ?? $safe;
}

/**
 * Jadval qatoridagi «Tahrirlash» va «O‘chirish» amallari blokini yaratadi.
 */
function renderActions(int $id, string $fullName, string $editHref, string $returnTab, string $csrf, array $keep = []): string
{
    $hidden = '';
    foreach ($keep as $k => $v) {
        if ($v !== '' && $v !== null && $v !== 0) {
            $hidden .= '<input type="hidden" name="' . e($k) . '" value="' . e($v) . '">';
        }
    }
    return '<div class="actions">'
        . '<a class="btn btn-sm btn-edit" href="' . e($editHref) . '">✏️ Tahrirlash</a>'
        . '<form class="inline-form" method="post" action="index.php" data-confirm="«' . e($fullName) . '» o‘chirilsinmi?">'
        . '<input type="hidden" name="csrf" value="' . e($csrf) . '">'
        . '<input type="hidden" name="action" value="delete">'
        . '<input type="hidden" name="id" value="' . e($id) . '">'
        . '<input type="hidden" name="return_tab" value="' . e($returnTab) . '">'
        . $hidden
        . '<button type="submit" class="btn btn-sm btn-del">🗑️ O‘chirish</button>'
        . '</form>'
        . '</div>';
}

/* ===================== 2. CSRF token ===================== */
if (empty($_SESSION['csrf'])) {
    $_SESSION['csrf'] = bin2hex(random_bytes(32));
}
$csrf = $_SESSION['csrf'];

/* ===================== 3. Saralash va pozitsiyalar ===================== */
$sortMap = [
    'id_asc'    => ['f.id ASC',                       'ID bo‘yicha'],
    'gol_desc'  => ['f.gollar DESC, f.narxi_eur DESC','Gollar: ko‘p (DESC)'],
    'narx_desc' => ['f.narxi_eur DESC',                'Narxi: kamayish (DESC)'],
    'narx_asc'  => ['f.narxi_eur ASC',                 'Narxi: o‘sish (ASC)'],
    'ism_asc'   => ['f.ism ASC, f.familiya ASC',       'Ism (A–Z)'],
    'raqam_asc' => ['f.raqam ASC',                     'Raqam bo‘yicha'],
];
$pozitsiyalar = ['Darvozabon', 'Himoyachi', 'Yarim himoyachi', 'Hujumchi'];

/* ===================== 4. Ma'lumotnomalar (ligalar, jamoalar, millatlar) ===================== */
$ligalar   = [];
$jamoalar  = [];
$jamoaIds  = [];
$millatlar = [];
$turnir    = [];
$oyinlar   = [];
$dbError   = null;

try {
    $resL = mysqli_query($conn, 'SELECT id, nomi, davlat FROM ligalar ORDER BY id ASC');
    $ligalar = mysqli_fetch_all($resL, MYSQLI_ASSOC);

    $resJ = mysqli_query($conn,
        'SELECT j.id, j.nomi, l.nomi AS liga_nomi
         FROM jamoalar j
         JOIN ligalar l ON j.liga_id = l.id
         ORDER BY l.id ASC, j.nomi ASC');
    $jamoalar = mysqli_fetch_all($resJ, MYSQLI_ASSOC);
    $jamoaIds = array_flip(array_map('intval', array_column($jamoalar, 'id')));

    $resM = mysqli_query($conn, 'SELECT DISTINCT millati FROM futbolchilar ORDER BY millati ASC');
    $millatlar = array_column(mysqli_fetch_all($resM, MYSQLI_ASSOC), 'millati');

    $resT = mysqli_query($conn,
        'SELECT t.liga_id, l.nomi AS liga_nomi, j.nomi AS jamoa_nomi,
                CONCAT(m.ism, " ", m.familiya) AS murabbiy,
                t.oyinlarsoni, t.galaba, t.durang, t.maglubiyat,
                t.urilgan_gol, t.otkazilgan_gol, t.toflar_farqi, t.ochko
         FROM turnir_jadvali t
         INNER JOIN jamoalar j ON t.jamoa_id = j.id
         INNER JOIN ligalar l ON t.liga_id = l.id
         LEFT JOIN murabbiylar m ON j.id = m.jamoa_id
         ORDER BY l.id ASC, t.ochko DESC, t.toflar_farqi DESC, t.urilgan_gol DESC');
    $turnir = mysqli_fetch_all($resT, MYSQLI_ASSOC);

    $resO = mysqli_query($conn,
        'SELECT o.id, o.liga_id, l.nomi AS liga_nomi,
                j1.nomi AS mezbon_nomi, j2.nomi AS mehmon_nomi,
                CONCAT(h.ism, " ", h.familiya) AS hakam_nomi,
                DATE_FORMAT(o.oyin_sanasi, "%Y-%m-%d %H:%i") AS oyin_vaqti,
                o.mezbon_gol, o.mehmon_gol, o.holati
         FROM oyinlar o
         INNER JOIN ligalar l ON o.liga_id = l.id
         INNER JOIN jamoalar j1 ON o.mezbon_jamoa_id = j1.id
         INNER JOIN jamoalar j2 ON o.mehmon_jamoa_id = j2.id
         LEFT JOIN hakamlar h ON o.hakam_id = h.id
         ORDER BY FIELD(o.holati, "Rejalashtirilgan", "Tugagan"), o.oyin_sanasi ASC, o.id ASC');
    $oyinlar = mysqli_fetch_all($resO, MYSQLI_ASSOC);
} catch (mysqli_sql_exception $ex) {
    error_log('[DB] ' . $ex->getMessage());
    $dbError = 'Ma’lumotlarni o‘qishda xatolik' . (DB_DEBUG ? ': ' . $ex->getMessage() : '.');
}

/* ===================== 5. POST: INSERT / UPDATE ===================== */
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action   = (string)($_POST['action'] ?? '');
    $postSrt  = (string)($_POST['sort'] ?? '');
    $postLig  = filter_var($_POST['liga'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]) ?: 0;
    $postPos  = (string)($_POST['pos'] ?? '');
    $keep     = [
        'q'    => trim((string)($_POST['q'] ?? '')),
        'club' => trim((string)($_POST['club'] ?? '')),
        'nat'  => trim((string)($_POST['nat'] ?? '')),
        'pos'  => in_array($postPos, $pozitsiyalar, true) ? $postPos : '',
        'liga' => $postLig ?: '',
        'sort' => isset($sortMap[$postSrt]) ? $postSrt : '',
    ];

    if (!hash_equals($csrf, (string)($_POST['csrf'] ?? ''))) {
        flash('Xavfsizlik tokeni eskirgan. Sahifani yangilab, qayta urinib ko‘ring.', 'err');
        go($keep);
    }

    try {
        if ($action === 'add' || $action === 'update') {
            $isAjaxAdd = ($action === 'add' && (string)($_POST['ajax_add'] ?? '') === '1');
            $maydonlar = [
                'ism'       => ['Ism', 50],
                'familiya'  => ['Familiya', 50],
                'pozitsiya' => ['Pozitsiya', 30],
                'millati'   => ['Millati', 50],
            ];
            $data    = [];
            $xatolar = [];

            foreach ($maydonlar as $nom => [$label, $max]) {
                $qiymat = trim((string)($_POST[$nom] ?? ''));
                if ($qiymat === '') {
                    $xatolar[] = "«{$label}» maydoni to‘ldirilmagan.";
                } elseif (mb_strlen($qiymat) > $max) {
                    $xatolar[] = "«{$label}» {$max} belgidan oshmasligi kerak.";
                }
                $data[$nom] = $qiymat;
            }

            $jamoaId = filter_var($_POST['jamoa_id'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
            if ($jamoaId === false || !isset($jamoaIds[$jamoaId])) {
                $jamoaText = mb_strtolower(trim((string)($_POST['jamoa_search'] ?? '')));
                $jamoaId   = false;
                if ($jamoaText !== '') {
                    foreach ($jamoalar as $jm) {
                        if (mb_strtolower($jm['nomi']) === $jamoaText) {
                            $jamoaId = (int)$jm['id'];
                            break;
                        }
                    }
                    if ($jamoaId === false) {
                        foreach ($jamoalar as $jm) {
                            if (str_contains(mb_strtolower($jm['nomi']), $jamoaText)) {
                                $jamoaId = (int)$jm['id'];
                                break;
                            }
                        }
                    }
                }
            }
            if ($jamoaId === false || !isset($jamoaIds[$jamoaId])) {
                $xatolar[] = 'To‘g‘ri jamoani tanlang.';
            }

            $raqamRaw = trim((string)($_POST['raqam'] ?? ''));
            if ($raqamRaw === '') {
                $raqam = 10;
            } else {
                $raqam = filter_var($raqamRaw, FILTER_VALIDATE_INT,
                    ['options' => ['min_range' => 1, 'max_range' => 99]]);
                if ($raqam === false) {
                    $xatolar[] = 'O‘yinchi raqami 1 dan 99 gacha bo‘lishi kerak.';
                }
            }

            $tugilgan = trim((string)($_POST['tugilgan_kuni'] ?? ''));
            if ($tugilgan === '') {
                $tugilgan = '2000-01-01';
            } else {
                $dt = DateTime::createFromFormat('Y-m-d', $tugilgan);
                if (!$dt || $dt->format('Y-m-d') !== $tugilgan) {
                    $xatolar[] = 'Tug‘ilgan sana YYYY-MM-DD formatida bo‘lishi kerak.';
                }
            }

            $narxMatn = str_replace([' ', ',', "\u{00A0}"], '', trim((string)($_POST['narxi_eur'] ?? '')));
            if ($narxMatn === '') {
                $narx = 0.0;
            } else {
                $narx = filter_var($narxMatn, FILTER_VALIDATE_FLOAT, ['options' => ['min_range' => 0]]);
                if ($narx === false || $narx > 9999999999) {
                    $xatolar[] = 'Narx 0 yoki undan katta son bo‘lishi kerak.';
                }
            }

            $gollarRaw = trim((string)($_POST['gollar'] ?? ''));
            if ($gollarRaw === '') {
                $gollar = 0;
            } else {
                $gollar = filter_var($gollarRaw, FILTER_VALIDATE_INT,
                    ['options' => ['min_range' => 0, 'max_range' => 999]]);
                if ($gollar === false) {
                    $xatolar[] = 'Gollar soni 0 dan 999 gacha butun son bo‘lishi kerak.';
                }
            }

            $id = 0;
            if ($action === 'update') {
                $id = filter_var($_POST['id'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
                if ($id === false) {
                    throw new InvalidArgumentException('Noto‘g‘ri ID.');
                }
            }

            if ($xatolar) {
                if ($isAjaxAdd) {
                    header('Content-Type: application/json; charset=utf-8');
                    echo json_encode(['ok' => false, 'error' => implode(' ', $xatolar)], JSON_UNESCAPED_UNICODE);
                    exit;
                }
                $_SESSION['old'] = $data + [
                    'jamoa_id'      => (string)($jamoaId ?: ($_POST['jamoa_id'] ?? '')),
                    'raqam'         => $raqamRaw,
                    'gollar'        => $gollarRaw,
                    'tugilgan_kuni' => $tugilgan,
                    'narxi_eur'     => (string)($_POST['narxi_eur'] ?? ''),
                ];
                flash(implode(' ', $xatolar), 'err');
                go($keep + ['tab' => 'form', 'edit' => $id]);
            }

            if ($action === 'add') {
                $stmt = mysqli_prepare($conn,
                    'INSERT INTO futbolchilar (jamoa_id, ism, familiya, pozitsiya, raqam, gollar, millati, tugilgan_kuni, narxi_eur)
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)');
                mysqli_stmt_bind_param($stmt, 'isssiissd',
                    $jamoaId, $data['ism'], $data['familiya'], $data['pozitsiya'],
                    $raqam, $gollar, $data['millati'], $tugilgan, $narx);
                mysqli_stmt_execute($stmt);
                $newId = mysqli_insert_id($conn);
                $msg = 'Yangi futbolchi qo‘shildi (ID: ' . $newId . ').';

                if ($isAjaxAdd) {
                    $stRow = mysqli_prepare($conn,
                        'SELECT f.id, f.jamoa_id, f.ism, f.familiya, f.pozitsiya, f.raqam, f.gollar,
                                f.millati, f.tugilgan_kuni, f.narxi_eur,
                                j.nomi AS jamoa_nomi, j.liga_id, l.nomi AS liga_nomi
                         FROM futbolchilar f
                         INNER JOIN jamoalar j ON f.jamoa_id = j.id
                         INNER JOIN ligalar l ON j.liga_id = l.id
                         WHERE f.id = ?');
                    mysqli_stmt_bind_param($stRow, 'i', $newId);
                    mysqli_stmt_execute($stRow);
                    $newRow = mysqli_fetch_assoc(mysqli_stmt_get_result($stRow));

                    $resStat = mysqli_query($conn, 'SELECT COUNT(*) AS soni, COALESCE(SUM(narxi_eur), 0) AS jami FROM futbolchilar');
                    $stData  = mysqli_fetch_assoc($resStat) ?: ['soni' => 0, 'jami' => 0];
                    $cnt     = (int)$stData['soni'];
                    $sum     = (float)$stData['jami'];
                    $avg     = $cnt ? ($sum / $cnt) : 0.0;

                    header('Content-Type: application/json; charset=utf-8');
                    echo json_encode([
                        'ok'          => true,
                        'msg'         => $msg,
                        'soni'        => $cnt,
                        'jami_fmt'    => pul($sum) . ' €',
                        'ortacha_fmt' => pul($avg) . ' €',
                        'row'         => $newRow,
                    ], JSON_UNESCAPED_UNICODE);
                    exit;
                }

                flash($msg);
                go($keep + ['tab' => 'form']);
            } else {
                $stmt = mysqli_prepare($conn,
                    'UPDATE futbolchilar
                        SET jamoa_id = ?, ism = ?, familiya = ?, pozitsiya = ?,
                            raqam = ?, gollar = ?, millati = ?, tugilgan_kuni = ?, narxi_eur = ?
                      WHERE id = ?');
                mysqli_stmt_bind_param($stmt, 'isssiissdi',
                    $jamoaId, $data['ism'], $data['familiya'], $data['pozitsiya'],
                    $raqam, $gollar, $data['millati'], $tugilgan, $narx, $id);
                mysqli_stmt_execute($stmt);
                flash('Futbolchi ma’lumotlari yangilandi.');
                $retTab = (string)($_POST['return_tab'] ?? 'search');
                go($keep + ($retTab === 'all' ? ['tab' => 'all'] : []));
            }
        } elseif ($action === 'delete') {
            $id = filter_var($_POST['id'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
            if ($id === false) {
                throw new InvalidArgumentException('Noto‘g‘ri ID.');
            }
            $stmt = mysqli_prepare($conn, 'DELETE FROM futbolchilar WHERE id = ?');
            mysqli_stmt_bind_param($stmt, 'i', $id);
            mysqli_stmt_execute($stmt);
            $deleted = mysqli_stmt_affected_rows($stmt) > 0;
            flash($deleted ? 'Futbolchi o‘chirildi (ID: ' . $id . ').' : 'Futbolchi topilmadi.', $deleted ? 'ok' : 'err');
            $retTab = (string)($_POST['return_tab'] ?? 'search');
            go($keep + ($retTab === 'all' ? ['tab' => 'all'] : []));
        }

        go($keep);
    } catch (InvalidArgumentException $ex) {
        flash($ex->getMessage(), 'err');
        go($keep);
    } catch (mysqli_sql_exception $ex) {
        error_log('[DB] ' . $ex->getMessage());
        flash('Ma’lumotlar bazasida xatolik yuz berdi' . (DB_DEBUG ? ': ' . $ex->getMessage() : '.'), 'err');
        go($keep);
    }
}

// Futbolchilarni (ism/familiya, klub, millat, pozitsiya, liga) bo'yicha olish
function fetchPlayers(mysqli $conn, string $qPlayer, string $qClub, string $qNat, string $pos, int $liga, string $orderBy): array
{
    $sql = 'SELECT f.id, f.jamoa_id, f.ism, f.familiya, f.pozitsiya, f.raqam, f.gollar,
                   f.millati, f.tugilgan_kuni, f.narxi_eur,
                   j.nomi AS jamoa_nomi, j.liga_id, l.nomi AS liga_nomi
            FROM futbolchilar f
            INNER JOIN jamoalar j ON f.jamoa_id = j.id
            INNER JOIN ligalar l ON j.liga_id = l.id
            WHERE 1=1';

    $types  = '';
    $params = [];

    if ($liga > 0) {
        $sql .= ' AND j.liga_id = ?';
        $types .= 'i';
        $params[] = $liga;
    }

    if ($pos !== '') {
        $sql .= ' AND f.pozitsiya = ?';
        $types .= 's';
        $params[] = $pos;
    }

    if ($qPlayer !== '') {
        $sql .= " AND (f.ism LIKE ? OR f.familiya LIKE ? OR CONCAT(f.ism, ' ', f.familiya) LIKE ?)";
        $pPrefix = addcslashes($qPlayer, '%_\\') . '%';
        $types .= 'sss';
        array_push($params, $pPrefix, $pPrefix, $pPrefix);
    }

    if ($qClub !== '') {
        $sql .= ' AND (j.nomi LIKE ? OR j.nomi LIKE ?)';
        $escapedClub = addcslashes($qClub, '%_\\');
        $cPrefix = $escapedClub . '%';
        $cWord   = '% ' . $escapedClub . '%';
        $types .= 'ss';
        array_push($params, $cPrefix, $cWord);
    }

    if ($qNat !== '') {
        $sql .= ' AND f.millati LIKE ?';
        $nPrefix = addcslashes($qNat, '%_\\') . '%';
        $types .= 's';
        $params[] = $nPrefix;
    }

    $sql .= " ORDER BY {$orderBy}";

    $stmt = mysqli_prepare($conn, $sql);
    if ($params) {
        mysqli_stmt_bind_param($stmt, $types, ...$params);
    }
    mysqli_stmt_execute($stmt);
    return mysqli_fetch_all(mysqli_stmt_get_result($stmt), MYSQLI_ASSOC);
}

function fetchStatsTotal(mysqli $conn): array
{
    $res = mysqli_query($conn, 'SELECT COUNT(*) AS soni, COALESCE(SUM(narxi_eur), 0) AS jami FROM futbolchilar');
    $row = mysqli_fetch_assoc($res) ?: ['soni' => 0, 'jami' => 0];
    $soni = (int)$row['soni'];
    $jami = (float)$row['jami'];
    return [$soni, $jami, $soni ? ($jami / $soni) : 0.0];
}

/* ===================== 6. GET: qidirish, filtr, saralash, tahrirlash ===================== */
$q         = trim((string)($_GET['q'] ?? ''));
$clubQ     = trim((string)($_GET['club'] ?? ''));
$natQ      = trim((string)($_GET['nat'] ?? ''));
$posQ      = (string)($_GET['pos'] ?? '');
if (!in_array($posQ, $pozitsiyalar, true)) {
    $posQ = '';
}
$liga      = filter_var($_GET['liga'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]) ?: 0;
$sort      = (string)($_GET['sort'] ?? 'id_asc');
if (!isset($sortMap[$sort])) {
    $sort = 'id_asc';
}
$orderBy   = $sortMap[$sort][0];
$hasSearch = ($q !== '' || $clubQ !== '' || $natQ !== '' || $posQ !== '' || $liga > 0);

// Jonli qidiruv uchun AJAX JSON javobi
if (isset($_GET['ajax']) && $_GET['ajax'] === 'players') {
    header('Content-Type: application/json; charset=utf-8');
    try {
        if ($hasSearch) {
            $ajaxRows = fetchPlayers($conn, $q, $clubQ, $natQ, $posQ, $liga, $orderBy);
            $cnt      = count($ajaxRows);
            $sum      = array_sum(array_map('floatval', array_column($ajaxRows, 'narxi_eur')));
            $avg      = $cnt ? ($sum / $cnt) : 0;
        } else {
            $ajaxRows = [];
            [$cnt, $sum, $avg] = fetchStatsTotal($conn);
        }
        echo json_encode([
            'ok'          => true,
            'hasSearch'   => $hasSearch,
            'soni'        => $cnt,
            'jami_fmt'    => pul($sum) . ' €',
            'ortacha_fmt' => pul($avg) . ' €',
            'rows'        => $ajaxRows,
        ], JSON_UNESCAPED_UNICODE);
    } catch (mysqli_sql_exception $ex) {
        http_response_code(500);
        echo json_encode(['ok' => false, 'error' => DB_DEBUG ? $ex->getMessage() : 'Xatolik'], JSON_UNESCAPED_UNICODE);
    }
    exit;
}

$flash = $_SESSION['flash'] ?? null;
$old   = $_SESSION['old'] ?? null;
unset($_SESSION['flash'], $_SESSION['old']);

$rows     = [];
$allRows  = [];
$editRow  = null;
$soni     = 0;
$jami     = 0.0;
$ortacha  = 0.0;

try {
    $editId = filter_var($_GET['edit'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    if ($editId) {
        $stmt = mysqli_prepare($conn,
            'SELECT id, jamoa_id, ism, familiya, pozitsiya, raqam, gollar, millati, tugilgan_kuni, narxi_eur
             FROM futbolchilar WHERE id = ?');
        mysqli_stmt_bind_param($stmt, 'i', $editId);
        mysqli_stmt_execute($stmt);
        $editRow = mysqli_fetch_assoc(mysqli_stmt_get_result($stmt)) ?: null;
    }

    $allRows = fetchPlayers($conn, '', '', '', '', 0, 'f.id ASC');

    if ($hasSearch) {
        $rows    = fetchPlayers($conn, $q, $clubQ, $natQ, $posQ, $liga, $orderBy);
        $soni    = count($rows);
        $jami    = array_sum(array_map('floatval', array_column($rows, 'narxi_eur')));
        $ortacha = $soni ? ($jami / $soni) : 0.0;
    } else {
        [$soni, $jami, $ortacha] = fetchStatsTotal($conn);
    }
} catch (mysqli_sql_exception $ex) {
    error_log('[DB] ' . $ex->getMessage());
    $dbError = 'Ma’lumotlarni o‘qishda xatolik' . (DB_DEBUG ? ': ' . $ex->getMessage() : '.');
}

$isEdit    = $editRow !== null;
$f         = $old ?? $editRow ?? [];
$reqTab    = (string)($_GET['tab'] ?? 'search');
$validTabs = ['search', 'all', 'standings', 'matches', 'scorers', 'form'];
if (!in_array($reqTab, $validTabs, true)) {
    $reqTab = 'search';
}
$activeTab = ($isEdit || $old !== null) ? 'form' : $reqTab;
$returnTab = ($reqTab === 'all') ? 'all' : 'search';

$selectedJamoaId   = (string)($f['jamoa_id'] ?? '');
$selectedJamoaName = '';
foreach ($jamoalar as $jm) {
    if ((string)$jm['id'] === $selectedJamoaId) {
        $selectedJamoaName = $jm['nomi'];
        break;
    }
}

$narxNext  = $sort === 'narx_desc' ? 'narx_asc' : 'narx_desc';
$narxArrow = $sort === 'narx_asc' ? ' ▲' : ($sort === 'narx_desc' ? ' ▼' : ' ⇅');
?>
<!DOCTYPE html>
<html lang="uz">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Futbol chempionati — PHP + MySQL</title>
<style>
    :root {
        --bg: #f3f7f4;
        --card: #ffffff;
        --text: #1f2937;
        --muted: #6b7280;
        --line: #e5e7eb;
        --primary: #15803d;
        --primary-dark: #166534;
        --ok-bg: #dcfce7;  --ok-text: #166534;
        --err-bg: #fee2e2; --err-text: #991b1b;
        --radius: 14px;
        --shadow: 0 4px 20px rgba(15, 23, 42, .06);
    }
    * { box-sizing: border-box; }
    body {
        margin: 0;
        font-family: "Segoe UI", system-ui, -apple-system, Roboto, sans-serif;
        background: var(--bg);
        color: var(--text);
        line-height: 1.5;
    }
    .wrap { max-width: 1320px; margin: 0 auto; padding: 24px 16px 48px; }

    header { display: flex; align-items: center; justify-content: space-between; gap: 16px; flex-wrap: wrap; margin-bottom: 18px; }
    header h1 { margin: 0; font-size: 26px; letter-spacing: -.3px; }
    header p  { margin: 4px 0 0; color: var(--muted); font-size: 14px; }

    .stats { display: flex; gap: 10px; flex-wrap: wrap; }
    .stat { background: var(--card); border: 1px solid var(--line); border-radius: 12px; padding: 8px 14px; box-shadow: var(--shadow); }
    .stat b { display: block; font-size: 17px; }
    .stat span { font-size: 12px; color: var(--muted); }

    /* Oynalar (Tablar) */
    .tabs { display: flex; gap: 8px; margin-bottom: 18px; flex-wrap: wrap; }
    .tab-btn {
        display: inline-flex; align-items: center; gap: 6px;
        padding: 9px 14px; font-size: 13.5px; font-weight: 600;
        border-radius: 11px; border: 1px solid var(--line);
        background: var(--card); color: var(--text); cursor: pointer;
        box-shadow: var(--shadow); transition: .15s; font-family: inherit;
    }
    .tab-btn:hover { border-color: var(--primary); color: var(--primary); }
    .tab-btn.active { background: var(--primary); color: #fff; border-color: var(--primary); }

    .flash { padding: 12px 16px; border-radius: 10px; margin-bottom: 18px; font-size: 14px; }
    .flash.ok  { background: var(--ok-bg);  color: var(--ok-text); }
    .flash.err { background: var(--err-bg); color: var(--err-text); }

    .card { background: var(--card); border: 1px solid var(--line); border-radius: var(--radius); box-shadow: var(--shadow); padding: 22px; }
    .card h2 { margin: 0 0 16px; font-size: 18px; }
    .card-head { display: flex; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap; margin-bottom: 16px; }
    .card-head h2 { margin: 0; }
    .form-card { max-width: 560px; }

    label { display: block; font-size: 13px; font-weight: 600; color: #374151; margin: 12px 0 6px; }
    input, select {
        width: 100%; padding: 10px 12px; font-size: 14px; color: var(--text);
        border: 1px solid #d1d5db; border-radius: 10px; background: #fff;
        transition: border-color .15s, box-shadow .15s;
    }
    input:focus, select:focus { outline: none; border-color: var(--primary); box-shadow: 0 0 0 3px rgba(21, 128, 61, .15); }
    .row-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
    @media (max-width: 640px) { .row-2 { grid-template-columns: 1fr; } }

    .btn {
        display: inline-flex; align-items: center; justify-content: center; gap: 6px;
        padding: 10px 16px; font-size: 14px; font-weight: 600; border-radius: 10px;
        border: 1px solid transparent; cursor: pointer; text-decoration: none; transition: .15s;
        font-family: inherit;
    }
    .btn-primary { background: var(--primary); color: #fff; }
    .btn-primary:hover { background: var(--primary-dark); }
    .btn-light { background: #fff; color: var(--text); border-color: #d1d5db; }
    .btn-light:hover { background: #f3f4f6; }
    .btn-sm { padding: 5px 8px; font-size: 12px; border-radius: 7px; }
    .btn-edit { background: #ecfdf5; color: var(--primary); }
    .btn-edit:hover { background: #d1fae5; }
    .btn-del { background: #fef2f2; color: #dc2626; }
    .btn-del:hover { background: #fee2e2; }
    form.inline-form { display: inline; margin: 0; }
    .form-actions { display: flex; gap: 10px; margin-top: 18px; }
    .form-actions .btn { flex: 1; }

    /* 1-oyna: 3 qidiruv + 3 filtr + 2 tugma */
    .search-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 12px; align-items: end; margin-bottom: 16px; }
    .search-grid label { margin: 0 0 5px; }
    .search-actions { grid-column: 1 / -1; display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
    @media (max-width: 900px) { .search-grid { grid-template-columns: 1fr 1fr; } }
    @media (max-width: 580px) { .search-grid { grid-template-columns: 1fr; } }

    .table-wrap { overflow-x: auto; border: 1px solid var(--line); border-radius: 12px; }
    table { width: 100%; border-collapse: collapse; font-size: 13px; }
    th, td { padding: 8px 7px; text-align: left; border-bottom: 1px solid var(--line); white-space: nowrap; }
    th { background: #f9fafb; font-size: 11.5px; text-transform: uppercase; letter-spacing: .35px; color: var(--muted); }
    th a { color: inherit; text-decoration: none; }
    th a:hover { color: var(--primary); }
    th.num, td.num { text-align: right; }
    td.num { font-variant-numeric: tabular-nums; font-weight: 600; }
    tbody tr:hover { background: #f9fafb; }
    tbody tr.active { background: #ecfdf5; }
    tbody tr:last-child td { border-bottom: none; }
    .badge { display: inline-block; padding: 3px 9px; border-radius: 999px; background: #dcfce7; color: #166534; font-size: 12px; font-weight: 600; }
    .badge-plan { background: #e0f2fe; color: #0369a1; }
    .score-pill { display: inline-block; min-width: 58px; text-align: center; padding: 3px 10px; border-radius: 8px; background: #f1f5f9; color: #0f172a; font-weight: 700; font-variant-numeric: tabular-nums; }
    .vs-pill { display: inline-block; min-width: 58px; text-align: center; padding: 3px 10px; border-radius: 8px; background: #fef3c7; color: #92400e; font-weight: 700; font-size: 12px; }
    .goal-pill { display: inline-block; padding: 3px 9px; border-radius: 999px; background: #fef9c3; color: #854d0e; font-weight: 700; font-size: 12px; }
    .filter-bar { display: flex; gap: 10px; flex-wrap: wrap; align-items: center; }
    .filter-bar input[type="search"] { width: 240px; }
    .league-block { margin-bottom: 22px; }
    .league-block:last-child { margin-bottom: 0; }
    .league-title { margin: 0 0 10px; font-size: 15.5px; color: var(--primary-dark); display: flex; align-items: center; justify-content: space-between; }
    .sub { display: block; font-size: 11px; color: var(--muted); }
    .actions { display: flex; gap: 6px; }
    .empty { text-align: center; color: var(--muted); padding: 36px 12px; }
    .hint-box {
        border: 1px dashed #cbd5e1; border-radius: 12px; padding: 32px 16px;
        text-align: center; color: var(--muted); background: #f8fafc; font-size: 14px;
    }
    .inline-select { width: auto; min-width: 220px; }

    mark { background: #fef08a; padding: 0 2px; border-radius: 3px; }
    .combo-wrap { position: relative; }
    .combo-list {
        position: absolute; left: 0; right: 0; top: calc(100% + 4px); z-index: 50;
        background: #fff; border: 1px solid #d1d5db; border-radius: 10px;
        box-shadow: 0 10px 25px rgba(15, 23, 42, .12);
        max-height: 240px; overflow-y: auto;
    }
    .combo-item {
        padding: 8px 12px; cursor: pointer; font-size: 13.5px;
        border-bottom: 1px solid #f3f4f6; display: flex;
        align-items: center; justify-content: space-between; gap: 8px;
    }
    .combo-item:last-child { border-bottom: none; }
    .combo-item:hover, .combo-item.is-active { background: #ecfdf5; }
    .combo-item b { color: var(--text); }
    .combo-sub { font-size: 11.5px; color: var(--muted); white-space: nowrap; }
    .combo-empty { padding: 10px 12px; font-size: 13px; color: var(--muted); text-align: center; }
    footer { margin-top: 24px; text-align: center; color: var(--muted); font-size: 12px; }
</style>
</head>
<body>
<div class="wrap">

    <header>
        <div>
            <h1>⚽ Futbol chempionati — Futbolchilar</h1>
            <p>PHP + MySQL • baza: <b>futbol_chempionati</b> • jadval: <b>futbolchilar</b></p>
        </div>
        <div class="stats">
            <div class="stat"><b id="stat-soni"><?= $soni ?></b><span>futbolchi</span></div>
            <div class="stat"><b id="stat-jami"><?= pul($jami) ?> €</b><span>jami transfer qiymati</span></div>
            <div class="stat"><b id="stat-ortacha"><?= pul($ortacha) ?> €</b><span>o‘rtacha narx</span></div>
        </div>
    </header>

    <?php if ($flash): ?>
        <div class="flash <?= e($flash['type']) ?>"><?= e($flash['msg']) ?></div>
    <?php endif; ?>
    <?php if ($dbError): ?>
        <div class="flash err"><?= e($dbError) ?></div>
    <?php endif; ?>

    <!-- ============ 6 TA TARTIBLI OYNA TUGMALARI ============ -->
    <nav class="tabs">
        <button type="button" class="tab-btn <?= $activeTab === 'search' ? 'active' : '' ?>" data-tab="search">
            🔍 Qidirish
        </button>
        <button type="button" class="tab-btn <?= $activeTab === 'all' ? 'active' : '' ?>" data-tab="all" id="tab-all-btn">
            📋 Barcha futbolchilar (<?= count($allRows) ?>)
        </button>
        <button type="button" class="tab-btn <?= $activeTab === 'standings' ? 'active' : '' ?>" data-tab="standings">
            🏆 Turnir jadvali (<?= count($turnir) ?>)
        </button>
        <button type="button" class="tab-btn <?= $activeTab === 'matches' ? 'active' : '' ?>" data-tab="matches">
            📅 O‘yinlar jadvali (<?= count($oyinlar) ?>)
        </button>
        <button type="button" class="tab-btn <?= $activeTab === 'scorers' ? 'active' : '' ?>" data-tab="scorers">
            ⚽ To‘purarlar (Top 10)
        </button>
        <button type="button" class="tab-btn <?= $activeTab === 'form' ? 'active' : '' ?>" data-tab="form">
            <?= $isEdit ? '✏️ Futbolchini tahrirlash' : '➕ Yangi futbolchi' ?>
        </button>
    </nav>

    <!-- ============ 1-OYNA: QIDIRISH (FUTBOLCHI + KLUB + MILLAT + POZITSIYA + LIGA) ============ -->
    <section class="card" id="win-search" <?= $activeTab === 'search' ? '' : 'hidden' ?>>
        <h2>🔍 Futbolchi, klub va millat bo‘yicha qidirish</h2>

        <form class="search-grid" method="get" action="index.php" id="filter-form" autocomplete="off">
            <div>
                <label for="search_q">Futbolchi (ism / familiya)</label>
                <div class="combo-wrap">
                    <input type="search" id="search_q" name="q" autocomplete="off"
                           value="<?= e($q) ?>" placeholder="🔍 Qidirish...">
                    <div class="combo-list" id="player_suggest" hidden></div>
                </div>
            </div>

            <div>
                <label for="search_club">Klub (jamoa)</label>
                <div class="combo-wrap">
                    <input type="search" id="search_club" name="club" autocomplete="off"
                           value="<?= e($clubQ) ?>" placeholder="🔍 Qidirish...">
                    <div class="combo-list" id="club_suggest" hidden></div>
                </div>
            </div>

            <div>
                <label for="search_nat">Millati</label>
                <div class="combo-wrap">
                    <input type="search" id="search_nat" name="nat" autocomplete="off"
                           value="<?= e($natQ) ?>" placeholder="🔍 Qidirish...">
                    <div class="combo-list" id="nat_suggest" hidden></div>
                </div>
            </div>

            <div>
                <label for="filter_pos">Pozitsiya</label>
                <select name="pos" id="filter_pos">
                    <option value="">Barcha pozitsiyalar</option>
                    <?php foreach ($pozitsiyalar as $p): ?>
                        <option value="<?= e($p) ?>" <?= $posQ === $p ? 'selected' : '' ?>><?= e($p) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>

            <div>
                <label for="filter_liga">Liga</label>
                <select name="liga" id="filter_liga">
                    <option value="">Barcha ligalar</option>
                    <?php foreach ($ligalar as $lg): ?>
                        <option value="<?= e($lg['id']) ?>" <?= (int)$lg['id'] === $liga ? 'selected' : '' ?>>
                            <?= e($lg['nomi']) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <div>
                <label for="filter_sort">Saralash</label>
                <select name="sort" id="filter_sort">
                    <?php foreach ($sortMap as $key => [, $nomi]): ?>
                        <option value="<?= e($key) ?>" <?= $key === $sort ? 'selected' : '' ?>><?= e($nomi) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>

            <div class="search-actions">
                <button type="submit" class="btn btn-primary">Qidirish</button>
                <button type="button" id="btn-clear-search" class="btn btn-light">Tozalash</button>
            </div>
        </form>

        <div class="hint-box" id="search-hint" <?= $hasSearch ? 'hidden' : '' ?>>
            🔍 Futbolchi, klub, millat yozing yoki pozitsiya/liga tanlang — natijalar shu yerda chiqadi.
        </div>

        <div class="table-wrap" id="results-wrap" <?= $hasSearch ? '' : 'hidden' ?>>
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Futbolchi</th>
                    <th>Jamoa</th>
                    <th>Pozitsiya</th>
                    <th>№</th>
                    <th class="num">Gol</th>
                    <th>Millati</th>
                    <th>Sana</th>
                    <th class="num">
                        <a href="<?= e(url(['q' => $q, 'club' => $clubQ, 'nat' => $natQ, 'pos' => $posQ, 'liga' => $liga ?: '', 'sort' => $narxNext])) ?>" title="Narx bo‘yicha saralash">
                            Narxi, €<?= $narxArrow ?>
                        </a>
                    </th>
                    <th>Amallar</th>
                </tr>
                </thead>
                <tbody id="players-tbody">
                <?php if ($hasSearch && !$rows): ?>
                    <tr>
                        <td colspan="10" class="empty">Tanlangan shart bo‘yicha futbolchi topilmadi.</td>
                    </tr>
                <?php endif; ?>

                <?php foreach ($rows as $r): ?>
                    <tr class="<?= $isEdit && (int)$editRow['id'] === (int)$r['id'] ? 'active' : '' ?>">
                        <td><?= e($r['id']) ?></td>
                        <td><b><?= belgila($r['ism'] . ' ' . $r['familiya'], $q) ?></b></td>
                        <td>
                            <?= belgila($r['jamoa_nomi'], $clubQ) ?>
                            <span class="sub"><?= e($r['liga_nomi']) ?></span>
                        </td>
                        <td><span class="badge"><?= e($r['pozitsiya']) ?></span></td>
                        <td>#<?= e($r['raqam']) ?></td>
                        <td class="num"><span class="goal-pill">⚽ <?= e($r['gollar']) ?></span></td>
                        <td><?= belgila($r['millati'], $natQ) ?></td>
                        <td><?= e($r['tugilgan_kuni']) ?></td>
                        <td class="num"><?= pul($r['narxi_eur']) ?> €</td>
                        <td>
                            <?= renderActions(
                                (int)$r['id'],
                                $r['ism'] . ' ' . $r['familiya'],
                                url(['edit' => (int)$r['id'], 'q' => $q, 'club' => $clubQ, 'nat' => $natQ, 'pos' => $posQ, 'liga' => $liga ?: '', 'sort' => $sort === 'id_asc' ? '' : $sort]),
                                'search',
                                $csrf,
                                ['q' => $q, 'club' => $clubQ, 'nat' => $natQ, 'pos' => $posQ, 'liga' => $liga ?: '', 'sort' => $sort === 'id_asc' ? '' : $sort]
                            ) ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>

    <!-- ============ 2-OYNA: BARCHA FUTBOLCHILAR RO‘YXATI ============ -->
    <section class="card" id="win-all" <?= $activeTab === 'all' ? '' : 'hidden' ?>>
        <div class="card-head">
            <h2 id="all-heading">📋 Barcha futbolchilar ro‘yxati (<?= count($allRows) ?> ta)</h2>
            <select id="all_liga_filter" class="inline-select">
                <option value="">Barcha ligalar</option>
                <?php foreach ($ligalar as $lg): ?>
                    <option value="<?= e($lg['nomi']) ?>"><?= e($lg['nomi']) ?></option>
                <?php endforeach; ?>
            </select>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Futbolchi</th>
                    <th>Jamoa</th>
                    <th>Pozitsiya</th>
                    <th>№</th>
                    <th class="num">Gol</th>
                    <th>Millati</th>
                    <th>Sana</th>
                    <th class="num">Narxi, €</th>
                    <th>Amallar</th>
                </tr>
                </thead>
                <tbody id="all-tbody">
                <?php foreach ($allRows as $r): ?>
                    <tr data-liga="<?= e($r['liga_nomi']) ?>">
                        <td><?= e($r['id']) ?></td>
                        <td><b><?= e($r['ism'] . ' ' . $r['familiya']) ?></b></td>
                        <td>
                            <?= e($r['jamoa_nomi']) ?>
                            <span class="sub"><?= e($r['liga_nomi']) ?></span>
                        </td>
                        <td><span class="badge"><?= e($r['pozitsiya']) ?></span></td>
                        <td>#<?= e($r['raqam']) ?></td>
                        <td class="num"><span class="goal-pill">⚽ <?= e($r['gollar']) ?></span></td>
                        <td><?= e($r['millati']) ?></td>
                        <td><?= e($r['tugilgan_kuni']) ?></td>
                        <td class="num"><?= pul($r['narxi_eur']) ?> €</td>
                        <td>
                            <?= renderActions(
                                (int)$r['id'],
                                $r['ism'] . ' ' . $r['familiya'],
                                url(['edit' => (int)$r['id'], 'tab' => 'all']),
                                'all',
                                $csrf
                            ) ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>

    <!-- ============ 3-OYNA: TURNIR JADVALI ============ -->
    <section class="card" id="win-standings" <?= $activeTab === 'standings' ? '' : 'hidden' ?>>
        <div class="card-head">
            <h2>🏆 Turnir jadvali</h2>
            <select id="standings_liga_filter" class="inline-select">
                <?php foreach ($ligalar as $lg): ?>
                    <option value="<?= e($lg['id']) ?>" <?= (int)$lg['id'] === 1 ? 'selected' : '' ?>>
                        <?= e($lg['nomi']) ?> (<?= e($lg['davlat']) ?>)
                    </option>
                <?php endforeach; ?>
                <option value="all">Barcha ligalar</option>
            </select>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>#</th>
                    <th>Jamoa</th>
                    <th>Murabbiy</th>
                    <th class="num">O‘</th>
                    <th class="num">G‘</th>
                    <th class="num">D</th>
                    <th class="num">M</th>
                    <th class="num">Gollar</th>
                    <th class="num">Farq</th>
                    <th class="num">Ochko</th>
                </tr>
                </thead>
                <tbody id="standings-tbody"></tbody>
            </table>
        </div>
    </section>

    <!-- ============ 4-OYNA: KLUBLAR O‘YINLAR JADVALI ============ -->
    <section class="card" id="win-matches" <?= $activeTab === 'matches' ? '' : 'hidden' ?>>
        <div class="card-head">
            <h2>📅 Klublar o‘yinlar jadvali (qaysi klub kim bilan o‘ynaydi)</h2>
            <div class="filter-bar">
                <input type="search" id="matches_club_search" placeholder="🔍 Klub nomi (masalan: Real, Paxtakor)...">
                <select id="matches_liga_filter" class="inline-select">
                    <option value="">Barcha ligalar</option>
                    <?php foreach ($ligalar as $lg): ?>
                        <option value="<?= e($lg['id']) ?>"><?= e($lg['nomi']) ?></option>
                    <?php endforeach; ?>
                </select>
                <select id="matches_status_filter" class="inline-select" style="min-width:160px">
                    <option value="">Barcha holatlar</option>
                    <option value="Rejalashtirilgan">Rejalashtirilgan</option>
                    <option value="Tugagan">Tugagan</option>
                </select>
            </div>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>#</th>
                    <th>Liga</th>
                    <th>Mezbon jamoa</th>
                    <th style="text-align:center">Hisob / Vs</th>
                    <th>Mehmon jamoa</th>
                    <th>Sana va vaqt</th>
                    <th>Hakam</th>
                    <th>Holati</th>
                </tr>
                </thead>
                <tbody id="matches-tbody"></tbody>
            </table>
        </div>
    </section>

    <!-- ============ 5-OYNA: FUTBOLCHILAR GOLLAR REYTINGI (TOP 10) ============ -->
    <section class="card" id="win-scorers" <?= $activeTab === 'scorers' ? '' : 'hidden' ?>>
        <div class="card-head">
            <h2>⚽ To‘purarlar reytingi (Top 10)</h2>
            <select id="scorers_liga_filter" class="inline-select">
                <option value="all">Umumiy Top 10 (barcha ligalar)</option>
                <option value="by_league">Har bir ligadan Top 10 (6 ta liga)</option>
                <?php foreach ($ligalar as $lg): ?>
                    <option value="<?= e($lg['id']) ?>"><?= e($lg['nomi']) ?> — Top 10</option>
                <?php endforeach; ?>
            </select>
        </div>

        <div id="scorers-content"></div>
    </section>

    <!-- ============ 6-OYNA: YANGI FUTBOLCHI QO‘SHISH / TAHRIRLASH ============ -->
    <section class="card form-card" id="win-form" <?= $activeTab === 'form' ? '' : 'hidden' ?>>
        <h2><?= $isEdit ? '✏️ Tahrirlash (ID: ' . e($editRow['id']) . ')' : '➕ Yangi futbolchi qo‘shish' ?></h2>

        <div class="flash" id="form-feedback" hidden></div>

        <form method="post" action="index.php" id="player-form" autocomplete="off">
            <input type="hidden" name="csrf"       value="<?= e($csrf) ?>">
            <input type="hidden" name="action"     value="<?= $isEdit ? 'update' : 'add' ?>">
            <input type="hidden" name="return_tab" value="<?= e($returnTab) ?>">
            <input type="hidden" name="q"          value="<?= e($q) ?>">
            <input type="hidden" name="club"       value="<?= e($clubQ) ?>">
            <input type="hidden" name="nat"        value="<?= e($natQ) ?>">
            <input type="hidden" name="pos"        value="<?= e($posQ) ?>">
            <input type="hidden" name="liga"       value="<?= e($liga ?: '') ?>">
            <input type="hidden" name="sort"       value="<?= e($sort) ?>">
            <?php if ($isEdit): ?>
                <input type="hidden" name="id" value="<?= e($editRow['id']) ?>">
            <?php endif; ?>

            <label for="jamoa_search">Jamoa (Klub)</label>
            <div class="combo-wrap">
                <input type="hidden" id="jamoa_id" name="jamoa_id" value="<?= e($selectedJamoaId) ?>">
                <input type="text" id="jamoa_search" name="jamoa_search" autocomplete="off" required
                       value="<?= e($selectedJamoaName) ?>"
                       placeholder="🔍 Qidirish...">
                <div class="combo-list" id="jamoa_list" hidden></div>
            </div>

            <div class="row-2">
                <div>
                    <label for="ism">Ism</label>
                    <input id="ism" name="ism" maxlength="50" required
                           value="<?= e($f['ism'] ?? '') ?>">
                </div>
                <div>
                    <label for="familiya">Familiya</label>
                    <input id="familiya" name="familiya" maxlength="50" required
                           value="<?= e($f['familiya'] ?? '') ?>">
                </div>
            </div>

            <div class="row-2">
                <div>
                    <label for="pozitsiya">Pozitsiya</label>
                    <input id="pozitsiya" name="pozitsiya" maxlength="30" required list="pozitsiya-list"
                           value="<?= e($f['pozitsiya'] ?? '') ?>" placeholder="Tanlang...">
                    <datalist id="pozitsiya-list">
                        <?php foreach ($pozitsiyalar as $p): ?>
                            <option value="<?= e($p) ?>">
                        <?php endforeach; ?>
                    </datalist>
                </div>
                <div>
                    <label for="raqam">Raqam (1–99)</label>
                    <input id="raqam" name="raqam" type="number" min="1" max="99"
                           value="<?= e($f['raqam'] ?? '') ?>">
                </div>
            </div>

            <div class="row-2">
                <div>
                    <label for="millati">Millati</label>
                    <input id="millati" name="millati" maxlength="50" required
                           value="<?= e($f['millati'] ?? '') ?>">
                </div>
                <div>
                    <label for="tugilgan_kuni">Tug‘ilgan kuni</label>
                    <input id="tugilgan_kuni" name="tugilgan_kuni" type="date"
                           value="<?= e($f['tugilgan_kuni'] ?? '') ?>">
                </div>
            </div>

            <div class="row-2">
                <div>
                    <label for="narxi_eur">Transfer narxi (EUR)</label>
                    <input id="narxi_eur" name="narxi_eur" inputmode="numeric"
                           value="<?= e(isset($f['narxi_eur']) ? (is_numeric($f['narxi_eur']) && (float)$f['narxi_eur'] == (int)$f['narxi_eur'] ? (string)(int)$f['narxi_eur'] : (string)$f['narxi_eur']) : '') ?>">
                </div>
                <div>
                    <label for="gollar">Urilgan gollar</label>
                    <input id="gollar" name="gollar" type="number" min="0" max="999"
                           value="<?= e($f['gollar'] ?? '') ?>">
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <?= $isEdit ? '💾 Saqlash' : '➕ Qo‘shish' ?>
                </button>
                <?php if ($isEdit): ?>
                    <a class="btn btn-light" href="<?= e(url(['tab' => $returnTab === 'all' ? 'all' : '', 'q' => $q, 'club' => $clubQ, 'nat' => $natQ, 'pos' => $posQ, 'liga' => $liga ?: '', 'sort' => $sort === 'id_asc' ? '' : $sort])) ?>">Bekor qilish</a>
                <?php endif; ?>
            </div>
        </form>
    </section>

    <footer>Amaliy mashg‘ulot • Futbol chempionati • PHP <?= e(PHP_VERSION) ?> + MySQL • prepared statements, htmlspecialchars, CSRF</footer>
</div>

<script>
(() => {
    const CLUBS       = <?= json_encode($jamoalar, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE) ?>;
    const NATS        = <?= json_encode($millatlar, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE) ?>;
    const LEAGUES     = <?= json_encode($ligalar, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE) ?>;
    const TURNIR      = <?= json_encode($turnir, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE) ?>;
    const OYINLAR     = <?= json_encode($oyinlar, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE) ?>;
    const ALL_PLAYERS = <?= json_encode($allRows, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE) ?>;
    const TOTAL_CNT  = <?= (int)$soni ?>;
    const EDIT_ID    = <?= json_encode($isEdit ? (int)$editRow['id'] : 0) ?>;
    const CSRF_TOKEN = <?= json_encode($csrf, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE) ?>;

    function buildActionsHtml(id, fullName, editHref, returnTab, keepParams = {}) {
        let hidden = '';
        for (const [k, v] of Object.entries(keepParams)) {
            if (v !== '' && v !== null && v !== undefined && v !== 0 && v !== '0') {
                hidden += `<input type="hidden" name="${escHtml(k)}" value="${escHtml(v)}">`;
            }
        }
        return `<div class="actions">` +
            `<a class="btn btn-sm btn-edit" href="${escHtml(editHref)}">✏️ Tahrirlash</a>` +
            `<form class="inline-form" method="post" action="index.php" data-confirm="«${escHtml(fullName)}» o‘chirilsinmi?">` +
            `<input type="hidden" name="csrf" value="${escHtml(CSRF_TOKEN)}">` +
            `<input type="hidden" name="action" value="delete">` +
            `<input type="hidden" name="id" value="${escHtml(id)}">` +
            `<input type="hidden" name="return_tab" value="${escHtml(returnTab)}">` +
            hidden +
            `<button type="submit" class="btn btn-sm btn-del">🗑️ O‘chirish</button>` +
            `</form>` +
            `</div>`;
    }

    document.addEventListener('submit', e => {
        const form = e.target;
        if (form instanceof HTMLFormElement && form.dataset.confirm) {
            if (!confirm(form.dataset.confirm)) {
                e.preventDefault();
            }
        }
    });

    function escHtml(s) {
        return String(s ?? '').replace(/[&<>"']/g, ch => ({
            '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
        }[ch]));
    }

    function highlightText(text, q) {
        const safe = escHtml(text);
        const term = q.trim();
        if (!term) return safe;
        const escRe = escHtml(term).replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
        return safe.replace(new RegExp(escRe, 'gi'), m => '<mark>' + m + '</mark>');
    }

    function formatEur(val) {
        return Math.round(Number(val) || 0).toString().replace(/\B(?=(\d{3})+(?!\d))/g, ' ');
    }

    function filterClubs(query) {
        const term = query.trim().toLowerCase();
        if (!term) return CLUBS;
        const starts = [];
        const words  = [];
        for (const c of CLUBS) {
            const lower = c.nomi.toLowerCase();
            if (lower.startsWith(term)) {
                starts.push(c);
            } else if (lower.split(/[\s-]+/).some(w => w.startsWith(term))) {
                words.push(c);
            }
        }
        return starts.concat(words);
    }

    /* ---------- 0. 6 ta oyna almashinuvi ---------- */
    const tabButtons = document.querySelectorAll('.tab-btn');
    const windows = {
        search:    document.getElementById('win-search'),
        all:       document.getElementById('win-all'),
        standings: document.getElementById('win-standings'),
        matches:   document.getElementById('win-matches'),
        scorers:   document.getElementById('win-scorers'),
        form:      document.getElementById('win-form')
    };

    tabButtons.forEach(btn => {
        btn.addEventListener('click', () => {
            const target = btn.dataset.tab;
            tabButtons.forEach(b => b.classList.toggle('active', b === btn));
            for (const [k, el] of Object.entries(windows)) {
                el.hidden = (k !== target);
            }
        });
    });

    /* ---------- 1. Forma ichidagi Klub tanlash ---------- */
    const playerForm  = document.getElementById('player-form');
    const jamoaIdEl   = document.getElementById('jamoa_id');
    const jamoaSearch = document.getElementById('jamoa_search');
    const jamoaList   = document.getElementById('jamoa_list');
    let clubIdx = -1;

    function selectFormClub(club) {
        jamoaIdEl.value = club.id;
        jamoaSearch.value = club.nomi;
        jamoaSearch.setCustomValidity('');
        jamoaList.hidden = true;
        clubIdx = -1;
    }

    function renderFormClubList() {
        const matches = filterClubs(jamoaSearch.value);
        clubIdx = -1;
        if (!matches.length) {
            jamoaList.innerHTML = '<div class="combo-empty">Bunday klub topilmadi</div>';
            jamoaList.hidden = false;
            return;
        }
        jamoaList.innerHTML = matches.map((c, i) =>
            `<div class="combo-item" data-idx="${i}">` +
            `<span>${highlightText(c.nomi, jamoaSearch.value)}</span>` +
            `<span class="combo-sub">${escHtml(c.liga_nomi)}</span></div>`
        ).join('');
        jamoaList.hidden = false;

        jamoaList.querySelectorAll('.combo-item').forEach(el => {
            el.addEventListener('mousedown', e => {
                e.preventDefault();
                const c = matches[Number(el.dataset.idx)];
                if (c) selectFormClub(c);
            });
        });
    }

    jamoaSearch.addEventListener('focus', renderFormClubList);
    jamoaSearch.addEventListener('input', () => {
        jamoaSearch.setCustomValidity('');
        const exact = CLUBS.find(c => c.nomi.toLowerCase() === jamoaSearch.value.trim().toLowerCase());
        jamoaIdEl.value = exact ? exact.id : '';
        renderFormClubList();
    });
    jamoaSearch.addEventListener('keydown', e => {
        const items = jamoaList.querySelectorAll('.combo-item');
        if (jamoaList.hidden || !items.length) return;
        if (e.key === 'ArrowDown') {
            e.preventDefault();
            clubIdx = (clubIdx + 1) % items.length;
        } else if (e.key === 'ArrowUp') {
            e.preventDefault();
            clubIdx = (clubIdx - 1 + items.length) % items.length;
        } else if (e.key === 'Enter' && clubIdx >= 0) {
            e.preventDefault();
            items[clubIdx].dispatchEvent(new MouseEvent('mousedown'));
            return;
        } else if (e.key === 'Escape') {
            jamoaList.hidden = true;
            return;
        } else {
            return;
        }
        items.forEach((el, i) => el.classList.toggle('is-active', i === clubIdx));
        items[clubIdx].scrollIntoView({ block: 'nearest' });
    });
    jamoaSearch.addEventListener('blur', () => {
        setTimeout(() => { jamoaList.hidden = true; }, 120);
    });

    const formFeedback = document.getElementById('form-feedback');
    const tabAllBtn    = document.getElementById('tab-all-btn');
    const allHeading   = document.getElementById('all-heading');
    const allTbody     = document.getElementById('all-tbody');

    function showFormFeedback(msg, ok) {
        formFeedback.textContent = msg;
        formFeedback.className = 'flash ' + (ok ? 'ok' : 'err');
        formFeedback.hidden = false;
    }

    playerForm.addEventListener('submit', async e => {
        if (!jamoaIdEl.value) {
            const matches = filterClubs(jamoaSearch.value);
            const exact = CLUBS.find(c => c.nomi.toLowerCase() === jamoaSearch.value.trim().toLowerCase());
            if (exact) {
                jamoaIdEl.value = exact.id;
            } else if (matches.length >= 1 && jamoaSearch.value.trim() !== '') {
                selectFormClub(matches[0]);
            } else {
                e.preventDefault();
                showFormFeedback('Ro‘yxatdan mavjud klubni tanlang.', false);
                jamoaSearch.focus();
                renderFormClubList();
                return;
            }
        }

        // Yangi futbolchi qo'shishda sahifani qayta yuklamasdan to'g'ridan-to'g'ri saqlash
        if (EDIT_ID === 0) {
            e.preventDefault();
            const fd = new FormData(playerForm);
            fd.set('ajax_add', '1');
            try {
                const res = await fetch('index.php', { method: 'POST', body: fd });
                const data = await res.json();
                if (!data.ok) {
                    showFormFeedback(data.error || 'Qo‘shishda xatolik yuz berdi.', false);
                    return;
                }
                showFormFeedback('✅ ' + data.msg, true);
                statSoni.textContent    = data.soni;
                statJami.textContent    = data.jami_fmt;
                statOrtacha.textContent = data.ortacha_fmt;
                tabAllBtn.textContent   = '📋 Barcha futbolchilar (' + data.soni + ')';
                if (allHeading) allHeading.textContent = '📋 Barcha futbolchilar ro‘yxati (' + data.soni + ' ta)';

                if (data.row && allTbody) {
                    const r = data.row;
                    const tr = document.createElement('tr');
                    tr.dataset.liga = r.liga_nomi;
                    tr.innerHTML =
                        `<td>${escHtml(r.id)}</td>` +
                        `<td><b>${escHtml(r.ism + ' ' + r.familiya)}</b></td>` +
                        `<td>${escHtml(r.jamoa_nomi)}<span class="sub">${escHtml(r.liga_nomi)}</span></td>` +
                        `<td><span class="badge">${escHtml(r.pozitsiya)}</span></td>` +
                        `<td>#${escHtml(r.raqam)}</td>` +
                        `<td class="num"><span class="goal-pill">⚽ ${escHtml(r.gollar ?? 0)}</span></td>` +
                        `<td>${escHtml(r.millati)}</td>` +
                        `<td>${escHtml(r.tugilgan_kuni)}</td>` +
                        `<td class="num">${formatEur(r.narxi_eur)} €</td>` +
                        `<td>${buildActionsHtml(r.id, r.ism + ' ' + r.familiya, 'index.php?edit=' + r.id + '&tab=all', 'all')}</td>`;
                    allTbody.prepend(tr);
                    ALL_PLAYERS.unshift(r);
                    renderScorers();
                    if (r.millati && !NATS.includes(r.millati)) {
                        NATS.push(r.millati);
                        NATS.sort();
                    }
                }
                playerForm.reset();
                jamoaIdEl.value = '';
                jamoaSearch.value = '';
            } catch (_) {
                showFormFeedback('Serverga ulanishda xatolik yuz berdi.', false);
            }
        }
    });

    /* ---------- 2. 1-oyna: Futbolchi + Klub + Millat + Pozitsiya + Liga ---------- */
    const searchInput  = document.getElementById('search_q');
    const suggestBox   = document.getElementById('player_suggest');
    const clubInput    = document.getElementById('search_club');
    const clubSuggest  = document.getElementById('club_suggest');
    const natInput     = document.getElementById('search_nat');
    const natSuggest   = document.getElementById('nat_suggest');
    const posSelect    = document.getElementById('filter_pos');
    const ligaSelect   = document.getElementById('filter_liga');
    const sortSelect   = document.getElementById('filter_sort');
    const searchHint   = document.getElementById('search-hint');
    const resultsWrap  = document.getElementById('results-wrap');
    const tbody        = document.getElementById('players-tbody');
    const statSoni     = document.getElementById('stat-soni');
    const statJami     = document.getElementById('stat-jami');
    const statOrtacha  = document.getElementById('stat-ortacha');
    let timer = null;

    function buildQueryUrl(baseParams) {
        const sp = new URLSearchParams();
        for (const [k, v] of Object.entries(baseParams)) {
            if (v !== '' && v !== null && v !== undefined && v !== 0 && v !== '0') {
                sp.set(k, v);
            }
        }
        const qs = sp.toString();
        return 'index.php' + (qs ? '?' + qs : '');
    }

    function renderRows(rows, qVal, clubVal, natVal, posVal, ligaVal, sortVal) {
        if (!rows.length) {
            tbody.innerHTML = '<tr><td colspan="10" class="empty">Tanlangan shart bo‘yicha futbolchi topilmadi.</td></tr>';
            return;
        }
        tbody.innerHTML = rows.map(r => {
            const editHref = buildQueryUrl({
                edit: r.id,
                q: qVal,
                club: clubVal,
                nat: natVal,
                pos: posVal,
                liga: ligaVal,
                sort: sortVal === 'id_asc' ? '' : sortVal
            });
            const fullName = r.ism + ' ' + r.familiya;
            const activeCls = EDIT_ID && Number(EDIT_ID) === Number(r.id) ? ' class="active"' : '';
            return `<tr${activeCls}>
                <td>${escHtml(r.id)}</td>
                <td><b>${highlightText(fullName, qVal)}</b></td>
                <td>${highlightText(r.jamoa_nomi, clubVal)}<span class="sub">${escHtml(r.liga_nomi)}</span></td>
                <td><span class="badge">${escHtml(r.pozitsiya)}</span></td>
                <td>#${escHtml(r.raqam)}</td>
                <td class="num"><span class="goal-pill">⚽ ${escHtml(r.gollar ?? 0)}</span></td>
                <td>${highlightText(r.millati, natVal)}</td>
                <td>${escHtml(r.tugilgan_kuni)}</td>
                <td class="num">${formatEur(r.narxi_eur)} €</td>
                <td>${buildActionsHtml(r.id, fullName, editHref, 'search', { q: qVal, club: clubVal, nat: natVal, pos: posVal, liga: ligaVal, sort: sortVal === 'id_asc' ? '' : sortVal })}</td>
            </tr>`;
        }).join('');
    }

    function renderPlayerSuggestions(rows, qVal) {
        if (!qVal || document.activeElement !== searchInput) {
            suggestBox.hidden = true;
            return;
        }
        if (!rows.length) {
            suggestBox.innerHTML = '<div class="combo-empty">Mos futbolchi topilmadi</div>';
            suggestBox.hidden = false;
            return;
        }
        suggestBox.innerHTML = rows.slice(0, 8).map(r => {
            const full = r.ism + ' ' + r.familiya;
            return `<div class="combo-item" data-name="${escHtml(full)}">` +
                   `<span><b>${highlightText(full, qVal)}</b></span>` +
                   `<span class="combo-sub">${escHtml(r.jamoa_nomi)} • #${escHtml(r.raqam)}</span></div>`;
        }).join('');
        suggestBox.hidden = false;

        suggestBox.querySelectorAll('.combo-item').forEach(el => {
            el.addEventListener('mousedown', e => {
                e.preventDefault();
                searchInput.value = el.dataset.name;
                suggestBox.hidden = true;
                loadPlayers(false);
            });
        });
    }

    function renderClubSuggestions() {
        const val = clubInput.value.trim();
        if (!val || document.activeElement !== clubInput) {
            clubSuggest.hidden = true;
            return;
        }
        const matches = filterClubs(val).slice(0, 8);
        if (!matches.length) {
            clubSuggest.innerHTML = '<div class="combo-empty">Mos klub topilmadi</div>';
            clubSuggest.hidden = false;
            return;
        }
        clubSuggest.innerHTML = matches.map(c =>
            `<div class="combo-item" data-club="${escHtml(c.nomi)}">` +
            `<span><b>${highlightText(c.nomi, val)}</b></span>` +
            `<span class="combo-sub">${escHtml(c.liga_nomi)}</span></div>`
        ).join('');
        clubSuggest.hidden = false;

        clubSuggest.querySelectorAll('.combo-item').forEach(el => {
            el.addEventListener('mousedown', e => {
                e.preventDefault();
                clubInput.value = el.dataset.club;
                clubSuggest.hidden = true;
                loadPlayers(false);
            });
        });
    }

    function renderNatSuggestions() {
        const val = natInput.value.trim();
        if (!val || document.activeElement !== natInput) {
            natSuggest.hidden = true;
            return;
        }
        const lower = val.toLowerCase();
        const matches = NATS.filter(n => n.toLowerCase().startsWith(lower)).slice(0, 8);
        if (!matches.length) {
            natSuggest.innerHTML = '<div class="combo-empty">Mos millat topilmadi</div>';
            natSuggest.hidden = false;
            return;
        }
        natSuggest.innerHTML = matches.map(n =>
            `<div class="combo-item" data-nat="${escHtml(n)}">` +
            `<span><b>${highlightText(n, val)}</b></span></div>`
        ).join('');
        natSuggest.hidden = false;

        natSuggest.querySelectorAll('.combo-item').forEach(el => {
            el.addEventListener('mousedown', e => {
                e.preventDefault();
                natInput.value = el.dataset.nat;
                natSuggest.hidden = true;
                loadPlayers(false);
            });
        });
    }

    async function loadPlayers(suggestTarget) {
        const qVal    = searchInput.value.trim();
        const clubVal = clubInput.value.trim();
        const natVal  = natInput.value.trim();
        const posVal  = posSelect.value;
        const ligaVal = ligaSelect.value;
        const sortVal = sortSelect.value;

        const url = buildQueryUrl({
            ajax: 'players', q: qVal, club: clubVal, nat: natVal, pos: posVal, liga: ligaVal, sort: sortVal
        });
        try {
            const res = await fetch(url);
            if (!res.ok) return;
            const data = await res.json();
            if (!data.ok) return;

            statSoni.textContent    = data.soni;
            statJami.textContent    = data.jami_fmt;
            statOrtacha.textContent = data.ortacha_fmt;

            searchHint.hidden  = !!data.hasSearch;
            resultsWrap.hidden = !data.hasSearch;

            if (data.hasSearch) {
                renderRows(data.rows, qVal, clubVal, natVal, posVal, ligaVal, sortVal);
            } else {
                tbody.innerHTML = '';
            }
            if (suggestTarget === 'player') renderPlayerSuggestions(data.rows, qVal);
        } catch (_) {}
    }

    searchInput.addEventListener('input', () => {
        clearTimeout(timer);
        timer = setTimeout(() => loadPlayers('player'), 120);
    });
    searchInput.addEventListener('focus', () => {
        if (searchInput.value.trim()) loadPlayers('player');
    });
    searchInput.addEventListener('blur', () => {
        setTimeout(() => { suggestBox.hidden = true; }, 120);
    });

    clubInput.addEventListener('input', () => {
        renderClubSuggestions();
        clearTimeout(timer);
        timer = setTimeout(() => loadPlayers('club'), 120);
    });
    clubInput.addEventListener('focus', () => {
        if (clubInput.value.trim()) renderClubSuggestions();
    });
    clubInput.addEventListener('blur', () => {
        setTimeout(() => { clubSuggest.hidden = true; }, 120);
    });

    natInput.addEventListener('input', () => {
        renderNatSuggestions();
        clearTimeout(timer);
        timer = setTimeout(() => loadPlayers('nat'), 120);
    });
    natInput.addEventListener('focus', () => {
        if (natInput.value.trim()) renderNatSuggestions();
    });
    natInput.addEventListener('blur', () => {
        setTimeout(() => { natSuggest.hidden = true; }, 120);
    });

    posSelect.addEventListener('change', () => loadPlayers(false));
    ligaSelect.addEventListener('change', () => loadPlayers(false));
    sortSelect.addEventListener('change', () => loadPlayers(false));

    document.getElementById('btn-clear-search').addEventListener('click', () => {
        searchInput.value  = '';
        clubInput.value    = '';
        natInput.value     = '';
        posSelect.value    = '';
        ligaSelect.value   = '';
        sortSelect.value   = 'id_asc';
        suggestBox.hidden  = true;
        clubSuggest.hidden = true;
        natSuggest.hidden  = true;
        if (window.location.search) {
            history.replaceState(null, '', 'index.php');
        }
        loadPlayers(false);
        searchInput.focus();
    });

    /* ---------- 3. 2-oyna: Barcha futbolchilarni liga bo'yicha filtrlash ---------- */
    const allLigaFilter = document.getElementById('all_liga_filter');
    allLigaFilter.addEventListener('change', () => {
        const chosen = allLigaFilter.value;
        document.querySelectorAll('#all-tbody tr').forEach(tr => {
            tr.hidden = chosen !== '' && tr.dataset.liga !== chosen;
        });
    });

    /* ---------- 4. 3-oyna: Turnir jadvali ---------- */
    const standingsFilter = document.getElementById('standings_liga_filter');
    const standingsTbody  = document.getElementById('standings-tbody');

    function renderStandings() {
        const sel = standingsFilter.value;
        const filtered = sel === 'all' ? TURNIR : TURNIR.filter(r => String(r.liga_id) === sel);
        let rank = 0;
        let prevLiga = null;
        standingsTbody.innerHTML = filtered.map(r => {
            if (r.liga_id !== prevLiga) {
                rank = 1;
                prevLiga = r.liga_id;
            } else {
                rank++;
            }
            const farq = Number(r.toflar_farqi);
            const farqStr = farq > 0 ? '+' + farq : String(farq);
            return `<tr>
                <td><b>${rank}</b></td>
                <td><b>${escHtml(r.jamoa_nomi)}</b>${sel === 'all' ? `<span class="sub">${escHtml(r.liga_nomi)}</span>` : ''}</td>
                <td>${escHtml(r.murabbiy || '—')}</td>
                <td class="num">${escHtml(r.oyinlarsoni)}</td>
                <td class="num">${escHtml(r.galaba)}</td>
                <td class="num">${escHtml(r.durang)}</td>
                <td class="num">${escHtml(r.maglubiyat)}</td>
                <td class="num">${escHtml(r.urilgan_gol)}:${escHtml(r.otkazilgan_gol)}</td>
                <td class="num">${escHtml(farqStr)}</td>
                <td class="num"><span class="badge">${escHtml(r.ochko)}</span></td>
            </tr>`;
        }).join('');
    }
    standingsFilter.addEventListener('change', renderStandings);
    renderStandings();

    /* ---------- 5. 4-oyna: Klublar o'yinlar jadvali ---------- */
    const matchesClubInput   = document.getElementById('matches_club_search');
    const matchesLigaFilter  = document.getElementById('matches_liga_filter');
    const matchesStatusFilter = document.getElementById('matches_status_filter');
    const matchesTbody       = document.getElementById('matches-tbody');

    function renderMatches() {
        const clubQ  = matchesClubInput.value.trim();
        const lowerQ = clubQ.toLowerCase();
        const ligaId = matchesLigaFilter.value;
        const status = matchesStatusFilter.value;

        const filtered = OYINLAR.filter(m => {
            if (ligaId && String(m.liga_id) !== ligaId) return false;
            if (status && m.holati !== status) return false;
            if (lowerQ && !m.mezbon_nomi.toLowerCase().includes(lowerQ) && !m.mehmon_nomi.toLowerCase().includes(lowerQ)) {
                return false;
            }
            return true;
        });

        if (!filtered.length) {
            matchesTbody.innerHTML = '<tr><td colspan="8" class="empty">Tanlangan shart bo‘yicha o‘yin topilmadi.</td></tr>';
            return;
        }

        matchesTbody.innerHTML = filtered.map((m, idx) => {
            const done = m.holati === 'Tugagan';
            const scoreHtml = done && m.mezbon_gol !== null && m.mehmon_gol !== null
                ? `<span class="score-pill">${escHtml(m.mezbon_gol)} : ${escHtml(m.mehmon_gol)}</span>`
                : `<span class="vs-pill">VS</span>`;
            const statusHtml = done
                ? `<span class="badge">Tugagan</span>`
                : `<span class="badge badge-plan">Rejalashtirilgan</span>`;
            return `<tr>
                <td>${idx + 1}</td>
                <td>${escHtml(m.liga_nomi)}</td>
                <td><b>${highlightText(m.mezbon_nomi, clubQ)}</b></td>
                <td style="text-align:center">${scoreHtml}</td>
                <td><b>${highlightText(m.mehmon_nomi, clubQ)}</b></td>
                <td>${escHtml(m.oyin_vaqti)}</td>
                <td>${escHtml(m.hakam_nomi || '—')}</td>
                <td>${statusHtml}</td>
            </tr>`;
        }).join('');
    }
    matchesClubInput.addEventListener('input', renderMatches);
    matchesLigaFilter.addEventListener('change', renderMatches);
    matchesStatusFilter.addEventListener('change', renderMatches);
    renderMatches();

    /* ---------- 6. 5-oyna: To'purarlar reytingi (Top 10) ---------- */
    const scorersFilter  = document.getElementById('scorers_liga_filter');
    const scorersContent = document.getElementById('scorers-content');

    function buildScorersTableHtml(list, showLeague) {
        const sorted = [...list].sort((a, b) =>
            (Number(b.gollar) - Number(a.gollar)) ||
            (Number(b.narxi_eur) - Number(a.narxi_eur)) ||
            (Number(a.id) - Number(b.id))
        ).slice(0, 10);

        if (!sorted.length) {
            return '<div class="hint-box">Ma’lumot topilmadi.</div>';
        }
        const medals = ['🥇', '🥈', '🥉'];
        const rowsHtml = sorted.map((r, i) => {
            const rank = medals[i] || (i + 1);
            const leagueSub = showLeague ? `<span class="sub">${escHtml(r.liga_nomi)}</span>` : '';
            return `<tr>
                <td><b>${rank}</b></td>
                <td><b>${escHtml(r.ism + ' ' + r.familiya)}</b></td>
                <td>${escHtml(r.jamoa_nomi)}${leagueSub}</td>
                <td><span class="badge">${escHtml(r.pozitsiya)}</span></td>
                <td>#${escHtml(r.raqam)}</td>
                <td>${escHtml(r.millati)}</td>
                <td class="num"><span class="goal-pill">⚽ ${escHtml(r.gollar ?? 0)}</span></td>
                <td class="num">${formatEur(r.narxi_eur)} €</td>
            </tr>`;
        }).join('');

        return `<div class="table-wrap"><table>
            <thead><tr>
                <th>O‘rin</th>
                <th>Futbolchi</th>
                <th>Jamoa</th>
                <th>Pozitsiya</th>
                <th>№</th>
                <th>Millati</th>
                <th class="num">Gollar</th>
                <th class="num">Narxi, €</th>
            </tr></thead>
            <tbody>${rowsHtml}</tbody>
        </table></div>`;
    }

    function renderScorers() {
        const sel = scorersFilter.value;
        if (sel === 'by_league') {
            scorersContent.innerHTML = LEAGUES.map(lg => {
                const sub = ALL_PLAYERS.filter(p => String(p.liga_id) === String(lg.id));
                return `<div class="league-block">
                    <h3 class="league-title">🏆 ${escHtml(lg.nomi)} (${escHtml(lg.davlat)}) — Top 10</h3>
                    ${buildScorersTableHtml(sub, false)}
                </div>`;
            }).join('');
        } else if (sel === 'all') {
            scorersContent.innerHTML = buildScorersTableHtml(ALL_PLAYERS, true);
        } else {
            const sub = ALL_PLAYERS.filter(p => String(p.liga_id) === sel);
            scorersContent.innerHTML = buildScorersTableHtml(sub, false);
        }
    }
    scorersFilter.addEventListener('change', renderScorers);
    renderScorers();
})();
</script>
</body>
</html>
