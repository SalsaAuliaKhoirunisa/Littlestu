/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.0.2-MariaDB, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: littlestu
-- ------------------------------------------------------
-- Server version	13.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `username` varchar(80) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES
(1,'Admin LITTLESTU','littlestu','admin@littlestu.id','$2y$12$sP1xSTOzaXFch6ItGpzn/OfpId4mHlRxKvWReUsxxtXs37wJHalTa','2026-11-19 18:21:21','2026-11-19 18:21:21');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `analytics_events`
--

DROP TABLE IF EXISTS `analytics_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `analytics_events` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `event_type` varchar(40) NOT NULL,
  `product_id` int(11) unsigned DEFAULT NULL,
  `meta` varchar(120) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `event_type` (`event_type`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analytics_events`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `analytics_events` WRITE;
/*!40000 ALTER TABLE `analytics_events` DISABLE KEYS */;
INSERT INTO `analytics_events` VALUES
(1,'size_calc',NULL,'L','2026-11-19 18:27:51'),
(2,'product_view',3,NULL,'2026-11-19 18:29:16'),
(3,'product_view',7,NULL,'2026-11-19 18:34:49'),
(4,'product_view',2,NULL,'2026-11-19 18:34:53'),
(5,'product_view',3,NULL,'2026-11-19 18:34:54'),
(6,'product_view',11,NULL,'2026-11-19 18:34:55'),
(7,'product_view',7,NULL,'2026-11-19 18:34:55'),
(8,'product_view',2,NULL,'2026-11-19 18:34:57'),
(9,'product_view',3,NULL,'2026-11-19 18:34:58'),
(10,'product_view',11,NULL,'2026-11-19 18:34:59'),
(11,'product_view',7,NULL,'2026-11-19 18:35:01'),
(12,'product_view',11,NULL,'2026-11-19 18:35:12'),
(13,'product_view',3,NULL,'2026-11-19 18:35:14'),
(14,'product_view',4,NULL,'2026-11-19 18:35:22'),
(15,'product_view',8,NULL,'2026-11-19 18:35:31'),
(16,'product_view',4,NULL,'2026-11-19 18:35:38'),
(17,'product_view',8,NULL,'2026-11-19 18:35:41'),
(18,'product_view',9,NULL,'2026-11-20 01:55:36'),
(19,'click_wa',9,'L','2026-11-20 01:55:42'),
(20,'size_calc',NULL,'XL / 2L','2026-11-20 01:56:02'),
(21,'size_calc',NULL,'L','2026-11-20 01:56:03'),
(22,'size_calc',NULL,'XL / 2L','2026-11-20 01:56:04'),
(23,'size_calc',NULL,'L','2026-11-20 01:56:10'),
(24,'size_calc',NULL,'XL / 2L','2026-11-20 01:56:13'),
(25,'size_calc',NULL,'L','2026-11-20 01:56:15'),
(26,'size_calc',NULL,'XL / 2L','2026-11-20 01:56:21'),
(27,'product_view',4,NULL,'2026-11-20 02:26:02'),
(28,'product_view',3,NULL,'2026-11-20 02:26:14'),
(29,'product_view',2,NULL,'2026-11-20 02:26:18'),
(30,'product_view',3,NULL,'2026-11-20 02:26:19'),
(31,'product_view',4,NULL,'2026-11-20 02:26:45'),
(32,'product_view',2,NULL,'2026-11-20 13:01:49'),
(33,'click_wa',2,'L','2026-11-20 13:02:01'),
(34,'product_view',4,NULL,'2026-11-20 13:02:31'),
(35,'product_view',4,NULL,'2026-11-20 13:02:36'),
(36,'product_view',3,NULL,'2026-11-20 13:03:35'),
(37,'product_view',3,NULL,'2026-11-20 13:03:40'),
(38,'size_calc',NULL,'L','2026-11-20 13:06:04'),
(39,'product_view',8,NULL,'2026-11-20 13:07:19'),
(40,'size_calc',NULL,'L','2026-11-20 13:07:39'),
(41,'size_calc',NULL,'L','2026-11-20 13:07:42'),
(42,'size_calc',NULL,'XL / 2L','2026-11-20 13:07:44'),
(43,'size_calc',NULL,'L','2026-11-20 13:07:45'),
(44,'size_calc',NULL,'XL / 2L','2026-11-20 13:07:46'),
(45,'product_view',8,NULL,'2026-11-20 13:08:12'),
(46,'size_calc',NULL,'XL / 2L','2026-11-20 13:15:24'),
(47,'size_calc',NULL,'XL / 2L','2026-11-20 13:15:26'),
(48,'product_view',11,NULL,'2026-11-20 13:22:21'),
(49,'product_view',11,NULL,'2026-11-20 16:20:22'),
(50,'product_view',7,NULL,'2026-11-20 16:20:29'),
(51,'product_view',2,NULL,'2026-11-20 17:31:29'),
(52,'product_view',3,NULL,'2026-11-20 17:32:20'),
(53,'click_shopee',3,NULL,'2026-11-20 17:32:25'),
(54,'product_view',3,NULL,'2026-11-21 12:57:01'),
(55,'product_view',11,NULL,'2026-11-21 12:57:03'),
(56,'product_view',4,NULL,'2026-11-21 19:32:07');
/*!40000 ALTER TABLE `analytics_events` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `faqs`
--

DROP TABLE IF EXISTS `faqs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `faqs` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faqs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `faqs` WRITE;
/*!40000 ALTER TABLE `faqs` DISABLE KEYS */;
INSERT INTO `faqs` VALUES
(1,'Bagaimana jika ukuran anak berada di antara dua size?','Kami menyarankan memilih satu ukuran lebih besar agar pakaian lebih leluasa dipakai bergerak dan dapat digunakan lebih lama seiring pertumbuhan si kecil. Kamu juga bisa memakai fitur Kalkulator Ukuran di atas.',1,1),
(2,'Apakah bahan pakaian aman dan adem untuk kulit sensitif?','Ya. Seluruh koleksi LITTLESTU menggunakan bahan katun pilihan, rajut halus, dan denim ringan yang menyerap keringat serta bebas dari tekstur kasar.',2,1),
(3,'Bagaimana cara memesan dan kapan jadwal pengiriman?','Pemesanan dapat dilakukan langsung melalui Shopee, TikTok Shop, atau WhatsApp Admin. Pesanan yang terkonfirmasi sebelum pukul 15.00 WIB akan dikirim pada hari yang sama (Senin–Sabtu).',3,1),
(4,'Bagaimana tips mencuci agar warna dan serat tetap awet?','Cuci menggunakan air bersuhu normal dengan deterjen lembut, hindari pemutih, dan jemur di tempat teduh dengan posisi pakaian dibalik bagian dalamnya.',4,1);
/*!40000 ALTER TABLE `faqs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `lookbook_slides`
--

DROP TABLE IF EXISTS `lookbook_slides`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lookbook_slides` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `pill_label` varchar(80) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `hotspots` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lookbook_slides`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `lookbook_slides` WRITE;
/*!40000 ALTER TABLE `lookbook_slides` DISABLE KEYS */;
INSERT INTO `lookbook_slides` VALUES
(1,'Look 01 / Everyday Sweet','Zula Sleeveless & Kania Denim','Perpaduan atasan putih bertekstur renda dengan celana denim gelap yang rapi.','images/zula.jpeg','[{\"slug\":\"zula-tops\",\"label\":\"Zula Tops \\u00b7 Rp88rb\",\"top\":26,\"left\":58},{\"slug\":\"kania-jeans\",\"label\":\"Kania Jeans \\u00b7 Rp108rb\",\"top\":48,\"left\":66}]',1,1),
(2,'Look 02 / Casual Classic','Jiwoo Striped Shirt & Grey Skort','Gaya kasual ala Korea dengan kemeja katun sejuk dan rok celana lipit.','images/jiwoo3.jpeg','[{\"slug\":\"jiwoo-shirt\",\"label\":\"Jiwoo Shirt \\u00b7 Rp68rb\",\"top\":26,\"left\":58},{\"slug\":\"grey-skort\",\"label\":\"Grey Skort \\u00b7 Rp94rb\",\"top\":48,\"left\":66}]',2,1),
(3,'Look 03 / Active Denim','Haenim Light Blue Denim','Celana denim ringan unisex yang adem dan fleksibel untuk bermain seharian.','images/haenim3.jpeg','[{\"slug\":\"haenim-jeans\",\"label\":\"Haenim Jeans \\u00b7 Rp98rb\",\"top\":38,\"left\":62}]',3,1);
/*!40000 ALTER TABLE `lookbook_slides` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'2026-11-20-000001','App\\Database\\Migrations\\CreateLittlestuSchema','default','App',1795112481,1),
(2,'2026-11-20-000002','App\\Database\\Migrations\\AddUsernameToAdmins','default','App',1795113192,2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `newsletter_subscribers`
--

DROP TABLE IF EXISTS `newsletter_subscribers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletter_subscribers` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(180) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletter_subscribers`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `newsletter_subscribers` WRITE;
/*!40000 ALTER TABLE `newsletter_subscribers` DISABLE KEYS */;
/*!40000 ALTER TABLE `newsletter_subscribers` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(100) NOT NULL,
  `name` varchar(150) NOT NULL,
  `category` varchar(120) NOT NULL,
  `category_label` varchar(60) NOT NULL,
  `badge` varchar(50) DEFAULT NULL,
  `badge_style` varchar(20) NOT NULL DEFAULT 'default',
  `price_label` varchar(100) NOT NULL,
  `price_min` int(11) unsigned NOT NULL DEFAULT 0,
  `sizes_available` varchar(80) NOT NULL DEFAULT 'S,M,L,2L,3L,4L',
  `size_note` varchar(100) NOT NULL DEFAULT 'Tersedia dalam ukuran S–4L',
  `description` text DEFAULT NULL,
  `primary_image` varchar(255) NOT NULL,
  `secondary_image` varchar(255) DEFAULT NULL,
  `gallery_images` text DEFAULT NULL,
  `colors` text DEFAULT NULL,
  `pair_slugs` text DEFAULT NULL,
  `shopee_url` text DEFAULT NULL,
  `tiktok_url` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `views_count` int(11) unsigned NOT NULL DEFAULT 0,
  `clicks_shopee` int(11) unsigned NOT NULL DEFAULT 0,
  `clicks_tiktok` int(11) unsigned NOT NULL DEFAULT 0,
  `clicks_wa` int(11) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES
(1,'alicia-set','Alicia Set','girls setelan','Setelan','Best Seller','default','Rp108.000 – Rp138.000',108000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Setelan atasan rajut berkerah dan rok lipit warna abu-abu, lembut di kulit dan nyaman dipakai untuk aktivitas harian maupun acara santai si kecil.','images/alicia2.jpeg','images/alicia3.jpeg','[\"images\\/alicia2.jpeg\",\"images\\/alicia3.jpeg\",\"images\\/alicia4.jpeg\"]','[{\"name\":\"Abu-abu\",\"hex\":\"#b8b8b8\",\"image\":\"images\\/alicia2.jpeg\"}]','[\"grey-skort\",\"clarisa-top\"]','https://shopee.co.id/LITTLESTU-SETELAN-ROK-ANAK-PEREMPUAN-ALICIA-SET-i.7430022.29589084734','https://www.tiktok.com/@littlestu.kidswear',0,1,142,38,19,14,'2026-11-19 18:21:21','2026-11-19 18:36:29'),
(2,'jiwoo-shirt','Jiwoo Shirt','girls boys tops','Kemeja','Unisex','sage','Rp68.000 – Rp98.000',68000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Kemeja anak unisex dengan potongan santai dan bahan katun sejuk, cocok dipadukan dengan celana jeans maupun skort.','images/jiwoo.jpeg','images/jiwoo4.jpeg','[\"images\\/jiwoo.jpeg\",\"images\\/jiwoo2.jpeg\",\"images\\/jiwoo3.jpeg\",\"images\\/jiwoo4.jpeg\"]','[{\"name\":\"Biru\",\"hex\":\"#86b6d8\",\"image\":\"images\\/jiwoo3.jpeg\"},{\"name\":\"Pink\",\"hex\":\"#e8a7b8\",\"image\":\"images\\/jiwoo2.jpeg\"}]','[\"haenim-jeans\",\"grey-skort\"]','https://shopee.co.id/LITTLE-STU-kemeja-anak-perempuan-laki-laki-JIWOO-SHIRT-i.7430022.49812956481','https://www.tiktok.com/@littlestu.kidswear',1,2,123,31,15,13,'2026-11-19 18:21:21','2026-11-20 17:31:29'),
(3,'haenim-jeans','Haenim Jeans','girls boys bottoms','Denim','Unisex','sage','Rp98.000 – Rp118.000',98000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Celana denim ringan unisex dengan warna biru muda dan pinggang nyaman, bebas dipakai bermain seharian tanpa terasa panas.','images/haenim.jpeg','images/haenim4.jpeg','[\"images\\/haenim.jpeg\",\"images\\/haenim2.jpeg\",\"images\\/haenim3.jpeg\",\"images\\/haenim4.jpeg\"]','[{\"name\":\"Light Blue Denim\",\"hex\":\"#9bb8cf\",\"image\":\"images\\/haenim.jpeg\"}]','[\"jiwoo-shirt\",\"hb-shirt\"]','https://shopee.co.id/LITTLESTU-JEANS-ANAK-UNISEX-HAENIM-JEANS-i.7430022.57614022245','https://www.tiktok.com/@littlestu.kidswear',1,3,106,25,11,9,'2026-11-19 18:21:21','2026-11-21 12:57:01'),
(4,'zula-tops','Zula Tops','girls tops','Atasan','Lookbook Star','default','Rp88.000 – Rp118.000',88000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Atasan tanpa lengan dengan jahitan kontras dan aksen tekstur renda yang manis, sangat cocok dipadukan dengan Kania Jeans maupun Haenim Jeans.','images/zula.jpeg','images/zula2.jpeg','[\"images\\/zula.jpeg\",\"images\\/zula2.jpeg\",\"images\\/zula3.jpeg\"]','[{\"name\":\"Putih\",\"hex\":\"#f7f4ef\",\"image\":\"images\\/zula.jpeg\"}]','[\"kania-jeans\",\"haenim-jeans\"]','https://id.shp.ee/84ng9Z7B','https://www.tiktok.com/@littlestu.kidswear',1,4,96,21,13,7,'2026-11-19 18:21:21','2026-11-21 19:32:07'),
(5,'naeil-jumpsuit','Naeil Jumpsuit','girls setelan','Overall','Playful Pick','default','Rp98.000 – Rp128.000',98000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Jumpsuit denim dengan tali silang yang praktis dipakai dan memberi tampilan aktif serta manis untuk si kecil.','images/naeil.jpeg',NULL,'[\"images\\/naeil.jpeg\"]','[{\"name\":\"Blue Denim\",\"hex\":\"#2f4154\",\"image\":\"images\\/naeil.jpeg\"}]','[\"jiwoo-shirt\",\"hb-shirt\"]','https://shopee.co.id/LITTLESTU-Baju-Kodok-OverAll-NAEIL-OVERALL-i.7430022.29512327425','https://www.tiktok.com/@littlestu.kidswear',1,5,64,16,8,5,'2026-11-19 18:21:21','2026-11-19 18:21:21'),
(6,'sevvy-set','Sevvy Set','girls setelan','Setelan','Two-Tone','default','Rp158.000',158000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Setelan dua warna yang segar dan ceria dengan detail bordir halus, terbuat dari bahan ringan yang memudahkan anak bebas bergerak.','images/sevvy.jpeg',NULL,'[\"images\\/sevvy.jpeg\"]','[{\"name\":\"Merah Bata\",\"hex\":\"#8b2e2e\",\"image\":\"images\\/sevvy.jpeg\"},{\"name\":\"Green\",\"hex\":\"#8BCF72\",\"image\":\"images\\/sevvy.jpeg\"}]','[\"alicia-set\",\"naeil-jumpsuit\"]','https://shopee.co.id/LITTLESTU-SETELAN-ANAK-PEREMPUAN-SEVVY-SET-i.7430022.29442486519','https://www.tiktok.com/@littlestu.kidswear',1,6,52,12,6,4,'2026-11-19 18:21:21','2026-11-19 18:21:21'),
(7,'uni-trousers','Uni Trousers','girls bottoms','Celana','Size S–5L','default','Rp78.000 – Rp98.000',78000,'S,M,L,2L,3L,4L,5L','Tersedia dalam ukuran S–5L','Celana panjang esensial dengan potongan lurus yang rapi hingga ukuran 5L, mudah dipadukan dengan atasan apa pun di lemari si kecil.','images/uni.jpeg',NULL,'[\"images\\/uni.jpeg\"]','[{\"name\":\"Hitam\",\"hex\":\"#1a1613\",\"image\":\"images\\/uni.jpeg\"}]','[\"hb-shirt\",\"jiwoo-shirt\"]','https://shopee.co.id/LITTLESTU-CELANA-ANAK-PEREMPUAN-UNI-TROUSERS-i.7430022.50916179288','https://www.tiktok.com/@littlestu.kidswear',1,7,51,11,5,3,'2026-11-19 18:21:21','2026-11-20 16:20:29'),
(8,'kania-jeans','Kania Jeans','boys bottoms girls bottoms','Denim','Unisex','sage','Rp108.000 – Rp138.000',108000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Celana jeans anak unisex dengan potongan lurus dan jahitan kontras yang tangguh untuk menemani aktivitas bermain.','images/kania.jpeg','images/kania2.jpeg','[\"images\\/kania.jpeg\",\"images\\/kania2.jpeg\",\"images\\/kania3.jpeg\"]','[{\"name\":\"Dark Denim\",\"hex\":\"#273445\",\"image\":\"images\\/kania.jpeg\"}]','[\"zula-tops\",\"jiwoo-shirt\"]','https://shopee.co.id/LITTLESTU-CELANA-JEANS-ANAK-KANIA-JEANS-i.7430022.54809542702','https://www.tiktok.com/@littlestu.kidswear',1,8,77,18,9,6,'2026-11-19 18:21:21','2026-11-20 13:08:11'),
(9,'grey-skort','Grey Skort','girls bottoms','Skort','Rok Celana','default','Rp94.000',94000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Rok lipit dengan celana pengaman di bagian dalam (skort), memberi tampilan anggun sekaligus leluasa saat anak berlari.','images/grey.jpeg','images/grey2.jpeg','[\"images\\/grey.jpeg\",\"images\\/grey2.jpeg\"]','[{\"name\":\"Abu-abu\",\"hex\":\"#b5b7ba\",\"image\":\"images\\/grey.jpeg\"}]','[\"clarisa-top\",\"jiwoo-shirt\"]','https://shopee.co.id/LITTLESTU-ROK-ANAK-PEREMPUAN-GREY-SKORT-i.7430022.51109550280','https://www.tiktok.com/@littlestu.kidswear',1,9,82,19,10,8,'2026-11-19 18:21:21','2026-11-20 01:55:42'),
(10,'clarisa-top','Clarisa Top','girls tops','Atasan','New Arrival','default','Rp169.000',169000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Atasan lengan panjang dengan aksen peplum kontras yang anggun, sangat serasi dipadukan dengan celana denim maupun skort.','images/clarisa.jpeg','images/clarisa 1.jpeg','[\"images\\/clarisa.jpeg\",\"images\\/clarisa 1.jpeg\",\"images\\/clarisa2.jpeg\"]','[{\"name\":\"Grey Peplum\",\"hex\":\"#8e9094\",\"image\":\"images\\/clarisa.jpeg\"}]','[\"grey-skort\",\"haenim-jeans\"]','https://shopee.co.id/LITTLESTU-Atasan-Anak-Perempuan-Clarisa-Top-i.7430022.29945076761','https://www.tiktok.com/@littlestu.kidswear',1,10,69,15,7,6,'2026-11-19 18:21:21','2026-11-19 18:21:21'),
(11,'hb-shirt','HB Shirt','girls tops','Kemeja','Monochrome','default','Rp68.000 – Rp108.000',68000,'S,M,L,2L,3L,4L','Tersedia dalam ukuran S–4L','Kemeja kasual anak perempuan dengan pilihan warna monokrom hitam dan putih, mudah dipadukan dengan celana jeans maupun rok.','images/hbshirt.jpeg','images/hbshirt2.jpeg','[\"images\\/hbshirt.jpeg\",\"images\\/hbshirt2.jpeg\"]','[{\"name\":\"Hitam\",\"hex\":\"#1a1613\",\"image\":\"images\\/hbshirt.jpeg\"},{\"name\":\"Putih\",\"hex\":\"#ffffff\",\"image\":\"images\\/hbshirt2.jpeg\"}]','[\"uni-trousers\",\"haenim-jeans\"]','http://shopee.co.id/LITTLESTU-Kemeja-Anak-Perempuan-HB-Shirt-i.7430022.45207279299','https://www.tiktok.com/@littlestu.kidswear',1,11,64,13,5,4,'2026-11-19 18:21:21','2026-11-21 12:57:03');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `author_name` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `product_tag` varchar(120) NOT NULL,
  `rating` tinyint(1) NOT NULL DEFAULT 5,
  `quote` text NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES
(1,'Bunda Nadia','Jakarta Selatan','Alicia Set · Size L',5,'Bahannya lembut banget dan rajutannya rapi, nggak bikin gatal di kulit anakku yang aktif. Dipakai jalan seharian tetap adem dan jatuhnya cantik!',1,1),
(2,'Mama Rania','Surabaya','Haenim Jeans & Jiwoo Shirt',5,'Denimnya ringan dan pinggangnya karet elastis, jadi anakku gampang gerak dan lari-larian. Kemeja Jiwoo-nya juga sejuk dipakai kembaran kakak-adik.',2,1),
(3,'Bunda Clara','Bandung','Grey Skort · Size 3L',5,'Suka sekali karena di balik roknya sudah ada celana dalaman yang nyaman. Pengiriman cepat dan dikemas rapi.',3,1);
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `site_settings`
--

DROP TABLE IF EXISTS `site_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_settings` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(80) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `site_settings` WRITE;
/*!40000 ALTER TABLE `site_settings` DISABLE KEYS */;
INSERT INTO `site_settings` VALUES
(1,'topbar_text','Koleksi Pakaian Anak Ukuran S–5L • Bahan Lembut & Ramah Kulit • Pengiriman Seluruh Indonesia','2026-11-19 18:21:21'),
(2,'hero_badge','Koleksi Pilihan 2026','2026-11-19 18:21:21'),
(3,'hero_note','Edisi Harian & Akhir Pekan','2026-11-19 18:21:21'),
(4,'hero_title','Little Style, Big Personality.','2026-11-19 18:21:21'),
(5,'hero_subtitle','Pakaian anak dengan potongan santai dan bahan katun pilihan yang lembut di kulit — dirancang supaya si kecil bebas bergerak, bermain seharian, dan tetap tampil rapi di setiap momen.','2026-11-19 18:21:21'),
(6,'hero_image','images/zula3.jpeg','2026-11-19 18:21:21'),
(7,'hero_float_slug','alicia-set','2026-11-19 18:21:21'),
(8,'promo_kicker','Penawaran Toko Resmi','2026-11-19 18:21:21'),
(9,'promo_title','Voucher & Harga Spesial di Marketplace Resmi','2026-11-19 18:21:21'),
(10,'promo_desc','Nikmati potongan harga koleksi pilihan, gratis ongkir, dan kemudahan pembayaran langsung melalui toko resmi LITTLESTU di Shopee dan TikTok Shop.','2026-11-19 18:21:21'),
(11,'about_title','Dibuat untuk Anak yang Aktif Bergerak','2026-11-19 18:21:21'),
(12,'about_quote','“Kami percaya gaya anak bukan soal mengikuti tren orang dewasa, melainkan memberi ruang bagi mereka untuk bebas bermain dan menjadi diri sendiri.”','2026-11-19 18:21:21'),
(13,'about_desc','LITTLESTU hadir untuk orang tua yang menginginkan anaknya tampil rapi tanpa mengorbankan kenyamanan. Setiap potongan kami rancang dari bahan yang lembut di kulit dan dijahit kuat untuk menemani hari-hari aktif si kecil — dari bermain di taman hingga acara keluarga.','2026-11-19 18:21:21'),
(14,'whatsapp_number','6281288107710','2026-11-19 18:21:21'),
(15,'shopee_url','https://id.shp.ee/84ng9Z7B','2026-11-19 18:21:21'),
(16,'tiktok_url','https://www.tiktok.com/@littlestu.kidswear','2026-11-19 18:21:21'),
(17,'instagram_url','https://www.instagram.com/littlestu.id?stkn=MWRndjBvcnh6ZTdnNg==','2026-11-19 18:21:21');
/*!40000 ALTER TABLE `site_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `size_guides`
--

DROP TABLE IF EXISTS `size_guides`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `size_guides` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `size_code` varchar(30) NOT NULL,
  `age_range` varchar(50) NOT NULL,
  `height_range` varchar(50) NOT NULL,
  `weight_range` varchar(50) NOT NULL,
  `max_height` int(11) NOT NULL DEFAULT 999,
  `max_weight` int(11) NOT NULL DEFAULT 999,
  `max_age` int(11) NOT NULL DEFAULT 99,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `size_guides`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `size_guides` WRITE;
/*!40000 ALTER TABLE `size_guides` DISABLE KEYS */;
INSERT INTO `size_guides` VALUES
(1,'S','1 – 2 Tahun','80 – 90 cm','10 – 13 kg',90,13,2,1),
(2,'M','2 – 3 Tahun','90 – 100 cm','13 – 16 kg',100,16,3,2),
(3,'L','4 – 5 Tahun','100 – 110 cm','16 – 20 kg',110,20,5,3),
(4,'XL / 2L','6 – 7 Tahun','110 – 120 cm','20 – 25 kg',120,25,7,4),
(5,'3L','8 – 9 Tahun','120 – 130 cm','25 – 30 kg',130,30,9,5),
(6,'4L – 5L','10 – 12 Tahun','130 – 145 cm','30 – 38 kg',999,999,99,6);
/*!40000 ALTER TABLE `size_guides` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping events for database 'littlestu'
--

--
-- Dumping routines for database 'littlestu'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-02 14:58:01
