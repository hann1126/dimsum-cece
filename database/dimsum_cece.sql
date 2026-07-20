-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: dimsum_cece
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `detail_pesanan`
--

DROP TABLE IF EXISTS `detail_pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_pesanan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pesanan_id` int(11) NOT NULL,
  `produk_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pesanan_id` (`pesanan_id`),
  KEY `produk_id` (`produk_id`),
  CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`),
  CONSTRAINT `fk_detail_produk_baru` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pesanan`
--

LOCK TABLES `detail_pesanan` WRITE;
/*!40000 ALTER TABLE `detail_pesanan` DISABLE KEYS */;
INSERT INTO `detail_pesanan` VALUES (3,3,5,1,1234567.00),(4,4,5,1,1234567.00),(5,5,10,1,145000.00),(6,6,10,2,145000.00),(7,6,11,1,140000.00),(8,7,12,1,100000.00),(9,8,12,1,100000.00),(10,9,5,1,85000.00),(11,10,12,1,100000.00),(12,11,12,2,100000.00),(13,12,11,3,140000.00),(14,13,12,3,100000.00);
/*!40000 ALTER TABLE `detail_pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategori`
--

DROP TABLE IF EXISTS `kategori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kategori` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nama_kategori` (`nama_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategori`
--

LOCK TABLES `kategori` WRITE;
/*!40000 ALTER TABLE `kategori` DISABLE KEYS */;
INSERT INTO `kategori` VALUES (1,'Dimsum Original','2026-06-25 08:37:07'),(2,'Dimsum Premium','2026-06-25 08:37:07'),(3,'Frozen Dimsum','2026-06-25 08:37:07'),(4,'Paket Dimsum','2026-06-25 08:37:07'),(5,'Produk Promo','2026-06-25 08:37:07');
/*!40000 ALTER TABLE `kategori` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembayaran`
--

DROP TABLE IF EXISTS `pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pembayaran` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pesanan_id` int(11) NOT NULL,
  `bukti_pembayaran` varchar(255) NOT NULL,
  `status_pembayaran` enum('Belum Bayar','DP','Lunas') NOT NULL DEFAULT 'Belum Bayar',
  `diskon` decimal(10,2) DEFAULT 0.00,
  `tanggal_bayar` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pesanan_id` (`pesanan_id`),
  CONSTRAINT `fk_pembayaran_pesanan_baru` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembayaran`
--

LOCK TABLES `pembayaran` WRITE;
/*!40000 ALTER TABLE `pembayaran` DISABLE KEYS */;
INSERT INTO `pembayaran` VALUES (2,4,'bukti_4_1782386660.jpg','DP',0.00,'2026-06-25 11:24:20'),(3,3,'bukti_3_1782386666.jpg','DP',0.00,'2026-06-25 11:24:26'),(4,5,'bukti_5_1782757331.png','DP',0.00,'2026-06-29 18:22:11'),(5,6,'bukti_6_1782859114.png','DP',0.00,'2026-06-30 22:38:34'),(6,7,'bukti_7_1782859466.jpg','DP',0.00,'2026-06-30 22:44:26'),(7,8,'bukti_8_1782859602.jpg','DP',0.00,'2026-06-30 22:46:42'),(8,9,'bukti_9_1783352826.jpg','DP',0.00,'2026-07-06 15:47:06'),(9,10,'bukti_10_1783393233.png','DP',0.00,'2026-07-07 03:00:33'),(10,11,'bukti_11_1783394971.jpg','DP',0.00,'2026-07-07 03:29:31'),(11,12,'bukti_12_1783945727.jpeg','DP',0.00,'2026-07-13 12:28:47'),(12,13,'bukti_13_1783947752.jpeg','DP',0.00,'2026-07-13 13:02:32');
/*!40000 ALTER TABLE `pembayaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesanan`
--

DROP TABLE IF EXISTS `pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pesanan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `tanggal_pengambilan` date NOT NULL,
  `jam_pengambilan` time NOT NULL,
  `catatan` text DEFAULT NULL,
  `fasilitas_tambahan` varchar(255) DEFAULT NULL,
  `status_pesanan` enum('Menunggu Pembayaran','Diproses','Siap Diambil','Selesai','Dibatalkan') NOT NULL DEFAULT 'Menunggu Pembayaran',
  `total_harga` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `fk_pesanan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesanan`
--

LOCK TABLES `pesanan` WRITE;
/*!40000 ALTER TABLE `pesanan` DISABLE KEYS */;
INSERT INTO `pesanan` VALUES (3,3,'2026-06-26','17:00:00','','','Selesai',1234567.00,'2026-06-25 11:23:19'),(4,3,'2026-06-26','17:00:00','','','Selesai',1234567.00,'2026-06-25 11:23:59'),(5,2,'2026-07-02','00:27:00','Extra Saos','','Diproses',145000.00,'2026-06-29 18:22:01'),(6,2,'2026-07-10','03:38:00','','Pakai pita','Diproses',430000.00,'2026-06-30 22:38:24'),(7,2,'2026-07-05','10:43:00','','Pakai pita','Diproses',100000.00,'2026-06-30 22:44:16'),(8,2,'2026-07-03','07:46:00','','Pakai pita','Siap Diambil',100000.00,'2026-06-30 22:46:32'),(9,2,'2026-07-08','10:46:00','','','Selesai',85000.00,'2026-07-06 15:46:46'),(10,2,'2026-07-07','08:01:00','ekstra sendok','kotak dingin','Selesai',100000.00,'2026-07-07 03:00:18'),(11,4,'2026-07-08','21:29:00','ekstra sumpit','kotak hangat','Selesai',200000.00,'2026-07-07 03:29:02'),(12,5,'2026-07-14','18:28:00','','','Diproses',420000.00,'2026-07-13 12:27:37'),(13,9,'2026-07-14','19:02:00','ekstra sumpit','pakai pita','Selesai',300000.00,'2026-07-13 13:01:57');
/*!40000 ALTER TABLE `pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produk`
--

DROP TABLE IF EXISTS `produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produk` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kategori_id` int(11) DEFAULT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `harga` decimal(10,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `ukuran` varchar(30) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_best_seller` tinyint(1) DEFAULT 0,
  `tersedia` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `kategori_id` (`kategori_id`),
  CONSTRAINT `fk_produk_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produk`
--

LOCK TABLES `produk` WRITE;
/*!40000 ALTER TABLE `produk` DISABLE KEYS */;
INSERT INTO `produk` VALUES (5,4,'Dimsum Mentai ','',85000.00,60,'Isi 25 Pcs','1782389704_6a3d1bc81102d.jpeg','2026-06-25 12:15:04',0,1),(7,4,'Dimsum Birthday','',165000.00,60,'Isi 40 Full Mentai','1782389862_6a3d1c66f23c3.jpeg','2026-06-25 12:17:42',0,1),(8,4,'Dimsum Mentai','',48000.00,70,'Isi 14 Pcs','1782389922_6a3d1ca2af9ea.jpeg','2026-06-25 12:18:42',0,1),(9,3,'Dimsum Frozen','',95000.00,1000,'Isi 40 pcs, Ukuran Sedang','1782390031_6a3d1d0f3a0cd.jpg','2026-06-25 12:20:31',0,1),(10,3,'Dimsum Frozen','',145000.00,1500,'Isi 40 Pcs, Ukuran Besar','1782390072_6a3d1d38ec49d.jpg','2026-06-25 12:21:12',0,0),(11,4,'Dimsum Birthday','',140000.00,20,'Isi 40 Mix Mentai &amp; Origin','1782390288_6a3d1e102a455.jpeg','2026-06-25 12:24:48',0,1),(12,4,'Dimsum Birthday','',100000.00,50,'Isi 25 Pcs','1782390396_6a3d1e7c98919.jpeg','2026-06-25 12:26:36',0,1),(13,3,'Dimsum Frozen','',65000.00,10,'ukuran Kecil, Isi 40 Pcs','1782859674_6a44479abad7c.jpg','2026-06-30 22:47:54',0,1);
/*!40000 ALTER TABLE `produk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','pelanggan') NOT NULL DEFAULT 'pelanggan',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin Cece','admin','admin@dimsumcece.com','$2y$10$7R9rW7uLgYenM6p3uImsC.y2HIn1X8U9aBq/eRbyq6vP7Y/qKSm0O','admin','2026-06-25 08:37:07'),(2,'user','user','user@gmail.com','$2y$10$W1hUNnh4TrGd1Xu7oydNWuUiTLtyo2dbhR/53CQ88f5tvlPA2.gQy','pelanggan','2026-06-25 08:46:47'),(3,'admin','admin1','admin1@dimsumcece.com','$2y$10$OdpUJYUbdhjcgTr7zjM5pOknnSqfOQyi0624soH/2LGCPdxeas3Qi','admin','2026-06-25 09:08:25'),(4,'user3','user3','user3@gmail.com','$2y$10$DD25s1HXDuJaZjQxdHM97uytqlvhtPDHTI.7jQPvO4z7wHDhlv7YS','pelanggan','2026-07-07 03:25:10'),(5,'Raihan','rai','raihan@gmail.com','$2y$10$YyVRlzcqEfNVBDwnNBGsJeuOnBjsUuMhofrp2HsnMlDRSJT9KCRAS','pelanggan','2026-07-13 12:25:36'),(6,'Raihan','han','han@gmail.com','$2y$10$Tpx9JpvI9CxJ4sY9AjO39OF3Xx5mDn4Vct2.hdiIR12S3qekO.2ze','pelanggan','2026-07-13 12:39:37'),(9,'Raihan','raii','raii@gmail.com','$2y$10$jY7vVwNtbaLT1BmV/mg6jONl.tMOvAiuAgfl9s.V/6QIG3Jt7buUu','pelanggan','2026-07-13 12:59:22');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-20  1:26:23
