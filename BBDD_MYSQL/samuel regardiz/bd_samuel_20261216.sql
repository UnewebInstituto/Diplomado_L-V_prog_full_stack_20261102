-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: bd_samuel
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
  `nombre` varchar(50) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumnos`
--

LOCK TABLES `alumnos` WRITE;
/*!40000 ALTER TABLE `alumnos` DISABLE KEYS */;
INSERT INTO `alumnos` VALUES (1,'veronica','apolinar'),(2,'samuel','regardiz'),(3,'erick','matos'),(4,'arnaldo','camacho'),(5,'sebastian','marreno'),(6,NULL,'yolanda'),(7,NULL,'tortosa\r\n');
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
INSERT INTO `alumnos_asignaturas` VALUES (1,1),(1,2),(2,4),(3,1),(3,2),(3,3),(4,3),(5,1),(5,4);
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
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignaturas`
--

LOCK TABLES `asignaturas` WRITE;
/*!40000 ALTER TABLE `asignaturas` DISABLE KEYS */;
INSERT INTO `asignaturas` VALUES (1,'logica de programacion',NULL),(2,'html',NULL),(3,'javascript',NULL),(4,'bbdd mysql',NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos1`
--

LOCK TABLES `contactos1` WRITE;
/*!40000 ALTER TABLE `contactos1` DISABLE KEYS */;
INSERT INTO `contactos1` VALUES (1,'ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO'),(2,'YOLANDA','TORTOZA','4149876543','YT@GMAIL.COM','CATIA LA MAR'),(3,'LIBIA','COLS','4123456789','LC@GMAIL.COM','GUARENAS'),(4,'NELLY','CONTRERAS','4125554433','NC@GMAIL.COM','LA VEGA'),(6,'YOLANDA','TORTOZA','4149876543','YT@GMAIL.COM','CATIA LA MAR'),(7,'LIBIA','COLS','4123456789','LC@GMAIL.COM','GUARENAS'),(8,'NELLY','CONTRERAS','4125554433','NC@GMAIL.COM','LA VEGA'),(9,'ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO');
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
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos2`
--

LOCK TABLES `contactos2` WRITE;
/*!40000 ALTER TABLE `contactos2` DISABLE KEYS */;
INSERT INTO `contactos2` VALUES (1,'V1234','ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO'),(2,'V5678','YOLANDA','TORTOZA','4149876543','YT@GMAIL.COM','CATIA LA MAR'),(3,'V9012','LIBIA','COLS','4123456789','LC@GMAIL.COM','GUARENAS'),(4,'V3456','NELLY','CONTRERAS','4125554433','NC@GMAIL.COM','LA VEGA'),(6,'V2234','SUSANA','GASTON','4149234567','SG@GMAIL.COM','SAN LUIS');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos3`
--

LOCK TABLES `contactos3` WRITE;
/*!40000 ALTER TABLE `contactos3` DISABLE KEYS */;
INSERT INTO `contactos3` VALUES (1,'V',1234,'ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO'),(2,'V',5678,'YOLANDA','TORTOZA','4149876543','YT@GMAIL.COM','CATIA LA MAR'),(3,'V',9012,'LIBIA','COLS','4123456789','LC@GMAIL.COM','GUARENAS'),(4,'V',3456,'NELLY','CONTRERAS','4125554433','NC@GMAIL.COM','LA VEGA');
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,1,'nevera',6,550.75),(2,1,'cocina',12,320.50),(3,1,'lavadora',3,800.25),(4,1,'secadora',4,500.00),(5,2,'aire acondiionado',9,450.50),(6,2,'lavadora',8,700.00),(7,2,'nevera',3,700.00),(8,2,'cocina',8,420.50),(12,4,'lavadora secadora',3,15000.00),(13,4,'cocina electrica',12,370.00),(14,4,'nevera',8,800.00);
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
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos1`
--

LOCK TABLES `productos1` WRITE;
/*!40000 ALTER TABLE `productos1` DISABLE KEYS */;
INSERT INTO `productos1` VALUES (1,1,'NEVERA',6,550.75),(2,1,'COCINA',12,320.50),(3,1,'LAVADORA',3,800.25),(4,1,'SECADORA',4,500.00),(5,2,'AIRE ACONDICIONADO',9,450.50),(6,2,'LAVADORA',8,780.00),(7,2,'NEVERA',3,700.00),(8,2,'COCINA',9,420.50),(9,3,'HORNO ELECTRICO',5,490.50),(10,3,'HORNO A GAS',9,300.75),(11,3,'MICRONDAS',25,200.75),(12,3,'AIRE ACONDICIONADO',6,600.00),(13,4,'LAVADORA/SECADORA',12,1500.00),(14,4,'COCINA ELECTRICA',12,370.00),(15,4,'NEVERA',17,450.00),(16,4,'MICRONDAS',12,320.00);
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
INSERT INTO `proveedores` VALUES (1,'general electric','av.lecuna','+58212323243','info@gmail.com'),(2,'whirpool','av,fco. de miranda','+5820130190','info@whipool.com'),(3,'condesa','av.san martin','+58234782304','info@condesa'),(4,'hyundai','av.romulo gallegos','+58298130','hyuandai@gmail.com'),(5,'MABE','AV. PRESIDENTE MEDINA','+582125431212','info@mabe.com'),(6,'LG','AV. VICTORIA','+582126431212','info@lg.com'),(9,'GENERAL ELECTRIC','AV. LECUNA','+582125432190','info@generalelectric.com'),(10,'WHIRPOOL','AV. FCO. DE MIRANDA','+582129876543','info@whirpool.com'),(11,'CONDESA','AV. SAN MARTIN','+582124329078','info@condesa.com'),(12,'HYUNDAI','AV. ROMULO GALLEGOS','+582122345678','info@hyundai.com');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores1`
--

LOCK TABLES `proveedores1` WRITE;
/*!40000 ALTER TABLE `proveedores1` DISABLE KEYS */;
/*!40000 ALTER TABLE `proveedores1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `v_alumnos_asignaturas`
--

DROP TABLE IF EXISTS `v_alumnos_asignaturas`;
/*!50001 DROP VIEW IF EXISTS `v_alumnos_asignaturas`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_alumnos_asignaturas` AS SELECT
 1 AS `asignatura`,
  1 AS `apellido`,
  1 AS `nombre` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_resumen`
--

DROP TABLE IF EXISTS `v_resumen`;
/*!50001 DROP VIEW IF EXISTS `v_resumen`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_resumen` AS SELECT
 1 AS `proveedor`,
  1 AS `total_existencia`,
  1 AS `max_precio`,
  1 AS `min_precio`,
  1 AS `avg_precio` */;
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
-- Final view structure for view `v_alumnos_asignaturas`
--

/*!50001 DROP VIEW IF EXISTS `v_alumnos_asignaturas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_alumnos_asignaturas` AS select `b`.`nombre` AS `asignatura`,`a`.`apellido` AS `apellido`,`a`.`nombre` AS `nombre` from ((`alumnos` `a` join `asignaturas` `b`) join `alumnos_asignaturas` `c`) where `c`.`alumno_id` = `a`.`id` and `c`.`asignatura_id` = `b`.`id` order by `a`.`apellido`,`a`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_resumen`
--

/*!50001 DROP VIEW IF EXISTS `v_resumen`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_resumen` AS select `view_consulta`.`proveedor` AS `proveedor`,sum(`view_consulta`.`existencia`) AS `total_existencia`,max(`view_consulta`.`precio`) AS `max_precio`,min(`view_consulta`.`precio`) AS `min_precio`,round(avg(`view_consulta`.`precio`),2) AS `avg_precio` from `view_consulta` group by `view_consulta`.`proveedor` */;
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
/*!50001 VIEW `view_consulta` AS select `proveedores`.`nombre` AS `proveedor`,`proveedores`.`email` AS `email`,`productos`.`nombre` AS `producto`,`productos`.`precio` AS `precio`,`productos`.`existencia` AS `existencia` from (`proveedores` join `productos`) where `productos`.`proveedor_id` = `proveedores`.`id` */;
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
/*!50001 VIEW `view_consulta_full_join` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` left join `productos` `b` on(`b`.`proveedor_id` = `a`.`id`)) union select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`productos1` `b` left join `proveedores1` `a` on(`b`.`proveedor_id` = `a`.`id`)) */;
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
/*!50001 VIEW `view_consulta_inner_join` AS select `proveedores`.`nombre` AS `proveedor`,`proveedores`.`email` AS `email`,`productos`.`nombre` AS `producto`,`productos`.`precio` AS `precio`,`productos`.`existencia` AS `existencia` from (`proveedores` join `productos` on(`productos`.`proveedor_id` = `proveedores`.`id`)) */;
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
/*!50001 VIEW `view_consulta_left_join` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` left join `productos` `b` on(`b`.`proveedor_id` = `a`.`id`)) */;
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
/*!50001 VIEW `view_consulta_right_join` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`productos1` `b` left join `proveedores1` `a` on(`b`.`proveedor_id` = `a`.`id`)) */;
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

-- Dump completed on 2026-12-16 11:03:05
