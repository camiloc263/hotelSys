-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: hotel_db
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `habitacion_fotos`
--

DROP TABLE IF EXISTS `habitacion_fotos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habitacion_fotos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `hotel_id` int DEFAULT NULL,
  `habitacion_numero` varchar(10) NOT NULL,
  `url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `habitacion_numero` (`habitacion_numero`),
  KEY `idx_fotos_hotel` (`hotel_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habitacion_fotos`
--

LOCK TABLES `habitacion_fotos` WRITE;
/*!40000 ALTER TABLE `habitacion_fotos` DISABLE KEYS */;
INSERT INTO `habitacion_fotos` VALUES (2,NULL,'948A','/uploads/1770669352983_e8a21fda6e20e8_b.png','2026-02-09 20:35:52'),(3,NULL,'125','/uploads/1770735934513_1d7338efbc609_Gemini_Generated_Image_29shq329shq329sh.png','2026-02-10 15:05:34'),(4,NULL,'125','/uploads/1770735934542_f4982a9339928_descarga__2_.jpg','2026-02-10 15:05:34'),(5,NULL,'125','/uploads/1770735934546_1c76b7eb3ba2b8_descarga__1_.jpg','2026-02-10 15:05:34'),(6,NULL,'125','/uploads/1770735934547_11ebe5f20a19f_descarga.jpg','2026-02-10 15:05:34'),(7,NULL,'126','/uploads/1770752169841_71cf0f8c016d1_WhatsApp_Image_2025-11-28_at_09.15.15__1_.jpeg','2026-02-10 19:36:09'),(8,NULL,'126','/uploads/1770752169843_852bd141624c4_WhatsApp_Image_2025-11-28_at_09.15.15.jpeg','2026-02-10 19:36:09'),(9,NULL,'126','/uploads/1770752169848_34e52980031a38_WhatsApp_Image_2025-11-28_at_09.15.16.jpeg','2026-02-10 19:36:09'),(10,NULL,'555','/uploads/1770776655778_a873ce4ed66ca8_descarga__1_.jpg','2026-02-11 02:24:15'),(11,NULL,'555','/uploads/1770776655781_792830ba2c61f8_descarga.jpg','2026-02-11 02:24:15'),(12,NULL,'101','/uploads/1770867057842_edfae4b0619bd_h11.webp','2026-02-12 03:30:57'),(18,NULL,'104','/uploads/1770867356884_b6fbe729494d18_h4.jpg','2026-02-12 03:35:56'),(19,NULL,'104','/uploads/1770867356884_576914168f4ed_h41.jpeg','2026-02-12 03:35:56'),(23,NULL,'103','/uploads/1770867443770_ce1412c7d1673_h3.jpg','2026-02-12 03:37:23'),(24,NULL,'103','/uploads/1770867443770_d31b2d1324f0d_h31.jpg','2026-02-12 03:37:23'),(25,NULL,'102','/uploads/1770867468995_736f06dcc06f7_h2.jpg','2026-02-12 03:37:49'),(26,NULL,'102','/uploads/1770867469006_f084eea1e12a9_h21.jpg','2026-02-12 03:37:49'),(27,NULL,'102','/uploads/1770867469007_50cf7ba649a42_h23.jpg','2026-02-12 03:37:49'),(28,NULL,'105','/uploads/1770960165446_9b34925e6b8528_h5.jpg','2026-02-13 05:22:45'),(29,NULL,'105','/uploads/1770960165447_10dda01aef641_h52.jpg','2026-02-13 05:22:45'),(30,NULL,'105','/uploads/1770960165447_9f26de299f5338_h53.avif','2026-02-13 05:22:45'),(31,NULL,'105','/uploads/1770960165449_7761c3f135f43_h54.jpg','2026-02-13 05:22:45');
/*!40000 ALTER TABLE `habitacion_fotos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habitacion_reviews`
--

DROP TABLE IF EXISTS `habitacion_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habitacion_reviews` (
  `id` int NOT NULL AUTO_INCREMENT,
  `habitacion_numero` varchar(10) NOT NULL,
  `user_id` int DEFAULT NULL,
  `reserva_id` int DEFAULT NULL,
  `rating` tinyint NOT NULL,
  `comment` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_reviews_reserva` (`reserva_id`),
  KEY `idx_reviews_room` (`habitacion_numero`),
  KEY `idx_reviews_user` (`user_id`),
  KEY `idx_reviews_reserva` (`reserva_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habitacion_reviews`
--

LOCK TABLES `habitacion_reviews` WRITE;
/*!40000 ALTER TABLE `habitacion_reviews` DISABLE KEYS */;
INSERT INTO `habitacion_reviews` VALUES (1,'101',1,49,3,'prueba','2026-02-11 13:52:37'),(2,'125',1,55,5,NULL,'2026-02-11 17:55:44');
/*!40000 ALTER TABLE `habitacion_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habitaciones`
--

DROP TABLE IF EXISTS `habitaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habitaciones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `hotel_id` int DEFAULT NULL,
  `numero` varchar(10) NOT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'disponible',
  `titulo` varchar(120) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio_cop` int DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT NULL,
  `reviews` int DEFAULT NULL,
  `destacado` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_habitaciones_hotel` (`hotel_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habitaciones`
--

LOCK TABLES `habitaciones` WRITE;
/*!40000 ALTER TABLE `habitaciones` DISABLE KEYS */;
INSERT INTO `habitaciones` VALUES (19,1,'101','Simple','limpieza',NULL,'habitaci├│n con todos los servicios',1000000,NULL,NULL,1,'2026-02-12 03:30:57'),(20,1,'102','Doble','limpieza',NULL,'Cama doble para dos personas',2000000,NULL,NULL,0,'2026-02-12 03:33:09'),(21,1,'103','Suite','ocupada',NULL,'Lo mejor del hotel',10000000,NULL,NULL,1,'2026-02-12 03:34:17'),(22,1,'104','Suite','disponible',NULL,'Nuestra segunda mejor habitaci├│n.',5000000,NULL,NULL,1,'2026-02-12 03:35:56'),(23,1,'105','Simple','ocupada',NULL,'esta es una prueba',10000000,NULL,NULL,0,'2026-02-13 05:22:45');
/*!40000 ALTER TABLE `habitaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoteles`
--

DROP TABLE IF EXISTS `hoteles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoteles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `owner_user_id` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `slug` varchar(140) DEFAULT NULL,
  `pais` varchar(80) DEFAULT NULL,
  `ciudad` varchar(80) DEFAULT NULL,
  `direccion` varchar(160) DEFAULT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `wallet` varchar(80) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'activo',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_hoteles_owner_slug` (`owner_user_id`,`slug`),
  KEY `owner_user_id` (`owner_user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoteles`
--

LOCK TABLES `hoteles` WRITE;
/*!40000 ALTER TABLE `hoteles` DISABLE KEYS */;
INSERT INTO `hoteles` VALUES (1,1,'Mi Hotel 1','default-1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'activo','2026-02-09 20:45:39'),(2,2,'Mi Hotel 2','default-2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'activo','2026-02-09 20:45:39'),(3,4,'Mi Hotel 4','default-4',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'activo','2026-02-09 20:45:39'),(4,3,'Mi Hotel 3','default-3',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'activo','2026-02-09 20:45:39');
/*!40000 ALTER TABLE `hoteles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservas`
--

DROP TABLE IF EXISTS `reservas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `hotel_id` int DEFAULT NULL,
  `habitacion_numero` varchar(10) NOT NULL,
  `wallet` varchar(64) DEFAULT NULL,
  `monto_eth` decimal(18,8) DEFAULT NULL,
  `estado_pago` enum('pendiente','pagada') NOT NULL DEFAULT 'pendiente',
  `tx_hash` varchar(80) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `paid_at` timestamp NULL DEFAULT NULL,
  `estado_reserva` enum('activa','cancelada','finalizada') NOT NULL DEFAULT 'activa',
  `check_in` date DEFAULT NULL,
  `check_out` date DEFAULT NULL,
  `noches` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `expected_amount_wei` varchar(80) DEFAULT NULL,
  `expected_amount_usdc` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_reservas_hotel` (`hotel_id`),
  KEY `idx_reservas_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservas`
--

LOCK TABLES `reservas` WRITE;
/*!40000 ALTER TABLE `reservas` DISABLE KEYS */;
INSERT INTO `reservas` VALUES (1,1,'101','0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266',0.01000000,'pagada','0x2391eb1ad8358d48daff816204c68ef7f9e462b423a35591ccf138a3e991aef9','2026-02-07 20:02:49','2026-02-07 20:03:04','cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(2,1,'101','0xTEST',0.01000000,'pendiente',NULL,'2026-02-07 21:15:06',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(3,1,'101','0xTEST',0.01000000,'pagada','0x83ac5bcb0b356bf578b1fe65fc0a05d41a9173881cbaab05398863e16a53d538','2026-02-07 21:15:21','2026-02-07 21:15:22','cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(4,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-07 21:19:38',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(5,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-07 21:19:47',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(6,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-07 21:21:26',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(7,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-07 21:21:44',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(8,1,'104',NULL,NULL,'pendiente',NULL,'2026-02-07 21:21:53',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(9,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-07 21:22:21',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(10,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-07 21:22:26',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(11,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-07 21:23:08',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(12,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-07 21:23:27',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(13,1,'101','0xT',0.01000000,'pendiente',NULL,'2026-02-07 21:24:59',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(14,1,'101',NULL,0.01000000,'pendiente',NULL,'2026-02-07 21:43:43',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(15,1,'101',NULL,0.01000000,'pagada','0x8d17b0da534bd2edb0183f6a6e3076cf2502ea45d96e4a670c9e81a79e28ecd1','2026-02-07 21:45:46','2026-02-07 21:48:57','cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(16,1,'102',NULL,0.01000000,'pendiente',NULL,'2026-02-08 01:18:12',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(17,1,'101',NULL,0.01000000,'pagada','0x8c95cf3cb5ec19f94b030d7106457be172cd3ad761088c66e1aaaafdabd0f39e','2026-02-08 01:20:49','2026-02-08 01:21:01','activa',NULL,NULL,NULL,NULL,NULL,NULL),(18,1,'101',NULL,0.01000000,'pagada','0x23be36272c3b93143d94ff7b00b01766262df2f775441caabb52c080e554ceb0','2026-02-08 01:27:03','2026-02-08 01:27:25','activa',NULL,NULL,NULL,NULL,NULL,NULL),(19,1,'101',NULL,0.01000000,'pendiente',NULL,'2026-02-08 01:27:37',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(20,1,'101',NULL,0.01000000,'pendiente',NULL,'2026-02-08 01:46:18',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(21,1,'101',NULL,0.01000000,'pendiente',NULL,'2026-02-08 01:53:49',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(22,1,'101',NULL,0.01000000,'pendiente',NULL,'2026-02-08 02:00:28',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(23,1,'101',NULL,0.01000000,'pagada','0xf5c5776d17828548980e8501fb6005c2fc905e538a7876eb14882a6e1d103cce','2026-02-08 02:00:58','2026-02-08 02:04:56','activa',NULL,NULL,NULL,NULL,NULL,NULL),(24,1,'102',NULL,0.01000000,'pendiente',NULL,'2026-02-08 02:55:17',NULL,'activa','2026-02-08','2026-02-10',2,NULL,NULL,NULL),(25,1,'102',NULL,0.01000000,'pagada','0x2876008676c8214b9dafaad3e3ae272ef9f5e6a2366afbf61b8c183620f8194c','2026-02-08 03:58:04','2026-02-09 16:01:54','finalizada','2026-02-07','2026-02-10',3,NULL,NULL,NULL),(26,1,'103',NULL,0.01000000,'pendiente',NULL,'2026-02-08 04:15:26',NULL,'cancelada','2026-02-09','2026-02-10',1,NULL,NULL,NULL),(27,1,'104',NULL,0.01000000,'pendiente',NULL,'2026-02-08 04:16:38',NULL,'cancelada','2026-02-12','2026-02-27',15,NULL,NULL,NULL),(28,NULL,'120',NULL,0.01000000,'pendiente',NULL,'2026-02-08 04:26:45',NULL,'activa','2026-02-10','2026-02-12',2,NULL,NULL,NULL),(29,1,'101',NULL,NULL,'pagada','0x6cca5abee1a0843eb660693d0144cc8db752d5003555b7c3c1cbc8b2edf21bbc','2026-02-09 16:48:13','2026-02-09 17:33:02','cancelada','2026-02-10','2026-02-12',2,NULL,NULL,NULL),(30,1,'101',NULL,NULL,'pendiente',NULL,'2026-02-09 16:48:59',NULL,'cancelada','2026-02-10','2026-02-12',2,NULL,NULL,NULL),(31,1,'102',NULL,NULL,'pendiente',NULL,'2026-02-09 17:09:43',NULL,'cancelada','2026-02-18','2026-02-28',10,NULL,NULL,NULL),(32,1,'103',NULL,NULL,'pendiente',NULL,'2026-02-09 17:10:50',NULL,'cancelada','2026-02-24','2026-02-25',1,NULL,NULL,NULL),(33,1,'101',NULL,NULL,'pagada','0x123','2026-02-09 17:12:24','2026-02-09 17:14:41','cancelada','2026-02-10','2026-02-12',2,NULL,NULL,NULL),(34,1,'101',NULL,0.01000000,'pendiente',NULL,'2026-02-09 17:12:25',NULL,'cancelada',NULL,NULL,NULL,NULL,NULL,NULL),(35,NULL,'121',NULL,NULL,'pendiente',NULL,'2026-02-09 17:16:51',NULL,'cancelada','2026-02-10','2026-02-11',1,NULL,NULL,NULL),(36,1,'101',NULL,NULL,'pagada','0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc','2026-02-09 17:42:18','2026-02-09 17:42:36','cancelada','2026-02-10','2026-02-12',2,NULL,NULL,NULL),(37,1,'103',NULL,NULL,'pagada','0xec3f309855f67fa6bf181abe23c99c9fe5774529dcfa90831dc9424e187647fd','2026-02-09 17:46:07','2026-02-09 19:54:41','cancelada','2026-02-25','2026-02-26',1,NULL,NULL,NULL),(38,NULL,'102',NULL,NULL,'pendiente',NULL,'2026-02-10 02:07:30',NULL,'cancelada','2026-02-10','2026-02-13',3,NULL,NULL,NULL),(39,NULL,'101',NULL,NULL,'pagada','0x2b520ec1503491080e6e2035fbe25aac975a93fb7d471ecdc6fe58702e931fcd','2026-02-10 02:11:37','2026-02-10 21:15:58','cancelada','2026-02-10','2026-02-25',15,NULL,NULL,NULL),(40,NULL,'103',NULL,NULL,'pendiente',NULL,'2026-02-10 02:13:23',NULL,'cancelada','2026-02-09','2026-02-12',3,NULL,NULL,NULL),(41,NULL,'104',NULL,NULL,'pendiente',NULL,'2026-02-10 02:17:52',NULL,'cancelada','2026-02-17','2026-02-18',1,NULL,NULL,NULL),(42,NULL,'102',NULL,NULL,'pendiente',NULL,'2026-02-10 13:38:57',NULL,'cancelada','2026-02-18','2026-02-19',1,NULL,NULL,NULL),(43,NULL,'101',NULL,NULL,'pagada','0xdec50dc3384f45ac4a4ad1e1caefd739509adeee8b7de59ce5d9ac9ca0743715','2026-02-10 14:19:43','2026-02-10 21:15:14','cancelada','2026-02-18','2026-02-19',1,NULL,NULL,NULL),(44,NULL,'102',NULL,NULL,'pendiente',NULL,'2026-02-10 17:02:42',NULL,'cancelada','2026-02-18','2026-02-21',3,NULL,NULL,NULL),(45,NULL,'103',NULL,NULL,'pagada','0xf68023540ec6cdd682147715ecfd417eac90651901ab0631c09eeb694480d70d','2026-02-10 17:46:59','2026-02-10 21:22:34','cancelada','2026-02-24','2026-02-25',1,NULL,NULL,NULL),(46,NULL,'126',NULL,NULL,'pagada','0xe1a789cba0fe5abf135544fd8f42571649e6bfe2d9d1f3b0b8e675a2274d7663','2026-02-10 19:37:36','2026-02-10 19:38:59','cancelada','2026-02-10','2026-02-13',3,NULL,NULL,NULL),(47,NULL,'101',NULL,NULL,'pagada','0x631b92ef851b97072838982473fcb0b0d7cc5f389f2ca364346b5cae945be78b','2026-02-10 19:47:12','2026-02-10 19:47:29','cancelada','2026-02-18','2026-02-26',8,NULL,NULL,NULL),(48,NULL,'101',NULL,NULL,'pagada','0xe3d8aeb39a04c11f3f42555022da0bb2645e314c13af393d34bc5e33b3a98c25','2026-02-10 21:16:43','2026-02-10 21:20:25','cancelada','2026-02-24','2026-02-26',2,NULL,NULL,NULL),(49,NULL,'101',NULL,NULL,'pagada','0x5aeadb51df2fc5a5b9bcd301c4669cddb34528324f771d383a9a209d313d5a9b','2026-02-11 00:43:56','2026-02-14 17:14:27','finalizada','2026-02-11','2026-02-14',3,NULL,NULL,NULL),(50,NULL,'126',NULL,NULL,'pendiente',NULL,'2026-02-11 00:45:44',NULL,'activa','2026-02-27','2026-02-28',1,NULL,NULL,NULL),(51,NULL,'101','0x1111111111111111111111111111111111111111',0.01000000,'pendiente',NULL,'2026-02-11 00:47:06',NULL,'cancelada',NULL,NULL,NULL,1,NULL,NULL),(52,NULL,'103',NULL,NULL,'pendiente',NULL,'2026-02-11 00:49:00',NULL,'activa','2026-02-17','2026-02-20',3,NULL,NULL,NULL),(53,NULL,'125','0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',NULL,'pendiente',NULL,'2026-02-11 02:07:02',NULL,'activa','2026-02-24','2026-02-25',1,4,NULL,NULL),(54,NULL,'101','0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',NULL,'pagada','0xe82bacab02af1013ea541592b1cf96aa4b69be17d14c83fe6ea875a4c30ccd11','2026-02-11 02:09:34','2026-02-11 13:46:22','cancelada','2026-02-17','2026-02-21',4,4,NULL,NULL),(55,NULL,'125','0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',NULL,'pendiente',NULL,'2026-02-11 02:09:54',NULL,'cancelada','2026-02-24','2026-02-27',3,4,NULL,NULL),(56,NULL,'125','0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',NULL,'pendiente',NULL,'2026-02-11 17:56:28',NULL,'cancelada','2026-02-18','2026-02-21',3,4,NULL,NULL),(57,NULL,'104',NULL,NULL,'pendiente',NULL,'2026-02-13 05:08:51',NULL,'activa','2026-02-15','2026-02-18',3,7,NULL,NULL),(58,NULL,'103','0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',NULL,'pendiente',NULL,'2026-02-13 05:14:18',NULL,'cancelada','2026-02-24','2026-02-27',3,4,NULL,NULL),(59,NULL,'105','0x1111111111111111111111111111111111111111',NULL,'pendiente',NULL,'2026-02-13 05:23:41',NULL,'activa','2026-02-15','2026-02-17',2,1,NULL,NULL),(60,NULL,'102','0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',NULL,'pendiente',NULL,'2026-02-13 05:25:24',NULL,'activa','2026-02-16','2026-02-19',3,4,NULL,NULL),(61,NULL,'101','0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',NULL,'pagada','0x56ddcbbeba58b14c0321aa667a8b406b32e086b8136551824a337c4d7c4a4675','2026-02-14 17:05:46','2026-02-14 17:13:55','activa','2026-02-15','2026-02-18',3,4,NULL,NULL),(62,NULL,'103','0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',NULL,'pagada','0x9f29eca23a27dd7178728943ffb83c59b41120c36238c3da52d3b6eeaa35fda7','2026-02-14 17:12:28','2026-02-14 17:12:48','activa','2026-02-23','2026-02-25',2,4,NULL,NULL);
/*!40000 ALTER TABLE `reservas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_events`
--

DROP TABLE IF EXISTS `user_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `event_type` varchar(50) NOT NULL,
  `room_numero` varchar(10) DEFAULT NULL,
  `meta_json` json DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_type` (`user_id`,`event_type`),
  KEY `idx_user_room` (`user_id`,`room_numero`)
) ENGINE=InnoDB AUTO_INCREMENT=173 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_events`
--

LOCK TABLES `user_events` WRITE;
/*!40000 ALTER TABLE `user_events` DISABLE KEYS */;
INSERT INTO `user_events` VALUES (1,1,'room_view','104','{}','2026-02-14 16:27:48'),(2,1,'room_view','103','{}','2026-02-14 16:27:49'),(3,1,'room_view','104','{}','2026-02-14 16:27:49'),(4,1,'room_view','103','{}','2026-02-14 16:27:50'),(5,1,'room_view','104','{}','2026-02-14 16:27:50'),(6,1,'room_view','102','{}','2026-02-14 16:27:53'),(7,1,'room_view','105','{}','2026-02-14 16:27:53'),(8,4,'room_view','105','{}','2026-02-14 16:27:54'),(9,4,'room_view','102','{}','2026-02-14 16:27:53'),(10,4,'room_view','104','{}','2026-02-14 16:27:51'),(11,4,'room_view','103','{}','2026-02-14 16:27:50'),(12,4,'room_view','104','{}','2026-02-14 16:27:50'),(13,4,'room_view','103','{}','2026-02-14 16:27:49'),(14,4,'room_view','104','{}','2026-02-14 16:27:48'),(15,4,'room_view','105','{}','2026-02-14 16:31:34'),(16,4,'room_view','105','{}','2026-02-14 16:31:34'),(17,4,'room_view','105','{}','2026-02-14 16:27:54'),(18,4,'room_view','102','{}','2026-02-14 16:27:53'),(19,4,'room_view','104','{}','2026-02-14 16:27:51'),(20,4,'room_view','103','{}','2026-02-14 16:27:50'),(21,4,'room_view','104','{}','2026-02-14 16:27:50'),(22,4,'room_view','103','{}','2026-02-14 16:27:49'),(23,4,'room_view','104','{}','2026-02-14 16:27:48'),(24,4,'room_view','105','{}','2026-02-14 16:31:34'),(25,4,'room_view','105','{}','2026-02-14 16:27:54'),(26,4,'room_view','102','{}','2026-02-14 16:27:53'),(27,4,'room_view','104','{}','2026-02-14 16:27:51'),(28,4,'room_view','103','{}','2026-02-14 16:27:50'),(29,4,'room_view','104','{}','2026-02-14 16:27:50'),(30,4,'room_view','103','{}','2026-02-14 16:27:49'),(31,4,'room_view','104','{}','2026-02-14 16:27:48'),(32,4,'room_view','105','{}','2026-02-14 16:31:34'),(33,4,'room_view','105','{}','2026-02-14 16:27:54'),(34,4,'room_view','102','{}','2026-02-14 16:27:53'),(35,4,'room_view','104','{}','2026-02-14 16:27:51'),(36,4,'room_view','103','{}','2026-02-14 16:27:50'),(37,4,'room_view','104','{}','2026-02-14 16:27:50'),(38,4,'room_view','103','{}','2026-02-14 16:27:49'),(39,4,'room_view','104','{}','2026-02-14 16:27:48'),(40,4,'room_view','103','{}','2026-02-14 16:42:52'),(41,4,'room_view','103','{}','2026-02-14 16:43:29'),(42,4,'room_view','105','{}','2026-02-14 16:43:31'),(43,4,'room_view','105','{}','2026-02-14 16:43:31'),(44,4,'room_view','105','{}','2026-02-14 16:43:32'),(45,4,'room_view','105','{}','2026-02-14 16:43:33'),(46,4,'room_view','105','{}','2026-02-14 16:43:33'),(47,4,'room_view','103','{}','2026-02-14 16:44:58'),(48,4,'room_view','103','{}','2026-02-14 16:44:59'),(49,4,'room_view','103','{}','2026-02-14 16:45:00'),(50,4,'room_view','103','{}','2026-02-14 16:44:59'),(51,4,'room_view','105','{}','2026-02-14 16:43:33'),(52,4,'room_view','105','{}','2026-02-14 16:43:33'),(53,4,'room_view','105','{}','2026-02-14 16:43:33'),(54,4,'room_view','105','{}','2026-02-14 16:43:32'),(55,4,'room_view','105','{}','2026-02-14 16:43:31'),(56,4,'room_view','103','{}','2026-02-14 16:43:29'),(57,4,'room_view','103','{}','2026-02-14 16:42:53'),(58,4,'room_view','105','{}','2026-02-14 16:31:34'),(59,4,'room_view','105','{}','2026-02-14 16:27:54'),(60,4,'room_view','102','{}','2026-02-14 16:27:53'),(61,4,'room_view','104','{}','2026-02-14 16:27:51'),(62,4,'room_view','103','{}','2026-02-14 16:27:50'),(63,4,'room_view','104','{}','2026-02-14 16:27:50'),(64,4,'room_view','103','{}','2026-02-14 16:27:49'),(65,4,'room_view','104','{}','2026-02-14 16:27:48'),(66,4,'room_view','103','{}','2026-02-14 16:45:00'),(67,4,'room_view','103','{}','2026-02-14 16:44:59'),(68,4,'room_view','105','{}','2026-02-14 16:43:33'),(69,4,'room_view','105','{}','2026-02-14 16:43:33'),(70,4,'room_view','105','{}','2026-02-14 16:43:33'),(71,4,'room_view','105','{}','2026-02-14 16:43:32'),(72,4,'room_view','105','{}','2026-02-14 16:43:31'),(73,4,'room_view','103','{}','2026-02-14 16:43:29'),(74,4,'room_view','103','{}','2026-02-14 16:42:53'),(75,4,'room_view','105','{}','2026-02-14 16:31:34'),(76,4,'room_view','105','{}','2026-02-14 16:27:54'),(77,4,'room_view','102','{}','2026-02-14 16:27:53'),(78,4,'room_view','104','{}','2026-02-14 16:27:51'),(79,4,'room_view','103','{}','2026-02-14 16:27:50'),(80,4,'room_view','104','{}','2026-02-14 16:27:50'),(81,4,'room_view','103','{}','2026-02-14 16:27:49'),(82,4,'room_view','104','{}','2026-02-14 16:27:48'),(83,4,'room_view','101','{}','2026-02-14 16:53:20'),(84,4,'room_view','103','{}','2026-02-14 16:55:02'),(85,4,'room_view','103','{}','2026-02-14 16:55:02'),(86,4,'room_view','101','{}','2026-02-14 16:53:21'),(87,4,'room_view','103','{}','2026-02-14 16:45:00'),(88,4,'room_view','103','{}','2026-02-14 16:44:59'),(89,4,'room_view','105','{}','2026-02-14 16:43:33'),(90,4,'room_view','105','{}','2026-02-14 16:43:33'),(91,4,'room_view','105','{}','2026-02-14 16:43:33'),(92,4,'room_view','105','{}','2026-02-14 16:43:32'),(93,4,'room_view','105','{}','2026-02-14 16:43:31'),(94,4,'room_view','103','{}','2026-02-14 16:43:29'),(95,4,'room_view','103','{}','2026-02-14 16:42:53'),(96,4,'room_view','105','{}','2026-02-14 16:31:34'),(97,4,'room_view','105','{}','2026-02-14 16:27:54'),(98,4,'room_view','102','{}','2026-02-14 16:27:53'),(99,4,'room_view','104','{}','2026-02-14 16:27:51'),(100,4,'room_view','103','{}','2026-02-14 16:27:50'),(101,4,'room_view','104','{}','2026-02-14 16:27:50'),(102,4,'room_view','103','{}','2026-02-14 16:27:49'),(103,4,'room_view','104','{}','2026-02-14 16:27:48'),(104,4,'room_view','101','{}','2026-02-14 17:01:41'),(105,4,'room_view','101','{}','2026-02-14 17:01:41'),(106,4,'room_view','103','{}','2026-02-14 16:55:02'),(107,4,'room_view','101','{}','2026-02-14 16:53:21'),(108,4,'room_view','103','{}','2026-02-14 16:45:00'),(109,4,'room_view','103','{}','2026-02-14 16:44:59'),(110,4,'room_view','105','{}','2026-02-14 16:43:33'),(111,4,'room_view','105','{}','2026-02-14 16:43:33'),(112,4,'room_view','105','{}','2026-02-14 16:43:33'),(113,4,'room_view','105','{}','2026-02-14 16:43:32'),(114,4,'room_view','105','{}','2026-02-14 16:43:31'),(115,4,'room_view','103','{}','2026-02-14 16:43:29'),(116,4,'room_view','103','{}','2026-02-14 16:42:53'),(117,4,'room_view','105','{}','2026-02-14 16:31:34'),(118,4,'room_view','105','{}','2026-02-14 16:27:54'),(119,4,'room_view','102','{}','2026-02-14 16:27:53'),(120,4,'room_view','104','{}','2026-02-14 16:27:51'),(121,4,'room_view','103','{}','2026-02-14 16:27:50'),(122,4,'room_view','104','{}','2026-02-14 16:27:50'),(123,4,'room_view','103','{}','2026-02-14 16:27:49'),(124,4,'room_view','104','{}','2026-02-14 16:27:48'),(125,4,'room_view','103','{}','2026-02-14 17:05:17'),(126,4,'room_view','103','{}','2026-02-14 17:05:23'),(127,4,'room_view','103','{}','2026-02-14 17:05:24'),(128,4,'room_view','103','{}','2026-02-14 17:05:17'),(129,4,'room_view','101','{}','2026-02-14 17:01:41'),(130,4,'room_view','103','{}','2026-02-14 16:55:02'),(131,4,'room_view','101','{}','2026-02-14 16:53:21'),(132,4,'room_view','103','{}','2026-02-14 16:45:00'),(133,4,'room_view','103','{}','2026-02-14 16:44:59'),(134,4,'room_view','105','{}','2026-02-14 16:43:33'),(135,4,'room_view','105','{}','2026-02-14 16:43:33'),(136,4,'room_view','105','{}','2026-02-14 16:43:33'),(137,4,'room_view','105','{}','2026-02-14 16:43:32'),(138,4,'room_view','105','{}','2026-02-14 16:43:31'),(139,4,'room_view','103','{}','2026-02-14 16:43:29'),(140,4,'room_view','103','{}','2026-02-14 16:42:53'),(141,4,'room_view','105','{}','2026-02-14 16:31:34'),(142,4,'room_view','105','{}','2026-02-14 16:27:54'),(143,4,'room_view','102','{}','2026-02-14 16:27:53'),(144,4,'room_view','104','{}','2026-02-14 16:27:51'),(145,4,'room_view','103','{}','2026-02-14 16:27:50'),(146,4,'room_view','104','{}','2026-02-14 16:27:50'),(147,4,'room_view','103','{}','2026-02-14 16:27:49'),(148,4,'room_view','104','{}','2026-02-14 16:27:48'),(149,4,'room_view','103','{}','2026-02-14 17:05:24'),(150,4,'room_view','103','{}','2026-02-14 17:05:17'),(151,4,'room_view','101','{}','2026-02-14 17:01:41'),(152,4,'room_view','103','{}','2026-02-14 16:55:02'),(153,4,'room_view','101','{}','2026-02-14 16:53:21'),(154,4,'room_view','103','{}','2026-02-14 16:45:00'),(155,4,'room_view','103','{}','2026-02-14 16:44:59'),(156,4,'room_view','105','{}','2026-02-14 16:43:33'),(157,4,'room_view','105','{}','2026-02-14 16:43:33'),(158,4,'room_view','105','{}','2026-02-14 16:43:33'),(159,4,'room_view','105','{}','2026-02-14 16:43:32'),(160,4,'room_view','105','{}','2026-02-14 16:43:31'),(161,4,'room_view','103','{}','2026-02-14 16:43:29'),(162,4,'room_view','103','{}','2026-02-14 16:42:53'),(163,4,'room_view','105','{}','2026-02-14 16:31:34'),(164,4,'room_view','105','{}','2026-02-14 16:27:54'),(165,4,'room_view','102','{}','2026-02-14 16:27:53'),(166,4,'room_view','104','{}','2026-02-14 16:27:51'),(167,4,'room_view','103','{}','2026-02-14 16:27:50'),(168,4,'room_view','104','{}','2026-02-14 16:27:50'),(169,4,'room_view','103','{}','2026-02-14 16:27:49'),(170,4,'room_view','104','{}','2026-02-14 16:27:48'),(171,4,'room_view','105','{}','2026-02-14 18:24:22'),(172,4,'room_view','105','{}','2026-02-14 18:24:25');
/*!40000 ALTER TABLE `user_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_preferences`
--

DROP TABLE IF EXISTS `user_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_preferences` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `trip_type` varchar(32) DEFAULT NULL,
  `budget` varchar(32) DEFAULT NULL,
  `preferred_room_type` varchar(32) DEFAULT NULL,
  `amenities_json` json DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_preferences`
--

LOCK TABLES `user_preferences` WRITE;
/*!40000 ALTER TABLE `user_preferences` DISABLE KEYS */;
INSERT INTO `user_preferences` VALUES (1,1,NULL,NULL,NULL,'[]','2026-02-14 16:27:36'),(2,4,'solo','low','simple','[\"wifi\"]','2026-02-14 18:24:16');
/*!40000 ALTER TABLE `user_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_wallets`
--

DROP TABLE IF EXISTS `user_wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_wallets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `wallet` varchar(60) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wallet` (`wallet`),
  KEY `idx_user_wallets_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_wallets`
--

LOCK TABLES `user_wallets` WRITE;
/*!40000 ALTER TABLE `user_wallets` DISABLE KEYS */;
INSERT INTO `user_wallets` VALUES (1,1,'0x1111111111111111111111111111111111111111',1,'2026-02-10 23:37:51'),(2,4,'0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266',1,'2026-02-11 00:43:14');
/*!40000 ALTER TABLE `user_wallets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `rol` varchar(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `nombre` varchar(120) DEFAULT NULL,
  `apellido` varchar(120) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'admin','1234','administrador',NULL,NULL,NULL,'2026-02-10 23:33:24'),(2,'camilo','1234','gerente',NULL,NULL,NULL,'2026-02-10 23:33:24'),(3,'maria','1234','aseo',NULL,NULL,NULL,'2026-02-10 23:33:24'),(4,'invitado','1234','huesped',NULL,NULL,NULL,'2026-02-10 23:33:24'),(5,'test_1770754367253','1234','huesped',NULL,NULL,NULL,'2026-02-10 23:33:24'),(6,'carlos_1770755362022','1234','huesped',NULL,NULL,NULL,'2026-02-10 23:33:24'),(7,'Ejp','1234','huesped','ejemplop@gmail.com','Ejemplo','Prueba','2026-02-13 05:04:38');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'hotel_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-14 23:26:07
