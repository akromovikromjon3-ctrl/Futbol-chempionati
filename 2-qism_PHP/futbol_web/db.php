<?php
/**
 * db.php — MySQL bazasiga ulanish (mysqli)
 * - Baza: futbol_chempionati
 * - Xatoliklar istisno (exception) sifatida ushlanadi
 * - Ulanish UTF-8 (utf8mb4) kodlashda ishlaydi
 */
declare(strict_types=1);

/**
 * Muhit o'zgaruvchisini (Vercel Environment Variables) o'qiydi;
 * topilmasa lokal XAMPP standart qiymatini qaytaradi.
 */
function env_or(string $key, string $default, bool $allowEmpty = false): string
{
    $v = getenv($key);
    if ($v !== false && ($allowEmpty || $v !== '')) {
        return $v;
    }
    foreach ([$_ENV, $_SERVER] as $source) {
        if (array_key_exists($key, $source)) {
            $val = (string)$source[$key];
            if ($allowEmpty || $val !== '') {
                return $val;
            }
        }
    }
    return $default;
}

// ---- Sozlamalar (Vercel env -> yo'q bo'lsa lokal MySQL) ----
define('DB_HOST', env_or('DB_HOST', 'localhost'));
define('DB_PORT', (int)env_or('DB_PORT', '3306'));
define('DB_USER', env_or('DB_USER', 'root'));
define('DB_PASS', env_or('DB_PASS', 'root', true));
define('DB_NAME', env_or('DB_NAME', 'futbol_chempionati'));
$sslEnv = env_or('DB_SSL', '');
$autoTidb = ($sslEnv === '' && str_contains(strtolower(DB_HOST), 'tidbcloud.com'));
define('DB_SSL', $autoTidb || in_array(strtolower($sslEnv), ['1', 'true', 'yes', 'on'], true));
define('DB_DEBUG', in_array(strtolower(env_or('DB_DEBUG', 'true')), ['1', 'true', 'yes', 'on'], true));

// mysqli xatolarini istisnoga aylantiramiz
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

try {
    $conn = mysqli_init();
    if (!$conn) {
        throw new mysqli_sql_exception('mysqli_init ishga tushmadi');
    }

    if (DB_SSL) {
        $caCandidates = array_filter([
            env_or('DB_CA', ''),
            __DIR__ . '/certs/isrgrootx1.pem',
            '/etc/ssl/certs/ca-certificates.crt',
            '/etc/pki/tls/certs/ca-bundle.crt',
        ]);
        $caPath = null;
        foreach ($caCandidates as $candidate) {
            if (is_file($candidate)) {
                $caPath = $candidate;
                break;
            }
        }
        mysqli_ssl_set($conn, null, null, $caPath, null, null);
        $sslFlag = $caPath ? MYSQLI_CLIENT_SSL : MYSQLI_CLIENT_SSL_DONT_VERIFY_SERVER_CERT;
        $ok = mysqli_real_connect($conn, DB_HOST, DB_USER, DB_PASS, DB_NAME, DB_PORT, null, $sslFlag);
    } else {
        $ok = mysqli_real_connect($conn, DB_HOST, DB_USER, DB_PASS, DB_NAME, DB_PORT);
    }

    if (!$ok) {
        throw new mysqli_sql_exception(mysqli_connect_error() ?: 'Noma’lum ulanish xatosi');
    }

    // UTF-8: o‘zbek (o‘, g‘) va barcha belgilar to‘g‘ri saqlanishi uchun
    if (!mysqli_set_charset($conn, 'utf8mb4')) {
        throw new mysqli_sql_exception('UTF-8 kodlashni o‘rnatib bo‘lmadi');
    }
} catch (mysqli_sql_exception $e) {
    error_log('[DB] Ulanish xatosi: ' . $e->getMessage());
    http_response_code(500);

    $tafsilot = DB_DEBUG
        ? '<pre style="background:#fee2e2;padding:12px;border-radius:8px;white-space:pre-wrap">'
          . htmlspecialchars($e->getMessage(), ENT_QUOTES, 'UTF-8') . '</pre>'
        : '';

    exit('<div style="font-family:system-ui,sans-serif;max-width:640px;margin:60px auto">'
       . '<h2 style="color:#b91c1c">Ma’lumotlar bazasiga ulanib bo‘lmadi</h2>'
       . '<p>Lokal kompyuterda XAMPP MySQL ishga tushganini yoki Vercel’da '
       . '<code>DB_HOST</code>, <code>DB_PORT</code>, <code>DB_USER</code>, <code>DB_PASS</code>, <code>DB_NAME</code> '
       . 'sozlamalari to‘g‘ri kiritilganini tekshiring.</p>' . $tafsilot . '</div>');
}
