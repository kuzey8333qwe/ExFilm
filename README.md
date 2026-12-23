# ExFilm

PHP ve MySQL ile yazılmış film sitesi. Ziyaretçi filmleri listeler, türe göre süzer, arar ve izler; yönetici film ekler, düzenler ve siler.

## Kurulum (XAMPP)

PHP 8.0 ya da üstü gerekir; `fileinfo` ve `mbstring` eklentileri açık olmalı.

1. Depoyu `htdocs/ExFilm` klasörüne koyun, Apache ve MySQL'i başlatın.
2. phpMyAdmin'de `sinema` adlı bir veritabanı açın ve `sinema.sql` dosyasını içe aktarın.
3. `http://localhost/ExFilm/` adresinden kayıt olun.
4. İlk yöneticiyi phpMyAdmin'in SQL sekmesinden atayın:

   ```sql
   UPDATE users SET rol = 'admin' WHERE username = 'kullanici_adiniz';
   ```

Eski bir `sinema` veritabanınız varsa `sinema.sql` içindeki `denemeler` tablosunu ayrıca oluşturun; giriş onsuz çalışmaz.

Veritabanı bilgileri XAMPP varsayılanıdır. Başka sunucuda `EXFILM_DB_HOST`, `EXFILM_DB_PORT`, `EXFILM_DB_USER`, `EXFILM_DB_PASS` ve `EXFILM_DB_NAME` ortam değişkenleriyle verilir.

Örnek film açıklamaları bu proje için yazıldı. Örnek filmlerin afiş ve video dosyaları depoda yoktur, bu yüzden afişleri boş görünür. Büyük video yüklemek için `php.ini` içindeki `upload_max_filesize` ve `post_max_size` değerlerini yükseltin.

## Güvenlik

İlk sürümde bu açıklar vardı, sonradan kapatıldı:

| Sorun | Çözüm |
| --- | --- |
| Arama kutusunda SQL injection | Bütün sorgularda prepared statement |
| Düz metin şifre | `password_hash` / `password_verify`; eski kayıtlar ilk girişte dönüştürülür |
| Ekleme ve düzenleme işlemlerinde yetki kontrolü yoktu | Rol her işlemde sunucuda, veritabanından okunur |
| Yüklenen dosyanın adı ve türü denetlenmiyordu | Tür içerikten okunur, dosyaya rastgele ad verilir |
| Silme bağlantıyla yapılıyordu, formlar korumasızdı | Yalnız POST ve CSRF anahtarı |
| Film bilgileri bazı sayfalarda kaçışsız yazılıyordu (XSS) | Çıktıda `htmlspecialchars` |
| Girişten sonra oturum kimliği değişmiyordu | `session_regenerate_id` |
| Giriş ve kayıt sınırsız denenebiliyordu | Adres başına 15 dakikada 10 yanlış giriş, saatte 10 kayıt |
| Beklenmeyen hata sunucu bilgisini gösteriyordu | Ayrıntı yalnız sunucu günlüğünde |
| `sinema.sql` ve `.git` tarayıcıdan indirilebiliyordu | Apache'de `.htaccess` ile kapalı |

Bilinen eksik: şifre sıfırlama yok.

## Dosyalar

- `ortak.php`: oturum, yetki, CSRF ve dosya yükleme denetimi
- `db.php`: veritabanı bağlantısı
- `view_movie.php`, `film_izle.php`: film sayfası ve oynatma
- `film_*_islem.php`, `film_sil.php`: yönetici işlemleri
