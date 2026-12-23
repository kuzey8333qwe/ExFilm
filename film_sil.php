<?php
require_once 'ortak.php';
post_zorunlu(); // silme bağlantıyla (GET) yapılmaz: bir resim adresi bile film sildirebilirdi
admin_zorunlu($conn);

$film_id = (int)alan($_POST, 'id');
$stmt = $conn->prepare("DELETE FROM filmler WHERE id = ?");
$stmt->bind_param("i", $film_id);
$stmt->execute();

header("Location: filmler.php");
exit;
