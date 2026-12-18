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
INSERT INTO `alumnos` VALUES (1,'VERONICA','APOLINAR'),(2,'ERICK','MATOS'),(3,'SAMUEL','REGARDIZ'),(4,'ARNALDO','CAMACHO'),(5,'SEBATIAN','MARRERO');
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
  CONSTRAINT `alumnos_asignaturas_ibfk_1` FOREIGN KEY (`asignatura_id`) REFERENCES `asignaturas` (`id`)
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignaturas`
--

LOCK TABLES `asignaturas` WRITE;
/*!40000 ALTER TABLE `asignaturas` DISABLE KEYS */;
INSERT INTO `asignaturas` VALUES (1,'L?GICA DE PROGRAMACI?N'),(2,'HTML'),(3,'JAVASCRIPT'),(4,'BBDD MYSQL');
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
  `telefcel` varchar(40) DEFAULT NULL,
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
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos1`
--

LOCK TABLES `contactos1` WRITE;
/*!40000 ALTER TABLE `contactos1` DISABLE KEYS */;
INSERT INTO `contactos1` VALUES (1,'yole','NEREZ','42453356','AsaP@GMAIL.COM','CHACAITO'),(2,'nole','JEREZ','42433556','AkaP@GMAIL.COM','CHACAO'),(3,'kore','MEREZ','42456895','AsrwaP@GMAIL.COM','LIMA');
/*!40000 ALTER TABLE `contactos1` ENABLE KEYS */;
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
INSERT INTO `contactos3` VALUES (1,'V',20448234,'ANA','PEREZ','4141234567','AP@GMAIL.COM','CHACAITO'),(2,'V',20448674,'YOLANDA','TORTOZA','4141236751','YT@GMAIL.COM','CATIA LA MAR'),(3,'V',33440234,'LIBIA','COLS','4149646751','LC@GMAIL.COM','GUARENAS'),(4,'V',6812234,'NELLY','CONTRERAS','4141837751','NC@GMAIL.COM','LA VEGA');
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
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,1,'NEVERA',6,550.75),(2,1,'COCINA',12,320.50),(3,1,'LAVADORA',3,800.25),(4,1,'SECADORA',4,500.00),(5,2,'AIRE ACONDICIONADO',9,450.50),(6,2,'LAVADORA',8,780.00),(7,2,'NEVERA',3,700.00),(8,2,'COCINA',8,420.50),(9,3,'HORNO ELECTRICO',6,490.50),(10,3,'HORNO A GAS',3,300.75),(11,3,'MICRONDAS',6,200.75),(12,3,'AIRE ACONDICIONADO',6,600.00),(13,4,'LAVADORA/SECADORA',3,1500.00),(14,4,'COCINA ELECTRICA',12,370.00),(15,4,'NEVERA',8,450.00),(16,4,'MICRONDAS',12,320.00);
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
INSERT INTO `productos1` VALUES (1,1,'NEVERA',6,550.75),(2,1,'COCINA',12,320.50),(3,1,'LAVADORA',3,800.25),(4,1,'SECADORA',4,500.00),(5,2,'AIRE ACONDICIONADO',9,450.50),(6,2,'LAVADORA',8,780.00),(7,2,'NEVERA',3,700.00),(8,2,'COCINA',8,420.50),(9,3,'HORNO ELECTRICO',6,490.50),(10,3,'HORNO A GAS',3,300.75),(11,3,'MICRONDAS',6,200.75),(12,3,'AIRE ACONDICIONADO',6,600.00),(13,4,'LAVADORA/SECADORA',3,1500.00),(14,4,'COCINA ELECTRICA',12,370.00),(15,4,'NEVERA',8,450.00),(16,4,'MICRONDAS',12,320.00),(17,104,'LAVADORA/SECADORA',12,1550.00),(18,104,'COCINA ELECTRICA',24,470.00),(19,104,'NEVERA',16,550.00),(20,104,'MICRONDAS',24,370.00);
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
INSERT INTO `proveedores` VALUES (1,'GENERAL ELECTRIC','AV. LECUNA','+582125432190','info@generalelectric.com'),(2,'WHIRPOOL','AV. FCO. DE MIRANDA','+582129876543','info@whirpool.com'),(3,'CONDESA','AV. SAN MARTIN','+582124329078','info@condesa.com'),(4,'HYUNDAI','AV. ROMULO GALLEGOS','+582122345678','info@hyundai.com'),(11,'MABE','AV. PRESIDENTE MEDINA','+582125431212','info@mabe.com'),(12,'LG','AV. VICTORIA','+582126431212','info@lg.com');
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
INSERT INTO `proveedores1` VALUES (1,'GENERAL ELECTRIC','AV. LECUNA','+582125432190','info@generalelectric.com'),(2,'WHIRPOOL','AV. FCO. DE MIRANDA','+582129876543','info@whirpool.com'),(3,'CONDESA','AV. SAN MARTIN','+582124329078','info@condesa.com'),(4,'HYUNDAI','AV. ROMULO GALLEGOS','+582122345678','info@hyundai.com'),(5,'MABE','AV. PRESIDENTE MEDINA','+582125431212','info@mabe.com'),(6,'LG','AV. VICTORIA','+582126431212','info@lg.com');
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
