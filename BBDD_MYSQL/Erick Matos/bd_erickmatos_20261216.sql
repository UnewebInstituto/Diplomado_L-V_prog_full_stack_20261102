-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: bd_erickmatos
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
-- Table structure for table `alumnos`
--

DROP TABLE IF EXISTS `alumnos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `alumnos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumnos`
--

LOCK TABLES `alumnos` WRITE;
/*!40000 ALTER TABLE `alumnos` DISABLE KEYS */;
INSERT INTO `alumnos` VALUES (1,'VERONICA','APOLINAR'),(2,'ERICK','MATOS'),(3,'SAMUEL','REGARDIZ'),(4,'ARNALDO','CAMACHO'),(5,'SEBASTIAN','MARRERO');
/*!40000 ALTER TABLE `alumnos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alumnos_asignaturas`
--

DROP TABLE IF EXISTS `alumnos_asignaturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `alumnos_asignaturas` (
  `alumno_id` int(11) NOT NULL,
  `asignatura_id` int(11) NOT NULL,
  PRIMARY KEY (`alumno_id`,`asignatura_id`),
  KEY `asignatura_id` (`asignatura_id`),
  CONSTRAINT `alumnos_asignaturas_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `alumnos` (`id`),
  CONSTRAINT `alumnos_asignaturas_ibfk_2` FOREIGN KEY (`asignatura_id`) REFERENCES `asignaturas` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumnos_asignaturas`
--

LOCK TABLES `alumnos_asignaturas` WRITE;
/*!40000 ALTER TABLE `alumnos_asignaturas` DISABLE KEYS */;
INSERT INTO `alumnos_asignaturas` VALUES (1,1),(1,2),(2,4),(3,1),(3,2),(3,3),(3,4),(4,3),(5,1),(5,4);
/*!40000 ALTER TABLE `alumnos_asignaturas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asignaturas`
--

DROP TABLE IF EXISTS `asignaturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `asignaturas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignaturas`
--

LOCK TABLES `asignaturas` WRITE;
/*!40000 ALTER TABLE `asignaturas` DISABLE KEYS */;
INSERT INTO `asignaturas` VALUES (1,'LOGICA DE PROGRAMACI?N'),(2,'HTML'),(3,'JAVASCRIPT'),(4,'BASE DE DATOS'),(5,'LOGICA DE PROGRAMACI?N'),(6,'HTML'),(7,'JAVASCRIPT'),(8,'BASE DE DATOS MYSQL');
/*!40000 ALTER TABLE `asignaturas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contactos`
--

DROP TABLE IF EXISTS `contactos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contactos` (
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telfcel` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos`
--

LOCK TABLES `contactos` WRITE;
/*!40000 ALTER TABLE `contactos` DISABLE KEYS */;
INSERT INTO `contactos` VALUES ('ANA','PEREZ','4141234567','AP@GMAIL.COM','EL PARAISO'),('RAFAEL','MATOS','04261234567','RM@GMAIL.COM','LOS RUICES'),('CAROLINA','PARRA','04121234567','CP@GMAIL.COM','VALLE ABAJO');
/*!40000 ALTER TABLE `contactos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contactos1`
--

DROP TABLE IF EXISTS `contactos1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contactos1` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos1`
--

LOCK TABLES `contactos1` WRITE;
/*!40000 ALTER TABLE `contactos1` DISABLE KEYS */;
INSERT INTO `contactos1` VALUES (1,'YOLANDA','TORTOZA','04141234567','YT@GMAIL.COM','CATIA LA MAR'),(2,'RAFAEL','MATOS','04141234568','RM@GMAIL.COM','VALLE ABAJO'),(3,'CAROLINA','PARRA','04141234565','CP@GMAIL.COM','LOS SIMBOLOS'),(4,'YOLANDA','TORTOZA','04141234567','YT@GMAIL.COM','CATIA LA MAR'),(5,'RAFAEL','MATOS','04141234568','RM@GMAIL.COM','VALLE ABAJO'),(6,'CAROLINA','PARRA','04141234565','CP@GMAIL.COM','LOS SIMBOLOS');
/*!40000 ALTER TABLE `contactos1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contactos2`
--

DROP TABLE IF EXISTS `contactos2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contactos2` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cedula` varchar(10) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cedula` (`cedula`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos2`
--

LOCK TABLES `contactos2` WRITE;
/*!40000 ALTER TABLE `contactos2` DISABLE KEYS */;
INSERT INTO `contactos2` VALUES (1,'V11346782','YOLANDA','TORTOZA','04141234567','YT@GMAIL.COM','CATIA LA MAR'),(2,'V14346782','RAFAEL','MATOS','04141234568','RM@GMAIL.COM','VALLE ABAJO'),(3,'V12346781','CAROLINA','PARRA','04141234565','CP@GMAIL.COM','LOS SIMBOLOS'),(5,'V11346788','YOLANDA','TORTOZA','04141234567','JJ@GMAIL.COM','CATIA LA MAR'),(9,'V189782','ANA','VASQUEZ','4141234567','VASQUEZ@GMAIL.COM','SANTA FE');
/*!40000 ALTER TABLE `contactos2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contactos3`
--

DROP TABLE IF EXISTS `contactos3`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contactos3` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `documento_ced` char(1) DEFAULT NULL,
  `numero_ced` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `documento_ced` (`documento_ced`,`numero_ced`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos3`
--

LOCK TABLES `contactos3` WRITE;
/*!40000 ALTER TABLE `contactos3` DISABLE KEYS */;
INSERT INTO `contactos3` VALUES (1,'V',1234,'YOLANDA','TORTOZA','04141234567','YT@GMAIL.COM','CATIA LA MAR'),(2,'V',8907,'RAFAEL','MATOS','04141234568','RM@GMAIL.COM','VALLE ABAJO'),(3,'V',7861,'CAROLINA','PARRA','04141234565','CP@GMAIL.COM','LOS SIMBOLOS'),(4,'V',7651,'JESUS','PEREZ','04141234565','JESUSP@GMAIL.COM','LOS SIMBOLOS');
/*!40000 ALTER TABLE `contactos3` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `proveedor_id` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `existencia` int(11) DEFAULT NULL,
  `precio` decimal(13,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proveedor_id` (`proveedor_id`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,1,'NEVERA',6,550.75),(2,1,'COCINA',12,320.50),(3,1,'LAVADORA',3,800.25),(4,1,'SECADORA',4,500.00),(5,2,'AIRE ACONDICIONADO',9,450.50),(6,2,'LAVADORA',8,780.00),(7,2,'NEVERA',3,700.00),(8,2,'COCINA',8,420.50),(13,4,'LAVADORA/SECADORA',3,1500.00),(14,4,'COCINA ELECTRICA',12,270.00),(15,4,'NEVERA',8,450.00),(16,4,'MICROONDAS',12,320.00);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos1`
--

DROP TABLE IF EXISTS `productos1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productos1` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `proveedor_id` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `existencia` int(11) DEFAULT NULL,
  `precio` decimal(13,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos1`
--

LOCK TABLES `productos1` WRITE;
/*!40000 ALTER TABLE `productos1` DISABLE KEYS */;
INSERT INTO `productos1` VALUES (1,1,'NEVERA',6,550.75),(2,1,'COCINA',12,320.50),(3,1,'LAVADORA',3,800.25),(4,1,'SECADORA',4,500.00),(5,2,'AIRE ACONDICIONADO',9,450.50),(6,2,'LAVADORA',8,780.00),(7,2,'NEVERA',3,700.00),(8,2,'COCINA',8,420.50),(9,3,'HORNO ELECTRICO',6,490.50),(10,3,'HORNO A GAS',3,300.75),(11,3,'MICROONDAS',6,200.75),(12,3,'AIRE ACONDICIONADO',6,600.00),(13,4,'LAVADORA/SECADORA',3,1500.00),(14,4,'COCINA ELECTRICA',12,270.00),(15,4,'NEVERA',8,450.00),(16,4,'MICROONDAS',12,320.00),(17,104,'LAVADORA/SECADORA',5,1500.00),(18,104,'COCINA ELECTRICA',6,270.00),(19,104,'NEVERA',5,450.00),(20,104,'MICROONDAS',7,320.00);
/*!40000 ALTER TABLE `productos1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores`
--

DROP TABLE IF EXISTS `proveedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
INSERT INTO `proveedores` VALUES (1,'General Electric','Av. Lecuna','02127786543','GeneralE@gmail.com'),(2,'Whirpool','Av. Fco. de Miranda','02126815642','Whirpool1@gmail.com'),(4,'Hyundai','Av. Romulo Gallegos','02126694527','hyundaicar@gmail.com'),(34,'MABE','AV. PRESIDENTE MEDINA','02127896532','infomabe@gmail.com'),(35,'LG','AV. VICTORIA','02128763412','infolg@gmail.com'),(36,'CONDESA','AV. SAN MARTIN','+582124431212','info@condesa.com');
/*!40000 ALTER TABLE `proveedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores1`
--

DROP TABLE IF EXISTS `proveedores1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proveedores1` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores1`
--

LOCK TABLES `proveedores1` WRITE;
/*!40000 ALTER TABLE `proveedores1` DISABLE KEYS */;
INSERT INTO `proveedores1` VALUES (1,'General Electric','Av. Lecuna','02127786543','GeneralE@gmail.com'),(2,'Whirpool','Av. Fco. de Miranda','02126815642','Whirpool1@gmail.com'),(3,'Condesa','Av. San Martin','02124587216','condesainfo@gmail.com'),(4,'Hyundai','Av. Romulo Gallegos','02126694527','hyundaicar@gmail.com'),(5,'MABE','AV. PRESIDENTE MEDINA','02127896532','infomabe@gmail.com'),(6,'LG','AV. VICTORIA','02128763412','infolg@gmail.com');
/*!40000 ALTER TABLE `proveedores1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `view_alumnos_asignaturas`
--

DROP TABLE IF EXISTS `view_alumnos_asignaturas`;
/*!50001 DROP VIEW IF EXISTS `view_alumnos_asignaturas`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_alumnos_asignaturas` AS SELECT
 1 AS `apellido`,
  1 AS `nombre`,
  1 AS `asignatura` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_consulta`
--

DROP TABLE IF EXISTS `view_consulta`;
/*!50001 DROP VIEW IF EXISTS `view_consulta`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_consulta` AS SELECT
 1 AS `proveedor`,
  1 AS `email`,
  1 AS `producto`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_consulta_full_join`
--

DROP TABLE IF EXISTS `view_consulta_full_join`;
/*!50001 DROP VIEW IF EXISTS `view_consulta_full_join`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_consulta_full_join` AS SELECT
 1 AS `proveedor`,
  1 AS `email`,
  1 AS `producto`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_consulta_inner_join`
--

DROP TABLE IF EXISTS `view_consulta_inner_join`;
/*!50001 DROP VIEW IF EXISTS `view_consulta_inner_join`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_consulta_inner_join` AS SELECT
 1 AS `proveedor`,
  1 AS `email`,
  1 AS `producto`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_consulta_left_join`
--

DROP TABLE IF EXISTS `view_consulta_left_join`;
/*!50001 DROP VIEW IF EXISTS `view_consulta_left_join`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_consulta_left_join` AS SELECT
 1 AS `proveedor`,
  1 AS `email`,
  1 AS `producto`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_consulta_right_join`
--

DROP TABLE IF EXISTS `view_consulta_right_join`;
/*!50001 DROP VIEW IF EXISTS `view_consulta_right_join`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_consulta_right_join` AS SELECT
 1 AS `proveedor`,
  1 AS `email`,
  1 AS `producto`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_resumen`
--

DROP TABLE IF EXISTS `view_resumen`;
/*!50001 DROP VIEW IF EXISTS `view_resumen`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_resumen` AS SELECT
 1 AS `proveedor`,
  1 AS `existencia`,
  1 AS `precio_max`,
  1 AS `precio_min`,
  1 AS `precio_promedio` */;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `view_alumnos_asignaturas`
--

/*!50001 DROP VIEW IF EXISTS `view_alumnos_asignaturas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_alumnos_asignaturas` AS select `a`.`apellido` AS `apellido`,`a`.`nombre` AS `nombre`,`b`.`nombre` AS `asignatura` from ((`alumnos` `a` join `asignaturas` `b`) join `alumnos_asignaturas` `c`) where `c`.`alumno_id` = `a`.`id` and `c`.`asignatura_id` = `b`.`id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_consulta`
--

/*!50001 DROP VIEW IF EXISTS `view_consulta`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_consulta` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` join `productos` `b`) where `b`.`proveedor_id` = `a`.`id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_consulta_full_join`
--

/*!50001 DROP VIEW IF EXISTS `view_consulta_full_join`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_consulta_full_join` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` left join `productos` `b` on(`b`.`proveedor_id` = `a`.`id`)) union select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`productos1` `b` left join `proveedores1` `a` on(`a`.`id` = `b`.`proveedor_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_consulta_inner_join`
--

/*!50001 DROP VIEW IF EXISTS `view_consulta_inner_join`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_consulta_inner_join` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` join `productos` `b` on(`a`.`id` = `b`.`proveedor_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_consulta_left_join`
--

/*!50001 DROP VIEW IF EXISTS `view_consulta_left_join`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_consulta_left_join` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` left join `productos` `b` on(`a`.`id` = `b`.`proveedor_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_consulta_right_join`
--

/*!50001 DROP VIEW IF EXISTS `view_consulta_right_join`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_consulta_right_join` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`productos1` `b` left join `proveedores1` `a` on(`a`.`id` = `b`.`proveedor_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_resumen`
--

/*!50001 DROP VIEW IF EXISTS `view_resumen`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_resumen` AS select `view_consulta`.`proveedor` AS `proveedor`,sum(`view_consulta`.`existencia`) AS `existencia`,max(`view_consulta`.`precio`) AS `precio_max`,min(`view_consulta`.`precio`) AS `precio_min`,round(avg(`view_consulta`.`precio`),2) AS `precio_promedio` from `view_consulta` group by `view_consulta`.`proveedor` */;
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

-- Dump completed on 2026-12-16 11:01:37
