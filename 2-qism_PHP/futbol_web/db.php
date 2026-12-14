<?php
/**
 * db.php — MySQL bazasiga ulanish (mysqli)
 * - Baza: futbol_chempionati
 * - Xatoliklar istisno (exception) sifatida ushlanadi
 * - Ulanish UTF-8 (utf8mb4) kodlashda ishlaydi
 */
declare(strict_types=1);

// ---- Sozlamalar ----
const DB_HOST  = 'localhost';
const DB_PORT  = 3306;
const DB_USER  = 'root';
const DB_PASS  = 'root';                // MySQL root paroli (XAMPP MySQL bo'lsa bo'sh '')
const DB_NAME  = 'futbol_chempionati';
const DB_DEBUG = true;                  // Amaliyotda true; real serverda false qiling!

// mysqli xatolarini istisnoga aylantiramiz
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

try {
    $conn = mysqli_connect(DB_HOST, DB_USER, DB_PASS, DB_NAME, DB_PORT);

    if (!$conn) {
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
       . '<p>XAMPP’da MySQL ishga tushganini, <b>futbol_chempionati</b> bazasi yaratilganini '
       . 'va <code>db.php</code> sozlamalarini (parol/port) tekshiring.</p>' . $tafsilot . '</div>');
}
