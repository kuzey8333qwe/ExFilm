-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 06 Oca 2025, 02:00:46
-- Sunucu sürümü: 8.3.0
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `sinema`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `filmler`
--

CREATE TABLE `filmler` (
  `id` int NOT NULL,
  `baslik` varchar(255) NOT NULL,
  `yonetmen` varchar(255) NOT NULL,
  `yil` int NOT NULL,
  `tur` varchar(100) NOT NULL,
  `afis` varchar(255) NOT NULL,
  `eklenme_tarihi` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `aciklama` text,
  `user_id` int DEFAULT NULL,
  `imdb` varchar(10) DEFAULT NULL,
  `video_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `filmler`
--

INSERT INTO `filmler` (`id`, `baslik`, `yonetmen`, `yil`, `tur`, `afis`, `eklenme_tarihi`, `aciklama`, `user_id`) VALUES
(1, 'Inception', 'Christopher Nolan', 2010, 'Bilim Kurgu', 'afisler/inception-0-1000-0-1500-crop.jpg', '2024-10-23 10:38:21', 'Rüyalara girip sır çalan bir ekip, bu kez birinin zihnine fikir yerleştirmeye çalışır.', NULL),
(2, 'Blade Runner', 'Ridley Scott', 1982, 'Bilim Kurgu', 'afisler/vfzE3pjE5G7G7kcZWrA3fnbZo7V-0-1000-0-1500-crop.jpg', '2024-10-23 10:48:57', 'Geleceğin Los Angeles\'ında bir polis, insandan ayırt edilemeyen kaçak androidlerin peşine düşer.', NULL),
(3, 'Apocalypse Now', 'Francis Ford Coppola', 1979, 'Savaş', 'afisler/2690-apocalypse-now-0-1000-0-1500-crop.jpg', '2024-10-23 11:05:10', 'Vietnam Savaşı\'nda bir yüzbaşı, kontrolden çıkmış bir albayı bulmak için nehir boyunca ilerler.', NULL),
(4, 'Fight Club', 'David Fincher', 1999, 'Dram', 'afisler/51568-fight-club-0-1000-0-1500-crop.jpg', '2024-10-24 19:47:28', 'Hayatından bunalmış bir ofis çalışanı, karizmatik bir yabancıyla gizli bir dövüş kulübü kurar.', NULL),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Bilim Kurgu', 'afisler/117621-interstellar-0-1000-0-1500-crop.jpg', '2024-10-24 19:48:50', 'Dünya yaşanmaz hâle gelirken bir grup astronot insanlığa yeni bir yuva arar.', NULL),
(6, 'Pulp Fiction', 'Quentin Tarantino', 1994, 'Suç', 'afisler/51444-pulp-fiction-0-1000-0-1500-crop.jpg', '2024-10-24 19:50:13', 'Los Angeles\'ta suçluların, bir boksörün ve bir çantanın yolları iç içe geçen hikâyelerde kesişir.', NULL),
(7, 'Forrest Gump', 'Robert Zemeckis', 1994, 'Dram', 'afisler/2704-forrest-gump-0-1000-0-1500-crop.jpg', '2024-10-24 19:52:15', 'Saf ve iyi kalpli bir adam, farkında olmadan yakın tarihin büyük olaylarına karışır.', NULL),
(8, 'Stalker', 'Andrei Tarkovsky', 1979, 'Dram', 'afisler/51062-stalker-0-1000-0-1500-crop.jpg', '2024-10-24 19:53:23', 'Bir rehber, iki yolcuyu dileklerin gerçekleştiği söylenen yasak bölgeye götürür.', NULL),
(9, 'Come and See', 'Elem Klimov', 1985, 'Savaş', 'afisler/36192-come-and-see-0-1000-0-1500-crop.jpg', '2024-10-24 19:54:29', 'Belaruslu bir çocuk partizanlara katılır ve savaşın dehşetiyle yüz yüze gelir.', NULL),
(10, 'The Godfather', 'Francis Ford Coppola', 1972, 'Suç', 'afisler/51818-the-godfather-0-1000-0-1500-crop.jpg', '2024-10-24 19:55:40', 'Bir mafya ailesinin savaş kahramanı küçük oğlu, istemediği aile işinin başına geçer.', NULL),
(11, 'Eternal Sunshine of the Spotless Mind', 'Michel Gondry', 2004, 'Romantik', 'afisler/uBfQ7IGpi0jXSP3GPCzp9Pzm10v-0-1000-0-1500-crop.jpg', '2024-10-24 19:56:50', 'Ayrılan bir çift birbirini hafızasından sildirir, ama anılar kolay kolay gitmez.', NULL),
(12, 'The Silence of the Lambs', 'Jonathan Demme', 1991, 'Korku', 'afisler/51782-the-silence-of-the-lambs-0-1000-0-1500-crop.jpg', '2024-10-24 19:57:55', 'Genç bir FBI adayı, bir seri katili yakalamak için hapisteki başka bir katilden yardım ister.', NULL),
(13, 'No Country for Old Men', 'Joel Coen, Ethan Coen', 2007, 'Gerilim', 'afisler/ehLb2SQ3djlA1FrQKbP2WO3VH09-0-1000-0-1500-crop.jpg', '2024-10-24 19:58:53', 'Çölde para dolu bir çanta bulan adamın peşine acımasız bir kiralık katil düşer.', NULL),
(14, 'Memories of Murder', 'Bong Joon-ho', 2003, 'Suç', 'afisler/gawnVe9cFowdoDLo9Pok12NTw39-0-1000-0-1500-crop.jpg', '2024-10-24 20:00:16', 'İki dedektif, küçük bir Kore kasabasında kadınları öldüren katili sınırlı imkânlarla arar.', NULL),
(15, 'The Thing', 'John Carpenter', 1982, 'Korku', 'afisler/s5fH3GqFcHbi2F0NSBSh4KRNTc0-0-1000-0-1500-crop.jpg', '2024-10-24 20:01:26', 'Antarktika\'daki bir ekip, istediği kişinin kılığına girebilen bir yaratıkla mahsur kalır.', NULL),
(16, 'GoodFellas', 'Martin Scorsese', 1990, 'Suç', 'afisler/51383-goodfellas-0-1000-0-1500-crop.jpg', '2024-10-24 20:04:27', 'Mahallesindeki gangsterlere özenen bir genç, mafyada yükselir ve bedelini öder.', NULL),
(17, 'The Dark Knight', 'Christopher Nolan', 2008, 'Aksiyon', 'afisler/oefdD26aey8GPdx7Rm45PNncJdU-0-1000-0-1500-crop.jpg', '2024-10-24 20:05:41', 'Batman, Gotham\'ı kaosa sürüklemek isteyen Joker\'e karşı kendi sınırlarını sınar.', NULL),
(18, 'Whiplash', 'Damien Chazelle', 2014, 'Müzikal', 'afisler/4C9LHDxMsoYI0S3iMPZdm3Oevwo-0-1000-0-1500-crop.jpg', '2024-10-25 07:09:06', 'Hırslı bir davulcu, öğrencilerini acımasızca zorlayan bir hocanın orkestrasına girer.', NULL),
(19, 'The Shining', 'Stanley Kubrick', 1980, 'Korku', 'afisler/caoYMcjUamGoBVy65i1AHJBvdzw-0-1000-0-1500-crop.jpg', '2024-10-25 07:12:04', 'Kışın kapalı bir otele bekçilik eden yazar, ailesinin gözü önünde aklını yitirir.', NULL),
(20, 'The Truman Show', 'Peter Weir', 1998, 'Komedi', 'afisler/the-truman-show-0-1000-0-1500-crop.jpg', '2024-10-25 07:12:54', 'Sıradan bir adam, bütün hayatının bir televizyon programı olduğunu fark etmeye başlar.', NULL),
(21, 'The Matrix', 'Lana Wachowski, Lilly Wachowski', 1999, 'Bilim Kurgu', 'afisler/51518-the-matrix-0-1000-0-1500-crop.jpg', '2024-10-25 07:13:45', 'Bir yazılımcı, yaşadığı dünyanın makinelerin kurduğu bir simülasyon olduğunu öğrenir.', NULL),
(22, 'Taxi Driver', 'Martin Scorsese', 1976, 'Suç', 'afisler/51947-taxi-driver-0-1000-0-1500-crop.jpg', '2024-10-25 07:15:05', 'Uykusuz bir taksi şoförü, New York gecelerinde yalnızlaştıkça şiddete yaklaşır.', NULL),
(23, 'La La Land', 'Damien Chazelle', 2016, 'Romantik', 'afisler/240344-la-la-land-0-1000-0-1500-crop.jpg', '2024-10-25 07:19:05', 'Bir oyuncu adayı ile bir caz piyanisti, aşk ve hayalleri arasında denge kurmaya çalışır.', NULL),
(24, 'Parasite', 'Bong Joon-ho', 2019, 'Gerilim', 'afisler/426406-parasite-0-1000-0-1500-crop.jpg', '2024-10-25 07:22:06', 'Yoksul bir aile, zengin bir evin çalışanları olarak birer birer işe sızar.', NULL),
(25, 'Se7en', 'David Fincher', 1995, 'Suç', 'afisler/51345-se7en-0-1000-0-1500-crop.jpg', '2024-10-25 07:24:31', 'İki dedektif, cinayetlerini yedi ölümcül günaha göre işleyen bir katilin izini sürer.', NULL),
(26, 'Oppenheimer', 'Christopher Nolan', 2023, 'Tarih', 'afisler/784328-oppenheimer-0-1000-0-1500-crop.jpg', '2024-10-25 07:26:43', 'Atom bombasını geliştiren projeyi yöneten fizikçi, yaptığı işin sonuçlarıyla yüzleşir.', NULL),
(27, 'The Shawshank Redemption', 'Frank Darabont', 1994, 'Dram', 'afisler/zGINvGjdlO6TJRu9wESQvWlOKVT-0-1000-0-1500-crop.jpg', '2024-10-25 07:28:03', 'Haksız yere hapse giren bir bankacı, yıllar içinde umudunu ve bir dostluğu ayakta tutar.', NULL),
(28, 'Blade Runner 2049', 'Denis Villeneuve', 2017, 'Bilim Kurgu', 'afisler/265439-blade-runner-2049-0-1000-0-1500-crop.jpg', '2024-10-25 07:43:14', 'Yeni kuşak bir android avcısı, yıllar önce kaybolan Deckard\'a uzanan bir sır bulur.', NULL),
(29, 'Joker', 'Todd Phillips', 2019, 'Suç', 'afisler/406775-joker-0-1000-0-1500-crop.jpg', '2024-10-25 07:43:59', 'Toplumun dışladığı başarısız bir komedyen, Gotham\'ın en tanınan suçlusuna dönüşür.', NULL),
(30, 'The Wolf of Wall Street', 'Martin Scorsese', 2013, 'Komedi', 'afisler/86114-the-wolf-of-wall-street-0-1000-0-1500-crop.jpg', '2024-10-25 07:44:45', 'Bir borsa simsarı dolandırıcılıkla zenginleşir, FBI peşindeyken de hız kesmez.', NULL),
(31, 'Spirited Away', 'Hayao Miyazaki', 2001, 'Animasyon', 'afisler/51921-spirited-away-0-1000-0-1500-crop.jpg', '2024-10-25 07:45:48', 'Küçük bir kız, ailesini kurtarmak için ruhların hamamında çalışmak zorunda kalır.', NULL),
(32, 'Dead Poets Society', 'Peter Weir', 1989, 'Dram', 'afisler/51846-dead-poets-society-0-1000-0-1500-crop.jpg', '2024-10-25 07:46:28', 'Yatılı okula gelen edebiyat öğretmeni, öğrencilerine kendi seslerini bulmayı öğretir.', NULL),
(33, 'Django Unchained', 'Quentin Tarantino', 2012, 'Western', 'afisler/52516-django-unchained-0-1000-0-1500-crop.jpg', '2024-10-25 07:47:38', 'Özgürlüğüne kavuşan bir köle, bir ödül avcısıyla birlikte eşini kurtarmaya gider.', NULL),
(34, 'Shutter Island', 'Martin Scorsese', 2010, 'Gizem', 'afisler/45409-shutter-island-0-1000-0-1500-crop.jpg', '2024-10-25 07:52:04', 'İki federal polis, adadaki akıl hastanesinden kaybolan bir hastayı araştırır.', NULL),
(35, 'Inglourious Basterds', 'Quentin Tarantino', 2009, 'Savaş', 'afisler/41352-inglourious-basterds-0-1000-0-1500-crop.jpg', '2024-10-25 07:55:13', 'İşgal altındaki Fransa\'da iki ayrı intikam planı aynı sinema salonunda buluşur.', NULL),
(37, 'Eyes Wide Shut', 'Stanley Kubrick', 1999, 'Gerilim', 'afisler/51717-eyes-wide-shut-0-1000-0-1500-crop.jpg', '2024-10-25 07:59:54', 'Eşinin itirafıyla sarsılan bir doktor, gece boyunca gizli bir dünyanın içine çekilir.', NULL),
(38, 'Fallen Angels', 'Wong Kar-wai', 1995, 'Romantik', 'afisler/45489-fallen-angels-0-1000-0-1500-crop.jpg', '2024-10-25 08:02:06', 'Hong Kong gecelerinde bir tetikçinin ve dilsiz bir gencin yalnız hayatları kesişir.', NULL),
(39, 'Mad Max: Fury Road', 'George Miller', 2015, 'Bilim Kurgu', 'afisler/62780-mad-max-fury-road-0-1000-0-1500-crop.jpg', '2024-11-17 18:02:52', 'Çöle dönmüş bir dünyada Max ve Furiosa, bir zorbadan kaçan kadınlara yardım eder.', NULL),
(40, 'Gladiator', 'Ridley Scott', 2000, 'Savaş', 'afisler/51952-gladiator-2000-0-1000-0-1500-crop.jpg', '2024-11-19 06:17:06', 'İhanete uğrayan Romalı bir general, arenada gladyatör olarak intikam arar.', NULL),
(41, 'Good Will Hunting', 'Gus Van Sant', 1997, 'Dram', 'afisler/51621-good-will-hunting-0-1000-0-1500-crop.jpg', '2024-11-19 06:19:11', 'Üniversitede temizlik yapan bir matematik dehası, bir terapist sayesinde geçmişiyle yüzleşir.', NULL),
(42, 'Black Swan', 'Darren Aronofsky', 2010, 'Dram', 'afisler/bIjkE9Og0nulRycj144sCcQcsZ6-0-1000-0-1500-crop.jpg', '2024-11-19 06:21:30', 'Başrolü kapan bir balerin, kusursuzluk baskısı altında gerçeklikle bağını kaybeder.', NULL),
(43, '(500) Days of Summer', 'Marc Webb', 2009, 'Romantik', 'afisler/39350--500-days-of-summer-0-1000-0-1500-crop.jpg', '2024-11-19 06:22:43', 'Romantik bir genç, biten ilişkisini iyi ve kötü günleriyle karışık sırada hatırlar.', NULL),
(44, 'Scott Pilgrim vs. the World', 'Edgar Wright', 2010, 'Dram', 'afisler/2B5zjs5E3xerqAyowpw3QcOCyLq-0-1000-0-1500-crop.jpg', '2024-11-19 06:23:49', 'Bir basçı, sevdiği kızla çıkabilmek için onun yedi eski sevgilisini yenmek zorundadır.', NULL),
(45, 'The Lord of the Rings: The Fellowship of the Ring', 'Peter Jackson', 2001, 'Fantastik', 'afisler/1tX9ZlgVvWjAQhMs1vAfsYpi7VK-0-1000-0-1500-crop.jpg', '2024-11-19 06:24:59', 'Genç bir hobbit, güçlü bir yüzüğü yok etmek için sekiz yoldaşıyla yola çıkar.', NULL),
(46, 'The Lord of the Rings: The Two Towers', 'Peter Jackson', 2002, 'Fantastik', 'afisler/51929-the-lord-of-the-rings-the-two-towers-0-1000-0-1500-crop.jpg', '2024-11-19 06:25:48', 'Yüzük Kardeşliği dağılmışken Frodo yoluna devam eder, Rohan ise savaşa hazırlanır.', NULL),
(47, 'The Lord of the Rings: The Return of the King', 'Peter Jackson', 2003, 'Fantastik', 'afisler/xieWkPAgQrrk5wOyncayPd65hrp-0-1000-0-1500-crop.jpg', '2024-11-19 06:26:33', 'Orta Dünya son savaşına girerken Frodo ile Sam Hüküm Dağı\'na ulaşmaya çalışır.', NULL),
(48, 'Titanic', 'James Cameron', 1997, 'Dram', 'afisler/51524-titanic-0-1000-0-1500-crop.jpg', '2024-11-19 06:27:38', 'Batmaz denen gemide farklı sınıflardan iki genç birbirine âşık olur.', NULL),
(49, 'Star Wars', 'George Lucas', 1977, 'Fantastik', 'afisler/2706-star-wars-0-1000-0-1500-crop.jpg', '2024-11-19 06:28:45', 'Çiftlikte büyüyen Luke, bir prensesi kurtarmak için isyancılara katılır.', NULL),
(50, 'The Empire Strikes Back', 'Irvin Kershner', 1980, 'Fantastik', 'afisler/7BuH8itoSrLExs2YZSsM01Qk2no-0-1000-0-1500-crop.jpg', '2024-11-19 06:29:36', 'İsyancılar İmparatorluk\'tan kaçarken Luke, Jedi ustası Yoda\'dan eğitim alır.', NULL),
(51, 'Return of the Jedi', 'Richard Marquand', 1983, 'Fantastik', 'afisler/5wDrNqePjb5SOucrWQwiFu340vv-0-1000-0-1500-crop.jpg', '2024-11-19 06:30:08', 'Luke babasıyla yüzleşirken isyancılar yeni Ölüm Yıldızı\'na saldırır.', NULL),
(52, 'Star Wars: Episode I – The Phantom Menace', 'George Lucas', 1999, 'Fantastik', 'afisler/50711-star-wars-episode-i-the-phantom-menace-0-1000-0-1500-crop.jpg', '2024-11-19 06:30:50', 'İki Jedi, bir gezegen kuşatmasını çözmeye çalışırken Anakin adlı yetenekli bir çocukla tanışır.', NULL),
(53, 'Star Wars: Episode II – Attack of the Clones', 'George Lucas', 2002, 'Fantastik', 'afisler/50710-star-wars-episode-ii-attack-of-the-clones-0-1000-0-1500-crop.jpg', '2024-11-19 06:31:47', 'Galakside savaş yaklaşırken Anakin, korumakla görevli olduğu Padmé\'ye âşık olur.', NULL),
(54, 'Star Wars: Episode III – Revenge of the Sith', 'George Lucas', 2005, 'Fantastik', 'afisler/50709-star-wars-episode-iii-revenge-of-the-sith-0-1000-0-1500-crop.jpg', '2024-11-19 06:32:31', 'Anakin, sevdiklerini kaybetme korkusuyla karanlık tarafa sürüklenir.', NULL),
(55, 'Drive', 'Nicolas Winding Refn', 2011, 'Dram', 'afisler/nu7XIa67cXc2t7frXCE5voXUJcN.jpg-0-1000-0-1500-crop.jpg', '2024-11-19 06:33:28', 'Geceleri soygunculara şoförlük yapan bir dublör, komşusunu korumak isterken belaya girer.', NULL),
(56, 'Little Miss Sunshine', 'Jonathan Dayton, Valerie Faris', 2006, 'Dram', 'afisler/dOeM4R55TsAFBXCPNIDDMiJkePr-0-1000-0-1500-crop.jpg', '2024-11-19 06:34:04', 'Dağınık bir aile, küçük kızlarını güzellik yarışmasına yetiştirmek için eski bir minibüsle yola çıkar.', NULL),
(57, 'Up', 'Pete Docter', 2009, 'Animasyon', 'afisler/43302-up-0-1000-0-1500-crop.jpg', '2024-11-19 06:35:21', 'Yaşlı bir adam evini balonlarla uçurur, ama yanında davetsiz küçük bir yolcu vardır.', NULL),
(58, 'Aftersun', 'Charlotte Wells', 2022, 'Dram', 'afisler/868558-aftersun-0-1000-0-1500-crop.jpg', '2024-11-19 06:36:21', 'Bir kadın, babasıyla çocukken çıktığı Türkiye tatilini yıllar sonra yeniden anlamaya çalışır.', NULL),
(59, 'Prisoners', 'Denis Villeneuve', 2013, 'Dram', 'afisler/3w79tTsv6tmlT8Jww6snyPrgVok-0-1000-0-1500-crop.jpg', '2024-11-19 06:37:04', 'Kızı kaybolan bir baba, soruşturma yavaş ilerleyince adaleti kendi aramaya kalkar.', NULL),
(60, '2001: A Space Odyssey', 'Stanley Kubrick', 1968, 'Bilim Kurgu', 'afisler/eDiexVN4nO3ZdDZCDMiJOX5fQ5r-0-1000-0-1500-crop.jpg', '2024-11-19 06:37:57', 'Gizemli bir siyah taşın izindeki uzay yolculuğu, gemiyi yöneten bilgisayar yüzünden tehlikeye girer.', NULL),
(61, 'Memento', 'Christopher Nolan', 2000, 'Gizem', 'afisler/memento-0-1000-0-1500-crop.jpg', '2024-11-19 06:44:48', 'Yeni anı oluşturamayan bir adam, notlar ve dövmelerle eşinin katilini arar.', NULL),
(62, 'Alien', 'Ridley Scott', 1979, 'Korku', 'afisler/bg7K6VtUG7Ew70gQj6SSroD5d4R-0-1000-0-1500-crop.jpg', '2024-11-19 06:47:26', 'Bir uzay gemisinin mürettebatı, gemiye giren ölümcül bir yaratıkla baş başa kalır.', NULL),
(64, 'Catch Me If You Can', 'Steven Spielberg', 2002, 'Suç', 'afisler/51484-catch-me-if-you-can-0-1000-0-1500-crop.jpg', '2024-11-19 06:49:50', 'Genç bir dolandırıcı kimlikten kimliğe geçerken bir FBI ajanı izini sürer.', NULL),
(65, 'WALL·E', 'Andrew Stanton', 2008, 'Animasyon', 'afisler/45994-walle-0-1000-0-1500-crop.jpg', '2024-11-19 06:53:57', 'Terk edilmiş Dünya\'yı temizleyen küçük bir robot, EVE\'in peşinden uzaya gider.', NULL),
(66, 'Nightcrawler', 'Dan Gilroy', 2014, 'Gerilim', 'afisler/A9ANrAWlmIovxzjAIiOgseSLNc9-0-1000-0-1500-crop.jpg', '2024-11-19 06:54:53', 'Kaza ve suç görüntüsü satan bir kameraman, iyi bir görüntü için sınırları aşmaya başlar.', NULL),
(67, 'Howl’s Moving Castle', 'Hayao Miyazaki', 2004, 'Animasyon', 'afisler/49062-howl-s-moving-castle-0-1000-0-1500-crop.jpg', '2024-11-19 06:55:46', 'Lanetlenip yaşlanan genç bir kız, bir büyücünün yürüyen şatosuna sığınır.', NULL),
(68, 'Spider-Man', 'Sam Raimi', 2002, 'Fantastik', 'afisler/51561-spider-man-0-1000-0-1500-crop.jpg', '2024-11-19 06:56:26', 'Örümcek ısırığıyla güç kazanan bir öğrenci, bu gücün getirdiği sorumluluğu öğrenir.', NULL),
(69, 'Spider-Man 2', 'Sam Raimi', 2004, 'Fantastik', 'afisler/7JtMVM58MnzxWeyubzLpXBiVnDC-0-1000-0-1500-crop.jpg', '2024-11-19 06:57:04', 'Peter Parker iki hayatı arasında yorulurken karşısına mekanik kollu Doktor Ahtapot çıkar.', NULL),
(70, 'Spider-Man 3', 'Sam Raimi', 2007, 'Fantastik', 'afisler/uC2pAMjb32NIgQ1GdC1Bl6LZJc2-0-1000-0-1500-crop.jpg', '2024-11-19 06:57:39', 'Peter, siyah bir uzaylı kostümün içinde ortaya çıkan öfkesiyle mücadele eder.', NULL),
(71, 'Avatar', 'James Cameron', 2009, 'Fantastik', 'afisler/b7nR3eKeTOwHPKmDLUWunIGasKo-0-1000-0-1500-crop.jpg', '2024-11-19 06:58:26', 'Eski bir asker, Pandora\'da yerli halkın arasına karışır ve hangi tarafta duracağını seçer.', NULL),
(72, 'Requiem for a Dream', 'Darren Aronofsky', 2000, 'Gerilim', 'afisler/muym4jTjdLx7E6as09d1wlC3sOB-0-1000-0-1500-crop.jpg', '2024-11-19 06:59:39', 'Dört insanın hayalleri, bağımlılıkları yüzünden adım adım çöker.', NULL),
(73, 'A Quiet Place', 'John Krasinski', 2018, 'Korku', 'afisler/379687-a-quiet-place-0-1000-0-1500-crop.jpg', '2024-11-19 07:01:30', 'Bir aile, sese saldıran yaratıklardan korunmak için tam bir sessizlik içinde yaşar.', NULL),
(74, 'Home Alone', 'Chris Columbus', 1990, 'Aile', 'afisler/8IWPBT1rkAaI8Kpk5V3WfQRklJ7-0-1000-0-1500-crop.jpg', '2024-11-19 07:03:00', 'Noel\'de evde unutulan bir çocuk, iki hırsıza karşı evini tuzaklarla savunur.', NULL),
(75, 'It', 'Andy Muschietti', 2017, 'Korku', 'afisler/6uDpMsdn8bbZScDptbika5JEtSH-0-1000-0-1500-crop.jpg', '2024-11-28 07:13:41', 'Bir grup çocuk, kasabalarında korkularından beslenen palyaço kılıklı varlıkla yüzleşir.', NULL),
(76, 'A Clockwork Orange', 'Stanley Kubrick', 1971, 'Suç', 'afisler/51867-a-clockwork-orange-0-1000-0-1500-crop.jpg', '2024-11-28 07:16:27', 'Şiddet düşkünü bir genç, onu iyileştirmesi beklenen tartışmalı bir deneye katılır.', NULL),
(77, 'Before Sunrise', 'Richard Linklater', 1995, 'Romantik', 'afisler/51974-before-sunrise-0-1000-0-1500-crop.jpg', '2024-11-28 07:17:35', 'Trende tanışan iki yabancı, Viyana\'da sabaha kadar konuşarak dolaşır.', NULL),
(78, 'Batman Begins', 'Christopher Nolan', 2005, 'Fantastik', 'afisler/51784-batman-begins-0-1000-0-1500-crop.jpg', '2024-11-28 07:19:13', 'Ailesini kaybeden Bruce Wayne, korkusunu Gotham\'ı koruyan bir simgeye dönüştürür.', NULL),
(79, 'The Dark Knight Rises', 'Christopher Nolan', 2012, 'Fantastik', 'afisler/16550-the-dark-knight-rises-0-1000-0-1500-crop.jpg', '2024-11-28 07:20:08', 'Yıllardır ortalıkta görünmeyen Batman, Gotham\'ı ele geçiren Bane\'e karşı geri döner.', NULL),
(80, 'John Wick', 'Chad Stahelski', 2014, 'Suç', 'afisler/172076-john-wick-0-1000-0-1500-crop.jpg', '2024-11-28 07:21:19', 'Emekli bir tetikçi, köpeğini öldüren gençlerin peşine düşünce eski dünyasına döner.', NULL),
(81, 'John Wick: Chapter 2', 'Chad Stahelski', 2017, 'Suç', 'afisler/fWz9LMfdES80BsJKucgzI5ZJhnB-0-1000-0-1500-crop.jpg', '2024-11-28 07:22:16', 'John Wick, eski bir borcu ödemek için Roma\'da istemediği bir işi kabul eder.', NULL),
(82, 'John Wick: Chapter 3 – Parabellum', 'Chad Stahelski', 2019, 'Suç', 'afisler/390039-john-wick-chapter-3-parabellum-0-1000-0-1500-crop.jpg', '2024-11-28 07:22:58', 'Başına ödül konan John Wick, bütün tetikçiler peşindeyken New York\'tan kaçmaya çalışır.', NULL),
(83, 'Shrek', 'Andrew Adamson, Vicky Jenson', 2001, 'Animasyon', 'afisler/51344-shrek-0-1000-0-1500-crop.jpg', '2024-11-28 07:24:32', 'Yalnızlığı seven bir dev, bataklığını geri almak için bir prensesi kurtarmaya gider.', NULL),
(84, 'Amélie', 'Jean-Pierre Jeunet', 2001, 'Dram', 'afisler/pM20xF4WFyX7G3ie0YBXFp75aEC-0-1000-0-1500-crop.jpg', '2024-11-28 07:35:51', 'Paris\'te garsonluk yapan hayalperest bir kadın, gizlice başkalarını mutlu etmeye karar verir.', NULL),
(85, 'John Wick: Chapter 4', 'Chad Stahelski', 2023, 'Suç', 'afisler/530882-john-wick-chapter-4-0-1000-0-1500-crop.jpg', '2024-11-30 13:38:31', 'John Wick, özgürlüğünü kazanmak için Yüksek Şura\'nın gönderdiği güçlü bir rakibe meydan okur.', NULL),
(86, 'Top Gun', 'Tony Scott', 1986, 'Aksiyon', 'afisler/fKSZl8ONN7DQh5ujgdObRIFmhiZ-0-1000-0-1500-crop.jpg', '2025-01-01 12:22:33', 'Cesur ama kural tanımaz bir pilot, donanmanın en iyi uçuş okulunda yarışır.', NULL),
(87, 'Top Gun: Maverick', 'Joseph Kosinski', 2022, 'Aksiyon', 'afisler/293465-top-gun-maverick-0-1000-0-1500-crop.jpg', '2025-01-01 12:23:34', 'Yıllar sonra okula dönen Maverick, genç pilotları neredeyse imkânsız bir göreve hazırlar.', NULL),
(88, 'Léon: The Professional', 'Luc Besson', 1994, 'Aksiyon', 'afisler/gE8S02QUOhVnAmYu4tcrBlMTujz-0-1000-0-1500-crop.jpg', '2025-01-01 12:24:40', 'Yalnız yaşayan bir tetikçi, ailesi öldürülen küçük komşusunu yanına alır.', NULL),
(89, 'Kill Bill: Vol. 1', 'Quentin Tarantino', 2003, 'Aksiyon', 'afisler/9O50TVszkz0dcP5g6Ej33UhR7vw-0-1000-0-1500-crop.jpg', '2025-01-01 12:25:27', 'Düğün provasında ölüme terk edilen bir kadın, komadan uyanınca eski ekibinden intikam almaya başlar.', NULL),
(90, 'Kill Bill: Vol. 2', 'Quentin Tarantino', 2004, 'Aksiyon', 'afisler/bxbX4sHZHcy81dnNs4VAVs7HXDL-0-1000-0-1500-crop.jpg', '2025-01-01 12:25:56', 'Gelin, listesindeki son isimlere ve sonunda Bill\'e ulaşır.', NULL),
(91, 'Superbad', 'Greg Mottola', 2007, 'Komedi', 'afisler/47776-superbad-0-1000-0-1500-crop.jpg', '2025-01-01 12:27:26', 'Liseyi bitirmek üzere olan iki arkadaş, bir partiye içki götürmeye çalışırken geceyi altüst eder.', NULL),
(92, 'The Nice Guys', 'Shane Black', 2016, 'Komedi', 'afisler/216301-the-nice-guys-0-1000-0-1500-crop.jpg', '2025-01-01 12:27:56', '1970\'lerin Los Angeles\'ında uyumsuz iki dedektif, kayıp bir kızı ararken büyük bir komploya çarpar.', NULL),
(93, 'The Hangover', 'Todd Phillips', 2009, 'Komedi', 'afisler/40100-the-hangover-0-1000-0-1500-crop.jpg', '2025-01-01 12:28:26', 'Bekârlığa veda gecesinden hiçbir şey hatırlamayan üç arkadaş, kayıp damadı arar.', NULL),
(94, 'The Royal Tenenbaums', 'Wes Anderson', 2001, 'Komedi', 'afisler/5xw30y0pSaMtTcuZW5VaQPiR8qb-0-1000-0-1500-crop.jpg', '2025-01-01 12:29:08', 'Bir zamanların dâhi çocukları, yıllar sonra babalarının dönüşüyle aynı evde toplanır.', NULL),
(95, 'Dr. Strangelove or: How I Learned to Stop Worrying and Love the Bomb', 'Stanley Kubrick', 1964, 'Savaş', 'afisler/51218-dr-strangelove-or-how-i-learned-to-stop-worrying-and-love--0-1000-0-1500-crop.jpg', '2025-01-01 12:30:08', 'Kontrolden çıkan bir general nükleer saldırı emri verince liderler felaketi durdurmaya çalışır.', NULL),
(96, 'Inside Llewyn Davis', 'Joel Coen, Ethan Coen', 2013, 'Müzikal', 'afisler/73367-inside-llewyn-davis-0-1000-0-1500-crop.jpg', '2025-01-01 12:31:28', '1961\'in New York\'unda parasız bir folk şarkıcısı, müzikle geçinmek için bir hafta boyunca çabalar.', NULL),
(97, 'Sound of Metal', 'Darius Marder', 2019, 'Müzikal', 'afisler/432004-sound-of-metal-0-1000-0-1500-crop.jpg', '2025-01-01 12:31:59', 'İşitmesini hızla kaybeden bir davulcu, sessizlikle yaşamayı öğrenmek zorunda kalır.', NULL),
(98, '8 Mile', 'Curtis Hanson', 2002, 'Müzikal', 'afisler/dXzTrKwpbLpCqn8O70FUUhNbYQT-0-1000-0-1500-crop.jpg', '2025-01-01 12:32:38', 'Detroitli genç bir işçi, rap atışmalarında kendini kanıtlamaya çalışır.', NULL),
(99, 'Sing Street', 'John Carney', 2016, 'Müzikal', 'afisler/s0C78plmx3dFcO3WMnoXCz56FiN-0-1000-0-1500-crop.jpg', '2025-01-01 12:33:07', '1980\'lerin Dublin\'inde bir öğrenci, hoşlandığı kızı etkilemek için bir müzik grubu kurar.', NULL),
(100, 'Knives Out', 'Rian Johnson', 2019, 'Gizem', 'afisler/475370-knives-out-0-1000-0-1500-crop.jpg', '2025-01-01 12:34:51', 'Ünlü bir polisiye yazarı ölür ve bir dedektif, yalanlarla dolu ailesini sorgular.', NULL),
(101, 'Nope', 'Jordan Peele', 2022, 'Gizem', 'afisler/682547-nope-0-1000-0-1500-crop.jpg', '2025-01-01 12:35:19', 'At yetiştiren iki kardeş, çiftliklerinin üstünde dolaşan gizemli şeyi filme almaya çalışır.', NULL),
(102, 'Donnie Darko', 'Richard Kelly', 2001, 'Gizem', 'afisler/nmb4QhCRmdfNP6rgb81yUFgI83l-0-1000-0-1500-crop.jpg', '2025-01-01 12:35:44', 'Sorunlu bir genç, tavşan kostümlü birinden dünyanın 28 gün sonra biteceğini duyar.', NULL),
(103, 'The Lion King', 'Roger Allers, Rob Minkoff', 1994, 'Aile', 'afisler/ztuEReeV6ofpU1HxUV9AsR6aLoe-0-1000-0-1500-crop.jpg', '2025-01-01 12:37:14', 'Babasının ölümünden kendini suçlayan genç aslan Simba, yıllar sonra krallığına döner.', NULL),
(104, 'The Wild Robot', 'Chris Sanders', 2024, 'Aile', 'afisler/1071196-the-wild-robot-0-1000-0-1500-crop.jpg', '2025-01-01 12:37:44', 'Issız bir adaya düşen robot, öksüz bir kaz yavrusunu büyütmeyi öğrenir.', NULL),
(105, 'The Polar Express', 'Robert Zemeckis', 2004, 'Aile', 'afisler/48883-the-polar-express-0-1000-0-1500-crop.jpg', '2025-01-01 12:38:14', 'Noel\'e inancı azalan bir çocuk, gece evinin önünde duran trenle Kuzey Kutbu\'na gider.', NULL),
(106, 'The Iron Giant', 'Brad Bird', 1999, 'Aile', 'afisler/46280-the-iron-giant-0-1000-0-1500-crop.jpg', '2025-01-01 12:38:39', 'Bir çocuk, uzaydan gelen dev bir robotla arkadaş olur ve onu ordudan saklar.', NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` varchar(20) NOT NULL DEFAULT 'kullanici',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `users`
--

-- Hazır kullanıcı yok: siteden kayıt olun, sonra ilk yöneticiyi README'deki komutla atayın.

--
-- Giriş ve kayıt denemeleri (deneme sınırı için, 1 günden eskiler silinir)
--

CREATE TABLE `denemeler` (
  `id` int NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `islem` varchar(20) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `zaman` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY `ara` (`islem`, `ip`, `zaman`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `filmler`
--
ALTER TABLE `filmler`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Tablo için indeksler `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `filmler`
--
ALTER TABLE `filmler`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- Tablo için AUTO_INCREMENT değeri `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `filmler`
--
ALTER TABLE `filmler`
  ADD CONSTRAINT `filmler_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
