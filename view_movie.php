<?php
require_once 'ortak.php';

$film_id = (int)alan($_GET, 'id');
$stmt = $conn->prepare("SELECT * FROM filmler WHERE id = ?");
$stmt->bind_param("i", $film_id);
$stmt->execute();
$film = $stmt->get_result()->fetch_assoc();
if (!$film) {
    http_response_code(404);
    die("Film bulunamadı.");
}
$rol = rol_getir($conn);
?>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo e($film['baslik']); ?> - Beyaz Perde</title>
    <link rel="stylesheet" href="style.css">
    <style>
        body, .container { background-color: #020617; color: #fff; }
        h1 { color: #fff; }
        a { color: #9fb8d0; }
        .detay { display: flex; flex-wrap: wrap; gap: 24px; }
        .detay img { width: 240px; max-width: 100%; height: auto; }
        .detay > div { flex: 1 1 280px; overflow-wrap: anywhere; }
        .islemler { display: flex; flex-wrap: wrap; gap: 16px; align-items: center; margin-top: 20px; }
    </style>
</head>
<body>
    <div class="container">
        <h1><?php echo e($film['baslik']); ?></h1>
        <div class="detay">
            <img src="<?php echo e($film['afis']); ?>" alt="<?php echo e($film['baslik']); ?>">
            <div>
                <p><strong>Yönetmen:</strong> <?php echo e($film['yonetmen']); ?></p>
                <p><strong>Yıl:</strong> <?php echo e($film['yil']); ?></p>
                <p><strong>Tür:</strong> <?php echo e($film['tur']); ?></p>
                <?php if (!empty($film['imdb'])): ?>
                    <p><strong>IMDb:</strong> <?php echo e($film['imdb']); ?></p>
                <?php endif; ?>
                <p><?php echo nl2br(e($film['aciklama'])); ?></p>
            </div>
        </div>
        <div class="islemler">
            <?php if (!empty($film['video_path'])): ?>
                <a href="film_izle.php?film_id=<?php echo (int)$film['id']; ?>">Filmi İzle</a>
            <?php endif; ?>
            <?php if ($rol === 'admin'): ?>
                <a href="film_duzenle.php?id=<?php echo (int)$film['id']; ?>">Düzenle</a>
                <form method="POST" action="film_sil.php" onsubmit="return confirm('Bu film silinsin mi?');">
                    <?php echo csrf_alani(); ?>
                    <input type="hidden" name="id" value="<?php echo (int)$film['id']; ?>">
                    <button type="submit">Sil</button>
                </form>
            <?php endif; ?>
            <a href="filmler.php">Filmlere Dön</a>
        </div>
    </div>
</body>
</html>
