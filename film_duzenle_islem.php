<?php
require_once 'ortak.php';
post_zorunlu();
admin_zorunlu($conn);

$film_id = (int)alan($_POST, 'id');
$film = film_formu();
$afis = dosya_yukle('afis', 'afisler', AFIS_TURLERI, 5);
$video = dosya_yukle('video', 'Uploads', VIDEO_TURLERI, 1600);

// Yeni dosya seçilmediyse ('') eski afiş ve video yolu korunur.
$stmt = $conn->prepare("UPDATE filmler SET baslik = ?, yonetmen = ?, yil = ?, tur = ?, aciklama = ?,
        afis = COALESCE(NULLIF(?, ''), afis), video_path = COALESCE(NULLIF(?, ''), video_path) WHERE id = ?");
$stmt->bind_param("ssissssi", $film['baslik'], $film['yonetmen'], $film['yil'], $film['tur'], $film['aciklama'], $afis, $video, $film_id);
$stmt->execute();

header("Location: view_movie.php?id=$film_id");
exit;
