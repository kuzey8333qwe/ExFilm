<?php
// Eski adres: oynatma film_izle.php'de. Eski bağlantılar kırılmasın diye yönlendirir.
header("Location: film_izle.php?film_id=" . (int)($_GET['id'] ?? 0));
exit;
