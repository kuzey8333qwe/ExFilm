<?php
require_once 'ortak.php';
post_zorunlu();
admin_zorunlu($conn); // form sayfası gizli olsa da istek doğrudan buraya gelebilir: yetki burada da sorulur

$film = film_formu();
$imdb = alan($_POST, 'imdb');
if (mb_strlen($imdb) > 10) die("IMDb puanı çok uzun.");

$afis = dosya_yukle('afis', 'afisler', AFIS_TURLERI, 5);
if ($afis === '') die("Afiş seçilmedi.");
$video = dosya_yukle('video', 'Uploads', VIDEO_TURLERI, 1600);

$stmt = $conn->prepare("INSERT INTO filmler (baslik, yonetmen, yil, tur, afis, aciklama, imdb, video_path) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
$stmt->bind_param("ssisssss", $film['baslik'], $film['yonetmen'], $film['yil'], $film['tur'], $afis, $film['aciklama'], $imdb, $video);
$stmt->execute();
$yeniDosyalar = []; // kayıt tamam, dosyalar kalıcı

header("Location: view_movie.php?id=" . $conn->insert_id);
exit;
