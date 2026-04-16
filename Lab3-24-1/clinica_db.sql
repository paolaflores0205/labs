CREATE DATABASE IF NOT EXISTS clinica_db;
USE clinica_db;


-- MySQL dump 10.13  Distrib 8.0.36, for Linux (x86_64)
--
-- Host: localhost    Database: clinica_db
-- ------------------------------------------------------
-- Server version	8.0.36-0ubuntu0.22.04.1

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
-- Table structure for table `clinica`
--

DROP TABLE IF EXISTS `clinica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clinica` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `direccion` varchar(100) NOT NULL,
  `telefono` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clinica`
--

LOCK TABLES `clinica` WRITE;
/*!40000 ALTER TABLE `clinica` DISABLE KEYS */;
INSERT INTO `clinica` VALUES (5,'St. Mary Hospital','123 Main Street','555-1234'),(6,'City Hospital','456 Maple Avenue','555-5678');
/*!40000 ALTER TABLE `clinica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oftalmologo`
--

DROP TABLE IF EXISTS `oftalmologo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oftalmologo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `correo` varchar(50) NOT NULL,
  `clinica_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_doctor_hospital_idx` (`clinica_id`),
  CONSTRAINT `fk_doctor_hospital` FOREIGN KEY (`clinica_id`) REFERENCES `clinica` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oftalmologo`
--

LOCK TABLES `oftalmologo` WRITE;
/*!40000 ALTER TABLE `oftalmologo` DISABLE KEYS */;
INSERT INTO `oftalmologo` VALUES (17,'Dr. Smith','Cardiology',5),(18,'Dr. Johnson','Oncology',5),(19,'Dr. Lee','Pediatrics',6),(20,'Dr. Chen','Orthopedics',6);
/*!40000 ALTER TABLE `oftalmologo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paciente`
--

DROP TABLE IF EXISTS `paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paciente` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `edad` int NOT NULL,
  `genero` varchar(45) NOT NULL,
  `diagnostico` varchar(100) NOT NULL,
  `fecha_cita` date NOT NULL,
  `numero_habitacion` int NOT NULL,
  `oftalmologo_id` int NOT NULL,
  `clinica_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_paciente_doctor1_idx` (`oftalmologo_id`),
  KEY `fk_paciente_hospital1_idx` (`clinica_id`),
  CONSTRAINT `fk_paciente_doctor1` FOREIGN KEY (`oftalmologo_id`) REFERENCES `oftalmologo` (`id`),
  CONSTRAINT `fk_paciente_hospital1` FOREIGN KEY (`clinica_id`) REFERENCES `clinica` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paciente`
--

LOCK TABLES `paciente` WRITE;
/*!40000 ALTER TABLE `paciente` DISABLE KEYS */;
INSERT INTO `paciente` VALUES (11,'John Doe',45,'M','Cataract','2024-04-01',101,17,5),(12,'Jane Smith',32,'F','Amblyopia','2024-05-03',201,18,5),(13,'Bob Johnson',68,'M','Glaucoma','2024-02-03',304,17,5),(14,'Alice Brown',52,'F','Strabismus','2024-04-30',102,18,5),(15,'Mike Davis',25,'M','Blepharitis','2024-04-02',203,19,6);
/*!40000 ALTER TABLE `paciente` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-17 19:49:03
