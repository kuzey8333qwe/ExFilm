<?php
// Bağlantı bilgileri: varsayılanlar XAMPP içindir. Başka sunucuda ortam değişkeniyle verilir, koda yazılmaz.
$servername = getenv('EXFILM_DB_HOST') ?: "localhost";
$username = getenv('EXFILM_DB_USER') ?: "root";
$password = getenv('EXFILM_DB_PASS') ?: "";
$dbname = getenv('EXFILM_DB_NAME') ?: "sinema";
$port = (int)(getenv('EXFILM_DB_PORT') ?: 3306);

// Hata olunca istisna fırlatılır: başarısız sorgu sessizce "başarılı" görünmesin.
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

try {
    $conn = new mysqli($servername, $username, $password, $dbname, $port);
    $conn->set_charset('utf8mb4');
} catch (mysqli_sql_exception $e) {
    // Ayrıntı ziyaretçiye değil sunucu günlüğüne gider
    error_log('ExFilm veritabanı: ' . $e->getMessage());
    http_response_code(500);
    die("Veritabanına bağlanılamadı.");
}
unset($username, $password); // sayfalardaki aynı adlı değişkenlerle karışmasın
