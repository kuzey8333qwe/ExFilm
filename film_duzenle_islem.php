<?php
require_once 'ortak.php';
post_zorunlu();
admin_zorunlu($conn);

$film_id = (int)alan($_POST, 'id');
$film = film_formu();

$stmt = $conn->prepare("SELECT afis, video_path FROM filmler WHERE id = ?");
$stmt->bind_param("i", $film_id);
$stmt->execute();
$eski = $stmt->get_result()->fetch_assoc();
if (!$eski) {
    http_response_code(404);
    die("Film bulunamadı.");
}

// Yeni dosya seçilmediyse ('') eskisi kalır.
$afis = dosya_yukle('afis', 'afisler', AFIS_TURLERI, 5) ?: $eski['afis'];
$video = dosya_yukle('video', 'Uploads', VIDEO_TURLERI, 1600) ?: $eski['video_path'];

$stmt = $conn->prepare("UPDATE filmler SET baslik = ?, yonetmen = ?, yil = ?, tur = ?, aciklama = ?, imdb = ?, afis = ?, video_path = ? WHERE id = ?");
$stmt->bind_param("ssisssssi", $film['baslik'], $film['yonetmen'], $film['yil'], $film['tur'], $film['aciklama'], $film['imdb'], $afis, $video, $film_id);
$stmt->execute();
$yeniDosyalar = []; // kayıt tamam, dosyalar kalıcı
if ($afis !== $eski['afis']) dosya_temizle($conn, $eski['afis']);
if ($video !== $eski['video_path']) dosya_temizle($conn, $eski['video_path']);

header("Location: view_movie.php?id=$film_id");
exit;
