-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: db_titik_kopi
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cabang`
--

DROP TABLE IF EXISTS `cabang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cabang` (
  `id_cabang` char(5) NOT NULL,
  `nama_cabang` varchar(50) NOT NULL,
  `alamat_lokasi` varchar(100) NOT NULL,
  PRIMARY KEY (`id_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cabang`
--

LOCK TABLES `cabang` WRITE;
/*!40000 ALTER TABLE `cabang` DISABLE KEYS */;
INSERT INTO `cabang` VALUES ('CB001','Berebas Simpang 3','Area Puskesmas Berebas Simpang 3, Bontang'),('CB002','Loktuan','Area Loktuan, Bontang'),('CB003','RS Badak','Area RS Badak, Bontang'),('CB004','Yabis','Area Yabis, Bontang'),('CB005','Gunung Sari','Area Gunung Sari, Bontang'),('CB006','Bahrul Ulum','Area Bahrul Ulum, Bontang');
/*!40000 ALTER TABLE `cabang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_transaksi`
--

DROP TABLE IF EXISTS `detail_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_transaksi` (
  `id_detail` int NOT NULL AUTO_INCREMENT,
  `no_invoice` varchar(10) NOT NULL,
  `id_menu` char(5) NOT NULL,
  `qty` int NOT NULL,
  `subtotal` int NOT NULL,
  PRIMARY KEY (`id_detail`),
  KEY `no_invoice` (`no_invoice`),
  KEY `id_menu` (`id_menu`),
  CONSTRAINT `detail_transaksi_ibfk_1` FOREIGN KEY (`no_invoice`) REFERENCES `transaksi` (`no_invoice`),
  CONSTRAINT `detail_transaksi_ibfk_2` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_transaksi`
--

LOCK TABLES `detail_transaksi` WRITE;
/*!40000 ALTER TABLE `detail_transaksi` DISABLE KEYS */;
INSERT INTO `detail_transaksi` VALUES (1,'25104','MN005',2,36000),(2,'25108','MN003',1,14000),(3,'25108','MN004',1,18000),(4,'25110','MN001',1,10000),(5,'25124','MN001',1,10000),(6,'25124','MN002',1,15000),(7,'25133','MN003',1,14000),(8,'25133','MN004',1,18000),(9,'25134','MN004',3,54000),(10,'25144','MN003',2,28000),(11,'25146','MN006',4,60000),(12,'25147','MN007',2,26000),(13,'25150','MN006',1,15000);
/*!40000 ALTER TABLE `detail_transaksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `id_menu` char(5) NOT NULL,
  `nama_menu` varchar(50) NOT NULL,
  `kategori` varchar(30) NOT NULL,
  `harga_satuan` int NOT NULL,
  PRIMARY KEY (`id_menu`),
  UNIQUE KEY `nama_menu` (`nama_menu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES ('MN001','AMERICANO','Coffee',10000),('MN002','TROPICAL AMERICANO','Coffee',15000),('MN003','BROWN SUGAR','Coffee',14000),('MN004','BUTTERSCOTCH','Coffee',18000),('MN005','TIRAMISU','Coffee',18000),('MN006','SALTED CARAMEL','Coffee',15000),('MN007','MATCHA LATTE','Non-Coffee',13000);
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `server_kasir`
--

DROP TABLE IF EXISTS `server_kasir`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `server_kasir` (
  `id_server` char(5) NOT NULL,
  `nama_server` varchar(50) NOT NULL,
  `id_cabang` char(5) NOT NULL,
  PRIMARY KEY (`id_server`),
  KEY `id_cabang` (`id_cabang`),
  CONSTRAINT `server_kasir_ibfk_1` FOREIGN KEY (`id_cabang`) REFERENCES `cabang` (`id_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server_kasir`
--

LOCK TABLES `server_kasir` WRITE;
/*!40000 ALTER TABLE `server_kasir` DISABLE KEYS */;
INSERT INTO `server_kasir` VALUES ('SV001','valen','CB001'),('SV002','bayu','CB001'),('SV003','randi','CB005');
/*!40000 ALTER TABLE `server_kasir` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaksi`
--

DROP TABLE IF EXISTS `transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaksi` (
  `no_invoice` varchar(10) NOT NULL,
  `tanggal_jam` datetime NOT NULL,
  `id_server` char(5) NOT NULL,
  `id_cabang` char(5) NOT NULL,
  `metode_bayar` enum('Tunai','Qris') NOT NULL,
  `total_bayar` int NOT NULL,
  PRIMARY KEY (`no_invoice`),
  KEY `id_server` (`id_server`),
  KEY `id_cabang` (`id_cabang`),
  CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_server`) REFERENCES `server_kasir` (`id_server`),
  CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`id_cabang`) REFERENCES `cabang` (`id_cabang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaksi`
--

LOCK TABLES `transaksi` WRITE;
/*!40000 ALTER TABLE `transaksi` DISABLE KEYS */;
INSERT INTO `transaksi` VALUES ('25104','2026-12-21 00:25:00','SV001','CB001','Tunai',36000),('25108','2026-12-21 10:08:00','SV002','CB001','Tunai',32000),('25110','2026-12-21 10:38:00','SV002','CB001','Tunai',10000),('25124','2026-12-21 14:31:00','SV002','CB002','Qris',25000),('25133','2026-12-21 17:06:00','SV002','CB002','Qris',32000),('25134','2026-12-21 17:16:00','SV002','CB003','Tunai',54000),('25144','2026-12-21 19:24:00','SV003','CB004','Qris',28000),('25146','2026-12-21 20:20:00','SV003','CB005','Tunai',60000),('25147','2026-12-21 20:23:00','SV003','CB005','Tunai',26000),('25150','2026-12-21 20:31:00','SV003','CB006','Tunai',15000);
/*!40000 ALTER TABLE `transaksi` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-22  6:17:58
