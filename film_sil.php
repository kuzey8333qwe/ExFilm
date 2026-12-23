<?php
require_once 'ortak.php';
post_zorunlu(); // silme bağlantıyla (GET) yapılmaz: bir resim adresi bile film sildirebilirdi
admin_zorunlu($conn);

$film_id = (int)alan($_POST, 'id');
$stmt = $conn->prepare("SELECT afis, video_path FROM filmler WHERE id = ?");
$stmt->bind_param("i", $film_id);
$stmt->execute();
$film = $stmt->get_result()->fetch_assoc();

$stmt = $conn->prepare("DELETE FROM filmler WHERE id = ?");
$stmt->bind_param("i", $film_id);
$stmt->execute();
if ($film) {
    dosya_temizle($conn, $film['afis']);
    dosya_temizle($conn, $film['video_path']);
}

header("Location: filmler.php");
exit;
