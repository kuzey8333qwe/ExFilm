<?php
require_once 'ortak.php';

$errorMessage = ""; // Hata mesajı için değişken
$bilgi = $_SESSION['success_message'] ?? ''; // kayıt sayfasından gelir, bir kez gösterilir
unset($_SESSION['success_message']);

// Doğruysa kullanıcının kaydını, değilse null döndürür.
function giris_dene(mysqli $conn, string $ad, string $sifre): ?array
{
    $stmt = $conn->prepare("SELECT id, username, password FROM users WHERE username = ?");
    $stmt->bind_param("s", $ad);
    $stmt->execute();
    $user = $stmt->get_result()->fetch_assoc();

    if (!$user) {
        // Yine de hash hesaplanır: cevap süresinden kullanıcı adının var olup olmadığı anlaşılmasın.
        password_hash('yok', PASSWORD_DEFAULT);
        return null;
    }

    $kayit = $user['password'];
    $eskiKayit = password_get_info($kayit)['algo'] === null; // hash'ten önceki düz metin kayıt
    $dogru = $eskiKayit ? hash_equals($kayit, $sifre) : password_verify($sifre, $kayit);
    if (!$dogru) return null;

    // Düz metin kayıt ilk doğru girişte hash'e çevrilir.
    if (password_needs_rehash($kayit, PASSWORD_DEFAULT)) {
        $hash = password_hash($sifre, PASSWORD_DEFAULT);
        $stmt = $conn->prepare("UPDATE users SET password = ? WHERE id = ?");
        $stmt->bind_param("si", $hash, $user['id']);
        $stmt->execute();
    }
    return $user;
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    post_zorunlu();
    $deneme = deneme_siniri($conn, 'giris', 10, 15);
    // Şifre kırpılmaz: baştaki ve sondaki boşluk şifrenin parçası olabilir.
    $sifre = is_string($_POST['password'] ?? null) ? $_POST['password'] : '';
    $user = giris_dene($conn, alan($_POST, 'username'), $sifre);
    if ($user) {
        deneme_sil($conn, $deneme); // yalnız başarısız denemeler sayılır
        session_regenerate_id(true); // girişten önceki oturum kimliği geçersiz olur
        unset($_SESSION['csrf']);
        $_SESSION['username'] = $user['username'];
        header("Location: index.php"); // Ana sayfaya yönlendir
        exit();
    }
    $errorMessage = "Kullanıcı adı ya da şifre hatalı."; // hangisi olduğu söylenmez
}
?>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giriş Yap - Beyaz Perde</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://db.onlinewebfonts.com/c/629ed6829f706958b9bdf4f6300dfca0?family=Sharp+Grotesk+SmBold+20+Regular" rel="stylesheet">
    <style>
       
        :root {
            --primary-color: #2563eb;
            --primary-hover: #1d4ed8;
            --dark-bg: #0f172a;
            --darker-bg: #020617;
            --light-text: #e2e8f0;
            --lighter-text: #f8fafc;
            --border-color: #1e293b;
            --pink-accent: rgb(255, 0, 119);
            --max-content-width: 1200px;
        }
        
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        
        body {
            font-family: 'Arial', sans-serif;
            background-color: var(--darker-bg);
            color: var(--light-text);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            line-height: 1.6;
            background-image: url('arkaplan.jpg'); /* Arkaplan resmi ekleyebilirsiniz */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }
        
        /* LOGIN CONTAINER */
        .login-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }
        
        .login-box {
            background-color: rgba(15, 23, 42, 0.9); /* Saydam koyu arkaplan */
            border-radius: 12px;
            padding: 40px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            border: 1px solid var(--border-color);
            backdrop-filter: blur(5px); /* Arkaplanı bulanıklaştırır */
        }
        
        .login-title {
            font-size: 28px;
            text-align: center;
            margin-bottom: 30px;
            color: var(--lighter-text);
            font-family: 'Sharp Grotesk SmBold 20 Regular', sans-serif;
        }
        
        .login-form .form-group {
            margin-bottom: 20px;
        }
        
        .login-form label {
            display: block;
            font-size: 14px;
            color: var(--light-text);
            margin-bottom: 8px;
        }
        
        .login-form input {
            width: 100%;
            padding: 12px 15px;
            border-radius: 8px;
            background-color: var(--darker-bg);
            color: var(--lighter-text);
            font-size: 14px;
            outline: none;
            transition: all 0.3s ease;
            border: 1px solid var(--border-color);
        }
        
        .login-form input:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 2px rgba(37, 99, 235, 0.3);
        }
        
        .login-btn {
            width: 100%;
            padding: 12px;
            background-color: var(--primary-color);
            color: var(--lighter-text);
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-top: 10px;
        }
        
        .login-btn:hover {
            background-color: var(--primary-hover);
        }
        
        .error-message {
            color: #ff6b6b;
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }
        
        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: var(--light-text);
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .back-link:hover {
            color: var(--primary-color);
        }
        
        /* RESPONSIVE STYLES */
        @media (max-width: 768px) {
            .login-box {
                padding: 30px;
            }
            
            .login-title {
                font-size: 24px;
            }
        }
        
        @media (max-width: 480px) {
            .login-box {
                padding: 25px;
            }
        }
    </style>

</head>
<body>
    <div class="login-container">
        <div class="login-box">
            <h1 class="login-title">Giriş Yap</h1>
            
            <form method="POST" action="giris_yap.php" class="login-form">
                <?php echo csrf_alani(); ?>
                <div class="form-group">
                    <label for="username">Kullanıcı Adı</label>
                    <input type="text" name="username" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Şifre</label>
                    <input type="password" name="password" required>
                </div>
                
                <button type="submit" class="login-btn">Giriş Yap</button>
                
                <?php if ($bilgi): ?>
                    <p><?php echo e($bilgi); ?></p>
                <?php endif; ?>

                <?php if ($errorMessage): ?>
                    <p class="error-message"><?php echo e($errorMessage); ?></p>
                <?php endif; ?>
                
                <a href="index.php" class="back-link">Ana Sayfaya Dön</a>
            </form>
        </div>
    </div>
</body>
</html>
