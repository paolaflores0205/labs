CREATE DATABASE  IF NOT EXISTS `gameshop3` /*!40100 DEFAULT CHARACTER SET latin1 */;
USE `gameshop3`;
-- MySQL dump 10.13  Distrib 8.0.20, for macos10.15 (x86_64)
--
-- Host: 192.168.152.2    Database: gameshop3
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
-- Table structure for table `distribuidoras`
--

DROP TABLE IF EXISTS `distribuidoras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `distribuidoras` (
  `iddistribuidora` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `fundacion` int(11) NOT NULL,
  `sede` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`iddistribuidora`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `distribuidoras`
--

LOCK TABLES `distribuidoras` WRITE;
/*!40000 ALTER TABLE `distribuidoras` DISABLE KEYS */;
INSERT INTO `distribuidoras` VALUES (1,'Nintendo',NULL,1879,'Japón'),(2,'Electronic Arts','Es una empresa estadounidense desarrolladora y distribuidora de videojuegos para ordenador y videoconsolas fundada por Trip Hawkins',1982,'EEUU'),(3,'Sony Computer Entertainment','Es una empresa multinacional dedicada a los videojuegos y subsidiaria de Sony Corporation. ',1993,'Japón'),(4,'Activision','Es una empresa de videojuegos estadounidense. Fue el primer desarrollador y distribuidor independiente de este tipo de juegos, fundado el 1 de octubre de 1979',2008,'EEUU'),(5,'Ubisoft','Es una compañía francesa desarrolladora y distribuidora de videojuegos, fundada en 1986 en Carentoir, en Bretaña.',1986,'Francia'),(6,'Bandai Namco Entertainment','Es una empresa japonesa de desarrollo y publicación de videojuegos.',2006,'Japón');
/*!40000 ALTER TABLE `distribuidoras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `editoras`
--

DROP TABLE IF EXISTS `editoras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `editoras` (
  `ideditora` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`ideditora`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `editoras`
--

LOCK TABLES `editoras` WRITE;
/*!40000 ALTER TABLE `editoras` DISABLE KEYS */;
INSERT INTO `editoras` VALUES (1,'Nintendo','Se ha dedicado a la producción de software y hardware para videojuegos, creciendo progresivamente hasta convertirse en la compañía más exitosa en la industria de los videojuegos.'),(2,'Sony Corporation','Es una de las empresas más grandes del mundo, de origen japonés y uno de los fabricantes líder en la electrónica de consumo, el audio y el vídeo profesional, los videojuegos.'),(3,'Take-Two Interactive','Es una empresa estadounidense desarrolladora y distribuidora de videojuegos. Su base central está en Nueva York, Estados Unidos, con una base internacional en Ginebra, Suiza.'),(4,'Infinity Ward','Es un estudio desarrollador de videojuegos con sede en Encino, California');
/*!40000 ALTER TABLE `editoras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factura`
--

DROP TABLE IF EXISTS `factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factura` (
  `idfactura` int(11) NOT NULL AUTO_INCREMENT,
  `fechaEnvio` varchar(50) NOT NULL,
  `tarjeta` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `codigoVerificacion` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `direccion` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `monto` float NOT NULL,
  `idjuegosxusuario` int(11) DEFAULT NULL,
  PRIMARY KEY (`idfactura`),
  KEY `fk_factura_juegosxusuario1` (`idjuegosxusuario`),
  CONSTRAINT `fk_factura_juegosxusuario1` FOREIGN KEY (`idjuegosxusuario`) REFERENCES `juegosxusuario` (`idjuegosxusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factura`
--

LOCK TABLES `factura` WRITE;
/*!40000 ALTER TABLE `factura` DISABLE KEYS */;
INSERT INTO `factura` VALUES (1,'20/12/2014','1234567891234567891','123','Gral Miller 2020',219.8,NULL);
/*!40000 ALTER TABLE `factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `generos`
--

DROP TABLE IF EXISTS `generos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `generos` (
  `idgenero` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`idgenero`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `generos`
--

LOCK TABLES `generos` WRITE;
/*!40000 ALTER TABLE `generos` DISABLE KEYS */;
INSERT INTO `generos` VALUES (1,'Acción ','Videojuegos de acción con lucha y disparos.'),(2,'Simulación ','Este género se caracteriza en marcar un aspecto de la vida real, llevado a un juego, donde se tiene total control de lo que ocurre.  '),(3,'Agilidad ','El objetivo aquí es resolver ejercicios con dificultad progresiva para desarrollar la habilidad mental.'),(4,'Acción-Aventura','Combina elementos del género aventura con elementos del género acción');
/*!40000 ALTER TABLE `generos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `juegos`
--

DROP TABLE IF EXISTS `juegos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `juegos` (
  `idjuego` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `precio` double DEFAULT NULL,
  `idgenero` int(11) DEFAULT NULL,
  `idplataforma` int(11) DEFAULT NULL,
  `ideditora` int(11) DEFAULT NULL,
  `iddistribuidora` int(11) DEFAULT NULL,
  PRIMARY KEY (`idjuego`),
  KEY `FK_juegos_1` (`iddistribuidora`),
  KEY `FK_juegos_2` (`ideditora`),
  KEY `FK_juegos_3` (`idgenero`),
  KEY `FK_juegos_4` (`idplataforma`),
  CONSTRAINT `FK_juegos_1` FOREIGN KEY (`iddistribuidora`) REFERENCES `distribuidoras` (`iddistribuidora`),
  CONSTRAINT `FK_juegos_2` FOREIGN KEY (`ideditora`) REFERENCES `editoras` (`ideditora`),
  CONSTRAINT `FK_juegos_3` FOREIGN KEY (`idgenero`) REFERENCES `generos` (`idgenero`),
  CONSTRAINT `FK_juegos_4` FOREIGN KEY (`idplataforma`) REFERENCES `plataformas` (`idplataforma`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `juegos`
--

LOCK TABLES `juegos` WRITE;
/*!40000 ALTER TABLE `juegos` DISABLE KEYS */;
INSERT INTO `juegos` VALUES (1,'FIFA 132','FIFA 13 es la vigésima versión de la serie de videojuegos FIFA de EA Sports. Fue desarrollado por EA Canadá y publicado por Electronic Arts en todo el mundo bajo el sello EA Sports.',49.9,1,2,2,2),(2,'Call of Duty','Es una serie de videojuegos en primera persona, de estilo bélico, creada por Ben Chichoski, desarrollada principal e inicialmente por Infinity Ward, y distribuida por Activision',70,1,3,4,4),(3,'Assassin Creed 2','Es una serie de videojuegos de acción-aventura histórica con tintes de ciencia ficción, ambientada en las Cruzadas.',100,1,2,4,3),(4,'Resident Evil 6','es un videojuego de disparos en tercera persona del género dramatic horror.',120,1,3,3,4),(5,'The Legend of Zelda Breath of the Wild','Es un videojuego de acción-aventura de 2017 de la serie The Legend of Zelda',200,4,4,1,1);
/*!40000 ALTER TABLE `juegos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `juegosxusuario`
--

DROP TABLE IF EXISTS `juegosxusuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `juegosxusuario` (
  `idjuegosxusuario` int(11) NOT NULL AUTO_INCREMENT,
  `idjuego` int(11) NOT NULL,
  `idusuario` int(11) NOT NULL,
  `cantidad` int(11) DEFAULT NULL,
  PRIMARY KEY (`idjuegosxusuario`),
  KEY `FK_juegosxusuario_2` (`idjuego`),
  KEY `fk_juegosxusuario_usuarios1` (`idusuario`),
  CONSTRAINT `FK_juegosxusuario_2` FOREIGN KEY (`idjuego`) REFERENCES `juegos` (`idjuego`),
  CONSTRAINT `fk_juegosxusuario_usuarios1` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `juegosxusuario`
--

LOCK TABLES `juegosxusuario` WRITE;
/*!40000 ALTER TABLE `juegosxusuario` DISABLE KEYS */;
INSERT INTO `juegosxusuario` VALUES (1,1,2,2),(2,4,2,1);
/*!40000 ALTER TABLE `juegosxusuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plataformas`
--

DROP TABLE IF EXISTS `plataformas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plataformas` (
  `idplataforma` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`idplataforma`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plataformas`
--

LOCK TABLES `plataformas` WRITE;
/*!40000 ALTER TABLE `plataformas` DISABLE KEYS */;
INSERT INTO `plataformas` VALUES (1,'Wii','Es una videoconsola producida por Nintendo y estrenada el 19 de noviembre de 2006 en Norteamérica y el 8 de diciembre del mismo año en Europa.'),(2,'PlayStation 4','Es la cuarta videoconsola de sobremesa fabricada por Sony Computer Entertainment y la sucesora de la PlayStation 3 como parte de la marca PlayStation.'),(3,'Xbox','Es la primera videoconsola de sobremesa producida por Microsoft, en colaboración con Intel y Nvidia.'),(4,'Nintendo Switch','Es la novena consola de videojuegos principal desarrollada por Nintendo.  Se dio a conocer en octubre de 2016 y fue lanzada mundialmente el 3 de marzo de 2017.'),(5,'PlayStation 5','Es una consola de videojuegos de sobremesa desarrollada por Sony Interactive Entertainment. Se lanzó el 12 de noviembre de 2020 en Norteamérica, Japón, Australasia y Corea del Sur.'),(10,'Xbox Serie X ','Videoconsola de sobremesa desarrollada por Microsoft y la cuarta generación de la familia de consolas Xbox. Se lanzó el 10 de noviembre de 2020');
/*!40000 ALTER TABLE `plataformas` ENABLE KEYS */;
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
  `correo` varchar(45) DEFAULT NULL,
  `password` varchar(65) DEFAULT NULL,
  `autorizacion` varchar(20) DEFAULT NULL,
  `enabled` bit(1) DEFAULT NULL,
  PRIMARY KEY (`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Barturen','Jose','jbarturen@pucp.pe','eb4fc98f781e3a60cc0291a29d213faa12f53b3d3175bae7f53e49c0a7a1b9da','ADMIN',_binary ''),(2,'Larios','Enrique','elarios@pucp.pe','f56c8281f30cd3004810fa633a355502bc49766f08bea3d9ec226a268945f492','USER',_binary '');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2021-04-10 23:24:08
