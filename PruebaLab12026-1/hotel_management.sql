CREATE DATABASE  IF NOT EXISTS `hotel_management` /*!40100 DEFAULT CHARACTER SET latin1 */;
USE `hotel_management`;
-- MySQL dump 10.13  Distrib 8.0.20, for localhost
--
-- Host: localhost    Database: hotel_management
-- ------------------------------------------------------
-- Server version	8.0.15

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
-- Table structure for table `cadenas_hoteleras`
--

DROP TABLE IF EXISTS `cadenas_hoteleras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cadenas_hoteleras` (
  `idcadena` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) DEFAULT NULL,
  `pais_origen` varchar(50) DEFAULT NULL,
  `anio_fundacion` int(11) NOT NULL,
  `sitio_web` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idcadena`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cadenas_hoteleras`
--

LOCK TABLES `cadenas_hoteleras` WRITE;
/*!40000 ALTER TABLE `cadenas_hoteleras` DISABLE KEYS */;
INSERT INTO `cadenas_hoteleras` VALUES (1,'Marriott International','Estados Unidos',1927,'www.marriott.com'),(2,'Hilton Hotels','Estados Unidos',1919,'www.hilton.com'),(3,'Accor Hotels','Francia',1967,'www.accor.com'),(4,'IHG Hotels & Resorts','Reino Unido',1777,'www.ihghotels.com'),(5,'Wyndham Hotels','Estados Unidos',1981,'www.wyndhamhotels.com'),(6,'Best Western','Estados Unidos',1946,'www.bestwestern.com');
/*!40000 ALTER TABLE `cadenas_hoteleras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipos_habitacion`
--

DROP TABLE IF EXISTS `tipos_habitacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipos_habitacion` (
  `idtipo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `capacidad` int(11) DEFAULT NULL,
  PRIMARY KEY (`idtipo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos_habitacion`
--

LOCK TABLES `tipos_habitacion` WRITE;
/*!40000 ALTER TABLE `tipos_habitacion` DISABLE KEYS */;
INSERT INTO `tipos_habitacion` VALUES (1,'Individual','Habitación para una persona con cama individual',1),(2,'Doble','Habitación para dos personas con cama doble',2),(3,'Suite','Suite lujosa con sala y dormitorio separados',4),(4,'Deluxe','Habitación deluxe con vista panorámica',2),(5,'Penthouse','Penthouse de lujo en piso superior',6);
/*!40000 ALTER TABLE `tipos_habitacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicios_adicionales`
--

DROP TABLE IF EXISTS `servicios_adicionales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicios_adicionales` (
  `idservicio` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `tarifa` double DEFAULT NULL,
  PRIMARY KEY (`idservicio`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicios_adicionales`
--

LOCK TABLES `servicios_adicionales` WRITE;
/*!40000 ALTER TABLE `servicios_adicionales` DISABLE KEYS */;
INSERT INTO `servicios_adicionales` VALUES (1,'Desayuno Buffet','Desayuno completo con opciones nacionales e internacionales',25.00),(2,'Spa y Masaje','Servicio de spa relajante y masajes terapéuticos',80.00),(3,'Traslado al Aeropuerto','Servicio de traslado de ida y vuelta al aeropuerto',40.00),(4,'Room Service 24h','Servicio de habitación disponible las 24 horas',15.00),(5,'Acceso Gimnasio','Acceso ilimitado al gimnasio y piscina del hotel',20.00);
/*!40000 ALTER TABLE `servicios_adicionales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoteles`
--

DROP TABLE IF EXISTS `hoteles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoteles` (
  `idhotel` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `ciudad` varchar(50) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `calificacion` decimal(3,2) DEFAULT NULL,
  `estrellas` int(11) DEFAULT NULL,
  `idcadena` int(11) DEFAULT NULL,
  PRIMARY KEY (`idhotel`),
  KEY `FK_hoteles_1` (`idcadena`),
  CONSTRAINT `FK_hoteles_1` FOREIGN KEY (`idcadena`) REFERENCES `cadenas_hoteleras` (`idcadena`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoteles`
--

LOCK TABLES `hoteles` WRITE;
/*!40000 ALTER TABLE `hoteles` DISABLE KEYS */;
INSERT INTO `hoteles` VALUES (1,'Marriott Lima','Av. La Paz 505','Lima','Perú','(511) 2041234','lima@marriott.com',4.7,5,1),(2,'Hilton Cusco','Plazoleta Espinar 124','Cusco','Perú','(584) 2410234','cusco@hilton.com',4.5,5,2),(3,'Accor Miraflores','Av. Paseo de la República 3495','Lima','Perú','(511) 2401111','miraflores@accor.com',4.3,4,3),(4,'IHG Arequipa','Calle Santa Catalina 210','Arequipa','Perú','(554) 2060200','arequipa@ihghotels.com',4.2,4,4),(5,'Best Western Trujillo','Jr. Independencia 570','Trujillo','Perú','(544) 2940909','trujillo@bestwestern.com',4.0,4,6),(6,'Wyndham Chiclayo','Av. Salaverry 380','Chiclayo','Perú','(574) 2275799','chiclayo@wyndham.com',3.9,3,5);
/*!40000 ALTER TABLE `hoteles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habitaciones`
--

DROP TABLE IF EXISTS `habitaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habitaciones` (
  `idhabitacion` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(20) DEFAULT NULL,
  `piso` int(11) DEFAULT NULL,
  `precio_noche` double DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `idhotel` int(11) DEFAULT NULL,
  `idtipo` int(11) DEFAULT NULL,
  PRIMARY KEY (`idhabitacion`),
  KEY `FK_habitaciones_1` (`idhotel`),
  KEY `FK_habitaciones_2` (`idtipo`),
  CONSTRAINT `FK_habitaciones_1` FOREIGN KEY (`idhotel`) REFERENCES `hoteles` (`idhotel`),
  CONSTRAINT `FK_habitaciones_2` FOREIGN KEY (`idtipo`) REFERENCES `tipos_habitacion` (`idtipo`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habitaciones`
--

LOCK TABLES `habitaciones` WRITE;
/*!40000 ALTER TABLE `habitaciones` DISABLE KEYS */;
INSERT INTO `habitaciones` VALUES (1,'101',1,150.00,'Disponible',1,1),(2,'102',1,180.00,'Disponible',1,2),(3,'201',2,220.00,'Ocupada',1,3),(4,'301',3,250.00,'Disponible',1,4),(5,'102',1,120.00,'Disponible',2,1),(6,'103',1,160.00,'Ocupada',2,2),(7,'201',2,200.00,'Disponible',2,3),(8,'102',1,100.00,'Disponible',3,1),(9,'103',1,140.00,'Disponible',3,2),(10,'201',2,180.00,'Disponible',3,4);
/*!40000 ALTER TABLE `habitaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `idusuario` int(11) NOT NULL AUTO_INCREMENT,
  `apellidos` varchar(45) DEFAULT NULL,
  `nombres` varchar(45) DEFAULT NULL,
  `correo` varchar(60) DEFAULT NULL,
  `password` varchar(65) DEFAULT NULL,
  `rol` varchar(20) DEFAULT NULL,
  `activo` bit(1) DEFAULT NULL,
  PRIMARY KEY (`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'González','Carlos','cgonzalez@hotel.pe','5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5','ADMIN',_binary ''),(2,'Rodríguez','María','mrodriguez@hotel.pe','8d969eef6ecad3c29a3a873fba5f3f1aab87b1526f12246c8f4fb4055a9edd42','MANAGER',_binary ''),(3,'Pérez','Juan','jperez@hotel.pe','a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3','STAFF',_binary '');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservas`
--

DROP TABLE IF EXISTS `reservas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservas` (
  `idreserva` int(11) NOT NULL AUTO_INCREMENT,
  `fecha_entrada` varchar(50) NOT NULL,
  `fecha_salida` varchar(50) NOT NULL,
  `nombre_huesped` varchar(100) DEFAULT NULL,
  `email_huesped` varchar(100) DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `total` double DEFAULT NULL,
  `idusuario` int(11) DEFAULT NULL,
  `idhabitacion` int(11) DEFAULT NULL,
  PRIMARY KEY (`idreserva`),
  KEY `fk_reservas_usuarios1` (`idusuario`),
  KEY `fk_reservas_habitaciones1` (`idhabitacion`),
  CONSTRAINT `fk_reservas_habitaciones1` FOREIGN KEY (`idhabitacion`) REFERENCES `habitaciones` (`idhabitacion`),
  CONSTRAINT `fk_reservas_usuarios1` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservas`
--

LOCK TABLES `reservas` WRITE;
/*!40000 ALTER TABLE `reservas` DISABLE KEYS */;
INSERT INTO `reservas` VALUES (1,'15/04/2024','20/04/2024','Pedro García','pgarcia@email.com','Confirmada',1100.00,1,1),(2,'10/04/2024','15/04/2024','Laura Martínez','lmartinez@email.com','En Proceso',900.00,2,2);
/*!40000 ALTER TABLE `reservas` ENABLE KEYS */;
UNLOCK TABLES;

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-15 10:30:00
