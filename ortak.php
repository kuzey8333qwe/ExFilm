<?php
// Bütün sayfaların ortak parçası: oturum, veritabanı, yetki ve form güvenliği.

// Beklenmeyen hatanın ayrıntısı (dosya yolu, sorgu) ziyaretçiye değil sunucu günlüğüne gider.
ini_set('display_errors', '0');
set_exception_handler(function (Throwable $hata) {
    error_log('ExFilm: ' . $hata);
    http_response_code(500);
    die("Beklenmeyen bir hata oluştu.");
});

session_set_cookie_params([
    'httponly' => true,   // JavaScript oturum çerezini okuyamaz
    'samesite' => 'Lax',  // başka siteden gelen POST ile çerez gitmez
    'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
]);
ini_set('session.use_strict_mode', '1'); // sunucunun vermediği oturum kimliği kabul edilmez
session_start();
require_once __DIR__ . '/db.php';

// Veritabanından ya da kullanıcıdan gelen metin HTML'e hep bununla yazılır (XSS önlemi).
function e($metin): string
{
    return htmlspecialchars((string)$metin, ENT_QUOTES, 'UTF-8');
}

// Rol oturumdan değil her istekte veritabanından okunur: yetkisi alınan kullanıcı hemen etkilenir.
function rol_getir(mysqli $conn): string
{
    if (!isset($_SESSION['username'])) return 'misafir';
    $stmt = $conn->prepare("SELECT rol FROM users WHERE username = ?");
    $stmt->bind_param("s", $_SESSION['username']);
    $stmt->execute();
    $user = $stmt->get_result()->fetch_assoc();
    return $user['rol'] ?? 'misafir';
}

function admin_zorunlu(mysqli $conn): void
{
    if (!isset($_SESSION['username'])) {
        header("Location: giris_yap.php");
        exit;
    }
    if (rol_getir($conn) !== 'admin') {
        http_response_code(403);
        die("Bu işlem için yetkiniz yok.");
    }
}

function csrf_anahtari(): string
{
    if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(32));
    return $_SESSION['csrf'];
}

// Her POST formunun içine konur.
function csrf_alani(): string
{
    return '<input type="hidden" name="csrf" value="' . csrf_anahtari() . '">';
}

// İstek gerçekten bu sitedeki formdan mı geldi? (CSRF önlemi)
function post_zorunlu(): void
{
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
        http_response_code(405);
        die("Bu sayfaya doğrudan erişilemez.");
    }
    // post_max_size aşılınca PHP $_POST'u boş bırakır; yanıltıcı "form" hatası yerine nedeni söylenir.
    if (!$_POST && (int)($_SERVER['CONTENT_LENGTH'] ?? 0) > 0) {
        http_response_code(413);
        die("Gönderilen dosyalar sunucu sınırını aşıyor.");
    }
    $gelen = $_POST['csrf'] ?? '';
    if (!is_string($gelen) || !hash_equals(csrf_anahtari(), $gelen)) {
        http_response_code(403);
        die("Form doğrulanamadı. Sayfayı yenileyip tekrar deneyin.");
    }
}

// Aynı adresten kısa sürede çok deneme yapılmasını engeller (şifre tahmini, toplu kayıt).
// Önce yazar sonra sayar: aynı anda gelen istekler de sınıra takılır. Kaydın id'sini döndürür.
function deneme_siniri(mysqli $conn, string $islem, int $enFazla, int $dakika): int
{
    $ip = $_SERVER['REMOTE_ADDR'];
    $conn->query("DELETE FROM denemeler WHERE zaman < NOW() - INTERVAL 1 DAY"); // adresler gereğinden uzun saklanmasın
    $stmt = $conn->prepare("INSERT INTO denemeler (islem, ip) VALUES (?, ?)");
    $stmt->bind_param("ss", $islem, $ip);
    $stmt->execute();
    $id = (int)$conn->insert_id;

    $stmt = $conn->prepare("SELECT COUNT(*) FROM denemeler WHERE islem = ? AND ip = ? AND zaman > NOW() - INTERVAL ? MINUTE");
    $stmt->bind_param("ssi", $islem, $ip, $dakika);
    $stmt->execute();
    if ($stmt->get_result()->fetch_row()[0] > $enFazla) {
        deneme_sil($conn, $id); // reddedilen istek bekleme süresini uzatmasın
        http_response_code(429);
        die("Çok fazla deneme yapıldı. $dakika dakika sonra tekrar deneyin.");
    }
    return $id;
}

function deneme_sil(mysqli $conn, int $id): void
{
    $stmt = $conn->prepare("DELETE FROM denemeler WHERE id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
}

// Formdan metin alır; dizi ya da bozuk UTF-8 gibi beklenmeyen bir şey gelirse boş metin döner.
function alan(array $kaynak, string $ad): string
{
    $deger = $kaynak[$ad] ?? '';
    return is_string($deger) && mb_check_encoding($deger, 'UTF-8') ? trim($deger) : '';
}

const AFIS_TURLERI = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp'];
const VIDEO_TURLERI = ['video/mp4' => 'mp4'];

// İstek yarıda kalırsa (hatalı ikinci dosya, veritabanı hatası) o ana kadar yüklenenler silinir.
// Kayıt başarılı olunca sayfa bu listeyi boşaltır.
$yeniDosyalar = [];
register_shutdown_function(function () {
    foreach ($GLOBALS['yeniDosyalar'] as $yol) @unlink(__DIR__ . '/' . $yol);
});

// Artık hiçbir filmin kullanmadığı afişi ya da videoyu diskten siler.
function dosya_temizle(mysqli $conn, ?string $yol): void
{
    if (!preg_match('~^(afisler|Uploads)/[^/\\\\]+$~', (string)$yol)) return; // yalnız yükleme klasörleri
    $stmt = $conn->prepare("SELECT COUNT(*) FROM filmler WHERE afis = ? OR video_path = ?");
    $stmt->bind_param("ss", $yol, $yol);
    $stmt->execute();
    $tamYol = __DIR__ . '/' . $yol;
    if ($stmt->get_result()->fetch_row()[0] == 0 && is_file($tamYol)) unlink($tamYol);
}

// Yüklenen dosyayı denetler ve yeni adla kaydeder; dosya seçilmediyse '' döner.
// Tür dosya adından değil içeriğinden okunur, ad ve uzantı bizden gelir: "resim.php" sunucuya yazılamaz.
function dosya_yukle(string $ad, string $klasor, array $turler, int $enFazlaMb): string
{
    $dosya = $_FILES[$ad] ?? null;
    if ($dosya === null || $dosya['error'] === UPLOAD_ERR_NO_FILE) return '';
    if ($dosya['error'] !== UPLOAD_ERR_OK) die("Dosya yüklenemedi (hata " . (int)$dosya['error'] . ").");
    if ($dosya['size'] > $enFazlaMb * 1024 * 1024) die("Dosya çok büyük, en fazla $enFazlaMb MB olmalı.");

    $tur = (new finfo(FILEINFO_MIME_TYPE))->file($dosya['tmp_name']);
    if (!isset($turler[$tur])) die("Bu dosya türü kabul edilmiyor. Kabul edilenler: " . implode(', ', $turler) . ".");

    $hedefKlasor = __DIR__ . '/' . $klasor;
    if (!is_dir($hedefKlasor)) mkdir($hedefKlasor, 0755, true);
    $yol = $klasor . '/' . bin2hex(random_bytes(16)) . '.' . $turler[$tur];
    if (!move_uploaded_file($dosya['tmp_name'], __DIR__ . '/' . $yol)) die("Dosya kaydedilemedi.");
    $GLOBALS['yeniDosyalar'][] = $yol;
    return $yol;
}

// Film formunun ortak alanları; eksik ya da hatalıysa durur.
function film_formu(): array
{
    $film = [];
    foreach (['baslik', 'yonetmen', 'tur', 'aciklama'] as $ad) $film[$ad] = alan($_POST, $ad);
    $film['yil'] = filter_var(alan($_POST, 'yil'), FILTER_VALIDATE_INT, ['options' => ['min_range' => 1880, 'max_range' => 2100]]);
    if (in_array('', $film, true) || $film['yil'] === false) die("Lütfen tüm zorunlu alanları doğru doldurun.");
    if (mb_strlen($film['baslik']) > 255 || mb_strlen($film['yonetmen']) > 255 || mb_strlen($film['tur']) > 100) die("Alanlardan biri çok uzun.");
    $film['imdb'] = alan($_POST, 'imdb'); // isteğe bağlı
    if (mb_strlen($film['imdb']) > 10) die("IMDb puanı çok uzun.");
    return $film;
}
