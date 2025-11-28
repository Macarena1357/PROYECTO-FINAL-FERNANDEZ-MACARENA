CREATE DATABASE  IF NOT EXISTS `hotel` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `hotel`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: hotel
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `amenidad`
--

DROP TABLE IF EXISTS `amenidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `amenidad` (
  `id_amenidad` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(50) NOT NULL,
  PRIMARY KEY (`id_amenidad`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `amenidad`
--

LOCK TABLES `amenidad` WRITE;
/*!40000 ALTER TABLE `amenidad` DISABLE KEYS */;
INSERT INTO `amenidad` VALUES (1,'Simple','sin_amenidad'),(2,'Spa','jacuzzi_en_habitacion'),(3,'Piscina','piscina_privada'),(4,'Gym','acceso_gimnasio_vip');
/*!40000 ALTER TABLE `amenidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleado`
--

DROP TABLE IF EXISTS `empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleado` (
  `id_empleado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `telefono` varchar(50) NOT NULL,
  `modalidad` varchar(50) NOT NULL,
  PRIMARY KEY (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado`
--

LOCK TABLES `empleado` WRITE;
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` VALUES (1,'Gayelord','Bullman','266-309-5857','cama_adentro'),(2,'Curcio','Bussey','616-955-0855','cama_adentro'),(3,'Stephana','Harmston','356-555-0694','franquero'),(4,'Bob','Climo','660-304-0087','cama_adentro'),(5,'Elonore','Jury','884-920-8871','cama_adentro'),(6,'Alexa','Mildmott','348-865-2361','cama_adentro'),(7,'Fonsie','Bebbell','804-581-5289','franquero'),(8,'Leesa','Tolotti','337-210-4604','cama_adentro'),(9,'Una','Jenman','898-653-3044','cama_adentro'),(10,'Lucille','Lambourne','231-438-6714','cama_adentro');
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habitacion`
--

DROP TABLE IF EXISTS `habitacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habitacion` (
  `id_habitacion` int NOT NULL AUTO_INCREMENT,
  `id_amenidad` int NOT NULL,
  `numero` int NOT NULL,
  `piso` int NOT NULL,
  `capacidad` int NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `precio_por_noche` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_habitacion`),
  KEY `id_amenidad` (`id_amenidad`),
  CONSTRAINT `habitacion_ibfk_1` FOREIGN KEY (`id_amenidad`) REFERENCES `amenidad` (`id_amenidad`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habitacion`
--

LOCK TABLES `habitacion` WRITE;
/*!40000 ALTER TABLE `habitacion` DISABLE KEYS */;
INSERT INTO `habitacion` VALUES (1,1,101,1,2,'Doble_simple',100000.00),(2,1,102,1,1,'Individual_simple',70000.00),(3,1,103,1,3,'Triple_simple',150000.00),(4,1,104,1,4,'Cuadruple_simple',200000.00),(5,1,105,1,5,'Quintuple_simple',300000.00),(6,2,201,2,2,'Doble_premium',200000.00),(7,2,202,2,1,'Individual_premium',140000.00),(8,2,203,2,3,'Triple_premium',300000.00),(9,2,204,2,4,'Cuadruple_premium',400000.00),(10,2,205,2,5,'Quintuple_premium',600000.00),(11,3,301,3,2,'Doble_suite',250000.00),(12,3,302,3,1,'Individual_suite',190000.00),(13,3,303,3,3,'Triple_suite',350000.00),(14,3,304,3,4,'Cuadruple_suite',450000.00),(15,3,305,3,5,'Quintuple_suite',650000.00),(16,4,401,4,2,'Doble_vip',300000.00),(17,4,402,4,1,'Individual_vip',240000.00),(18,4,403,4,3,'Triple_vip',400000.00),(19,4,404,4,4,'Cuadruple_vip',500000.00),(20,4,405,4,5,'Quintuple_vip',700000.00);
/*!40000 ALTER TABLE `habitacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hotel`
--

DROP TABLE IF EXISTS `hotel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel` (
  `id_hotel` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `direccion` varchar(50) NOT NULL,
  `telefono` varchar(50) NOT NULL,
  `mail` varchar(50) NOT NULL,
  PRIMARY KEY (`id_hotel`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hotel`
--

LOCK TABLES `hotel` WRITE;
/*!40000 ALTER TABLE `hotel` DISABLE KEYS */;
INSERT INTO `hotel` VALUES (1,'frida hotel','corrientes_1111','111-9363-0327','fridahotel@hotel.com');
/*!40000 ALTER TABLE `hotel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huesped`
--

DROP TABLE IF EXISTS `huesped`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `huesped` (
  `id_huesped` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `nacionalidad` varchar(50) DEFAULT NULL,
  `pasaporte` varchar(50) NOT NULL,
  PRIMARY KEY (`id_huesped`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huesped`
--

LOCK TABLES `huesped` WRITE;
/*!40000 ALTER TABLE `huesped` DISABLE KEYS */;
INSERT INTO `huesped` VALUES (1,'Kippy','Ellar','362-612-3257','kellar0@lulu.com','Czech Republic','CCRTIT2TBTL'),(2,'Cherilyn','Carson','412-704-6345','ccarson1@mit.edu','China','GENODEF1GLU'),(3,'Tristan','Rowly','548-767-7655','trowly2@chronoengine.com','Bulgaria','GENODEF1M07'),(4,'Winny','Ivain','155-980-9506','wivain3@so-net.ne.jp','Vietnam','MELIDEH1XXX'),(5,'Teddie','Lochet','311-179-1079','tlochet4@cbc.ca','Mayotte','RZTIAT22268'),(6,'Corine','Cran','222-218-4005','ccran5@techcrunch.com','China','SVRNUS33'),(7,'Dennis','Flecknell','470-693-9673','dflecknell6@chron.com','Uruguay','ICRAITRRFZ0'),(8,'Aundrea','Goscar','581-166-8665','agoscar7@nyu.edu','Thailand','GENODEF1LRU'),(9,'Yolande','Spadari','783-789-6217','yspadari8@ft.com','China','SPWTAT21XXX'),(10,'Malachi','Bousler','710-658-5331','mbousler9@msn.com','Sweden','CEPANL2AXXX'),(11,'Arthur','Sweett','564-682-4512','asweetta@rediff.com','Venezuela','BAPPIT21193'),(12,'Russell','Beneteau','827-790-1037','rbeneteaub@wsj.com','Denmark','CITIUS33'),(13,'Juan','Perez','899-112-9843','juanperez@gmail.com','Denmark','FGTIKS04'),(14,'Gina','Hames','116-925-8620','ghames0@accuweather.com','Ghana','BAPPIT21243'),(15,'Muire','Hempshall','769-930-1479','mhempshall2@amazon.com','Argentina','ICRAITRRKT0'),(16,'Darrelle','Gaythor','263-697-5834','dgaythor3@senate.gov','Argentina','SBININBB684'),(17,'Denna','Weeden','373-160-8160','dweeden4@youku.com','Switzerland','PARXEE22XXX'),(18,'Anallise','Sreenan','672-859-9759','asreenan1@ocn.ne.jp','Colombia','FTSBDEFAXXX'),(19,'Ana','Lopez','333-096-6821','alopez@gmail.com','Argentina','OSLCMGUT198'),(20,'Sonia','Fernandez','675-435-0989','sfernandez@hotmail.com','Colombia','LSMCUTHG908'),(21,'Paola','Perez','908-536-7495','paolaperez@gmail.com','Cuba','KDMCBHTE908'),(22,'Celeste','Paez','435-123-0987','celestep@gmail.com','Venezuela','ELSMCNHY376'),(23,'Aldo','Vazquez','786-453-7384','aldov@gmail.com','Uruguay','EMWJOLAS098'),(24,'Silvina','Quinteros','354-097-3647','squinteros@gmail.com','Bolivia','ASMNTUJG543'),(25,'Facundo','Llinas','987-345-1867','fllinas@hotmail.com','Peru','AMCKLOTR657');
/*!40000 ALTER TABLE `huesped` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago`
--

DROP TABLE IF EXISTS `pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago` (
  `id_pago` int NOT NULL AUTO_INCREMENT,
  `id_reserva` int NOT NULL,
  `metodo_de_pago` varchar(50) NOT NULL,
  `fecha_de_pago` date NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `transaccion` int NOT NULL,
  PRIMARY KEY (`id_pago`),
  KEY `id_reserva` (`id_reserva`),
  CONSTRAINT `pago_ibfk_1` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago`
--

LOCK TABLES `pago` WRITE;
/*!40000 ALTER TABLE `pago` DISABLE KEYS */;
INSERT INTO `pago` VALUES (1,10,'efectivo','2025-09-30',2800000.00,1000023),(2,7,'tarjeta_de_credito','2025-09-21',8400000.00,1000037),(3,5,'tarjeta_de_debito','2025-09-20',1100000.00,1000029),(4,4,'tarjeta_de_credito','2025-09-30',6300000.00,1000032),(5,16,'efectivo','2025-10-05',8400000.00,1000030),(6,12,'tarjeta_de_debito','2025-09-30',2940000.00,1000044),(7,2,'efectivo','2025-12-05',700000.00,1000035),(8,8,'tarjeta_de_credito','2025-09-01',7150000.00,1000043),(9,15,'tarjeta_de_credito','2025-09-21',3300000.00,1000040),(10,17,'tarjeta_de_debito','2025-10-02',1650000.00,1000042),(11,3,'tarjeta_de_credito','2025-10-01',3400000.00,1000028),(12,13,'tarjeta_de_credito','2025-09-05',2200000.00,1000035),(13,14,'efectivo','2026-01-23',8800000.00,1000047),(14,18,'tarjeta_de_credito','2025-10-05',4200000.00,1000050),(15,11,'tarjeta_de_credito','2025-10-06',3040000.00,1000051),(16,6,'tarjeta_de_credito','2025-09-30',2160000.00,1000041),(17,1,'tarjeta_de_debito','2025-09-03',4500000.00,1000049),(18,9,'tarjeta_de_credito','2025-09-11',6650000.00,1000048),(19,25,'efectivo','2025-11-01',1680000.00,1000055),(20,19,'tarjeta_de_credito','2025-11-01',4500000.00,1000060),(21,20,'tarjeta_de_debito','2025-11-02',10800000.00,1000061),(22,22,'tarjeta_de_credito','2025-10-10',6000000.00,1000062),(23,21,'tarjeta_de_credito','2025-09-09',3900000.00,1000064),(24,24,'tarjeta_de_credito','2025-10-30',19500000.00,1000065),(25,23,'tarjeta_de_credito','2025-11-01',2100000.00,1000066);
/*!40000 ALTER TABLE `pago` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `validar_monto_pago` BEFORE INSERT ON `pago` FOR EACH ROW BEGIN
    IF NEW.monto <= 0 THEN
    SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'El monto del pago debe ser mayor a cero';
END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `actualizar_estado_pago` AFTER INSERT ON `pago` FOR EACH ROW BEGIN
    UPDATE reserva
    SET estado = 'confirmada'
    WHERE id_reserva = NEW.id_reserva
      AND estado = 'pendiente';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `regimen`
--

DROP TABLE IF EXISTS `regimen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `regimen` (
  `id_regimen` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_regimen`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regimen`
--

LOCK TABLES `regimen` WRITE;
/*!40000 ALTER TABLE `regimen` DISABLE KEYS */;
INSERT INTO `regimen` VALUES (1,'all_inclusive'),(2,'media_pension'),(3,'desayuno'),(4,'solo_hospedaje');
/*!40000 ALTER TABLE `regimen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva`
--

DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `id_reserva` int NOT NULL AUTO_INCREMENT,
  `id_huesped` int NOT NULL,
  `id_habitacion` int NOT NULL,
  `id_regimen` int NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `fecha_egreso` date NOT NULL,
  `numero_de_huespedes` int NOT NULL,
  `estado` varchar(50) NOT NULL,
  `plataforma` varchar(50) NOT NULL,
  PRIMARY KEY (`id_reserva`),
  KEY `id_huesped` (`id_huesped`),
  KEY `id_habitacion` (`id_habitacion`),
  KEY `id_regimen` (`id_regimen`),
  CONSTRAINT `reserva_ibfk_1` FOREIGN KEY (`id_huesped`) REFERENCES `huesped` (`id_huesped`),
  CONSTRAINT `reserva_ibfk_2` FOREIGN KEY (`id_habitacion`) REFERENCES `habitacion` (`id_habitacion`),
  CONSTRAINT `reserva_ibfk_3` FOREIGN KEY (`id_regimen`) REFERENCES `regimen` (`id_regimen`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES (1,11,4,1,'2025-09-30','2025-10-13',4,'check_in','booking'),(2,2,20,4,'2025-10-31','2025-11-11',5,'confirmada','pagina web'),(3,10,1,4,'2025-11-30','2025-12-10',2,'confirmada','pagina web'),(4,18,5,3,'2026-01-31','2026-02-20',5,'pendiente','hoteles.com'),(5,5,18,1,'2026-01-05','2026-01-25',3,'pendiente','booking'),(6,15,7,2,'2025-09-05','2025-09-25',1,'finalizado','hoteles.com'),(7,1,2,2,'2025-12-05','2025-12-14',1,'confirmada','pagina web'),(8,8,15,3,'2025-12-17','2025-12-27',5,'confirmada','booking'),(9,3,8,3,'2026-05-05','2026-05-25',3,'pendiente','pagina web'),(10,6,3,4,'2025-12-01','2025-12-11',3,'pendiente','booking'),(11,4,11,2,'2025-10-20','2025-11-05',2,'confirmada','hoteles.com'),(12,9,6,1,'2025-09-30','2025-10-10',2,'check_in','trivago'),(13,12,9,4,'2026-01-23','2026-02-13',4,'confirmada','booking'),(14,13,10,3,'2025-12-24','2025-12-30',5,'confirmada','trivago'),(15,7,12,3,'2025-12-05','2025-12-24',1,'pendiente','pagina web'),(16,14,17,2,'2026-02-02','2026-02-10',1,'confirmada','booking'),(17,16,14,1,'2025-11-05','2025-11-14',4,'confirmada','hoteles.com'),(18,17,13,4,'2026-01-02','2026-01-20',3,'pendiente','booking'),(19,18,1,3,'2025-12-15','2025-12-30',2,'confirmada','trivago'),(20,19,5,1,'2025-12-01','2025-12-15',5,'confirmada','despegar.com'),(21,20,10,1,'2026-01-01','2026-01-18',5,'pendiente','despegar.com'),(22,21,8,2,'2026-02-03','2026-02-16',3,'confirmada','despegar.com'),(23,22,9,3,'2025-12-15','2025-12-30',4,'confirmada','trivago'),(24,23,2,1,'2026-01-01','2026-01-30',1,'pendiente','trivago'),(25,24,15,1,'2026-01-10','2026-01-30',5,'confirmada','almundo.com'),(26,25,7,4,'2025-11-01','2025-11-12',1,'finalizado','almundo.com');
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `traslado`
--

DROP TABLE IF EXISTS `traslado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `traslado` (
  `id_traslado` int NOT NULL AUTO_INCREMENT,
  `id_reserva` int NOT NULL,
  `tipo_de_traslado` varchar(50) NOT NULL,
  `horario` time NOT NULL,
  `desde` varchar(50) NOT NULL,
  PRIMARY KEY (`id_traslado`),
  KEY `id_reserva` (`id_reserva`),
  CONSTRAINT `traslado_ibfk_1` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `traslado`
--

LOCK TABLES `traslado` WRITE;
/*!40000 ALTER TABLE `traslado` DISABLE KEYS */;
INSERT INTO `traslado` VALUES (1,18,'limusina','13:00:00','aeroparque'),(2,3,'van','14:35:00','ezeiza'),(3,7,'minibus','18:05:00','ezeiza'),(4,11,'minibus','19:06:00','ezeiza'),(5,14,'van','20:00:00','ezeiza'),(6,4,'minibus','23:00:00','ezeiza'),(7,8,'van','00:30:00','ezeiza'),(8,12,'limusina','14:20:00','ezeiza'),(9,15,'auto_privado','17:15:00','aeroparque'),(10,1,'auto_privado','19:00:00','ezeiza'),(11,5,'van','20:10:00','ezeiza'),(12,9,'auto_privado','19:15:00','aeroparque'),(13,13,'van','23:00:00','ezeiza'),(14,16,'limusina','08:00:00','ezeiza'),(15,2,'van','07:30:00','ezeiza'),(16,6,'van','05:00:00','ezeiza'),(17,10,'minibus','03:30:00','aeroparque'),(18,17,'van','01:00:00','ezeiza'),(19,19,'van','17:30:00','ezeiza'),(20,21,'auto_privado','21:45:00','aeroparque'),(21,22,'limusina','20:30:00','ezeiza'),(22,20,'auto_privado','05:30:00','ezeiza'),(23,23,'limusina','18:30:00','aeroparque'),(24,25,'van','20:00:00','ezeiza'),(25,24,'van','08:00:00','aeroparque');
/*!40000 ALTER TABLE `traslado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turno`
--

DROP TABLE IF EXISTS `turno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turno` (
  `id_turno` int NOT NULL AUTO_INCREMENT,
  `id_empleado` int NOT NULL,
  `horario` varchar(50) NOT NULL,
  PRIMARY KEY (`id_turno`),
  KEY `id_empleado` (`id_empleado`),
  CONSTRAINT `turno_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turno`
--

LOCK TABLES `turno` WRITE;
/*!40000 ALTER TABLE `turno` DISABLE KEYS */;
INSERT INTO `turno` VALUES (1,8,'mañana'),(2,9,'tarde'),(3,1,'noche'),(4,10,'mañana'),(5,5,'tarde'),(6,6,'noche'),(7,2,'mañana'),(8,3,'tarde'),(9,4,'mañana'),(10,7,'noche');
/*!40000 ALTER TABLE `turno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vista_empleados_turnos`
--

DROP TABLE IF EXISTS `vista_empleados_turnos`;
/*!50001 DROP VIEW IF EXISTS `vista_empleados_turnos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_empleados_turnos` AS SELECT 
 1 AS `id_empleado`,
 1 AS `empleado`,
 1 AS `telefono`,
 1 AS `modalidad`,
 1 AS `turno`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_huespedes_reservas`
--

DROP TABLE IF EXISTS `vista_huespedes_reservas`;
/*!50001 DROP VIEW IF EXISTS `vista_huespedes_reservas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_huespedes_reservas` AS SELECT 
 1 AS `id_huesped`,
 1 AS `huesped`,
 1 AS `id_reserva`,
 1 AS `nro_habitacion`,
 1 AS `tipo_habitacion`,
 1 AS `fecha_ingreso`,
 1 AS `fecha_egreso`,
 1 AS `estado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_pagos_detalle`
--

DROP TABLE IF EXISTS `vista_pagos_detalle`;
/*!50001 DROP VIEW IF EXISTS `vista_pagos_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_pagos_detalle` AS SELECT 
 1 AS `id_pago`,
 1 AS `huesped`,
 1 AS `metodo_de_pago`,
 1 AS `fecha_de_pago`,
 1 AS `monto`,
 1 AS `transaccion`,
 1 AS `id_reserva`,
 1 AS `estado`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'hotel'
--

--
-- Dumping routines for database 'hotel'
--
/*!50003 DROP FUNCTION IF EXISTS `nombre_completo_huesped` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `nombre_completo_huesped`(
    p_nombre VARCHAR(50), 
    p_apellido VARCHAR(50)
) RETURNS varchar(100) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
    RETURN CONCAT(p_nombre, ' ', p_apellido);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `total_pago_reserva` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `total_pago_reserva`(p_id_reserva INT) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);
    SELECT IFNULL(SUM(monto),0) INTO total
    FROM pago
    WHERE id_reserva = p_id_reserva;
    RETURN total;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `reservas_por_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `reservas_por_estado`(IN p_estado VARCHAR(50))
BEGIN
    SELECT r.id_reserva,
                 h.nombre AS huesped,
                 r.fecha_ingreso,
                 r.fecha_egreso,
                 r.estado
    FROM reserva r
    JOIN huesped h ON r.id_huesped = h.id_huesped
    WHERE r.estado = p_estado;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `total_por_metodo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `total_por_metodo`(IN p_metodo VARCHAR(50))
BEGIN
    SELECT metodo_de_pago AS metodo,
                 SUM(monto) AS total_facturado
    FROM pago
    WHERE metodo_de_pago = p_metodo
    GROUP BY metodo_de_pago;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vista_empleados_turnos`
--

/*!50001 DROP VIEW IF EXISTS `vista_empleados_turnos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_empleados_turnos` AS select `e`.`id_empleado` AS `id_empleado`,concat(`e`.`nombre`,' ',`e`.`apellido`) AS `empleado`,`e`.`telefono` AS `telefono`,`e`.`modalidad` AS `modalidad`,`t`.`horario` AS `turno` from (`empleado` `e` join `turno` `t` on((`e`.`id_empleado` = `t`.`id_empleado`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_huespedes_reservas`
--

/*!50001 DROP VIEW IF EXISTS `vista_huespedes_reservas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_huespedes_reservas` AS select `h`.`id_huesped` AS `id_huesped`,concat(`h`.`nombre`,' ',`h`.`apellido`) AS `huesped`,`r`.`id_reserva` AS `id_reserva`,`hab`.`numero` AS `nro_habitacion`,`hab`.`tipo` AS `tipo_habitacion`,`r`.`fecha_ingreso` AS `fecha_ingreso`,`r`.`fecha_egreso` AS `fecha_egreso`,`r`.`estado` AS `estado` from ((`reserva` `r` join `huesped` `h` on((`r`.`id_huesped` = `h`.`id_huesped`))) join `habitacion` `hab` on((`r`.`id_habitacion` = `hab`.`id_habitacion`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_pagos_detalle`
--

/*!50001 DROP VIEW IF EXISTS `vista_pagos_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_pagos_detalle` AS select `p`.`id_pago` AS `id_pago`,concat(`h`.`nombre`,' ',`h`.`apellido`) AS `huesped`,`p`.`metodo_de_pago` AS `metodo_de_pago`,`p`.`fecha_de_pago` AS `fecha_de_pago`,`p`.`monto` AS `monto`,`p`.`transaccion` AS `transaccion`,`r`.`id_reserva` AS `id_reserva`,`r`.`estado` AS `estado` from ((`pago` `p` join `reserva` `r` on((`p`.`id_reserva` = `r`.`id_reserva`))) join `huesped` `h` on((`r`.`id_huesped` = `h`.`id_huesped`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-27 20:39:33
