<?php
require_once 'ortak.php';

$film_id = (int)alan($_GET, 'film_id');
$stmt = $conn->prepare("SELECT * FROM filmler WHERE id = ?");
$stmt->bind_param("i", $film_id); // ID değeri parametre olarak bağlanır
$stmt->execute();
$film = $stmt->get_result()->fetch_assoc(); // Film bilgileri dizi olarak alınır

// Film bulunamadıysa hata mesajı gösterilir
if (!$film) {
    http_response_code(404);
    die("Film bulunamadı.");
}
$videoPath = $film['video_path'] ?? '';
?>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title><?= htmlspecialchars($film['baslik']) ?> - İzle</title> <!-- Sayfa başlığına film adı yazılır -->
    <link rel="stylesheet" href="style.css"> <!-- Stil dosyası eklenir -->
</head>
<body>

    <!-- Sayfa içeriği -->
    <div class="container" style="color:#fff; text-align:center; margin-top: 30px;">
        <h1 style="color:#fff;"><?= htmlspecialchars($film['baslik']) ?></h1> <!-- Film başlığı ekrana yazdırılır -->

        <?php if (!empty($videoPath) && is_file(__DIR__ . '/' . $videoPath)): ?> <!-- Video dosyası varsa ve sunucuda mevcutsa -->
            <video width="720" style="max-width: 100%;" controls> <!-- HTML5 video oynatıcı -->
                <source src="<?= e($videoPath) ?>" type="video/mp4"> <!-- Video dosyası buradan alınır -->
                Tarayıcınız bu videoyu desteklemiyor. <!-- Desteklemeyen tarayıcılar için mesaj -->
            </video>
        <?php else: ?>
            <p style="color:red;">Bu filme ait bir video bulunamadı.</p> <!-- Dosya yoksa uyarı verilir -->
        <?php endif; ?>

        <br><br>
        <a class="btn btn-secondary" style="color:#9fb8d0;" href="view_movie.php?id=<?= (int)$film['id'] ?>">Film Sayfasına Geri Dön</a> <!-- Geri dönüş butonu -->
    </div>

</body>
</html>
