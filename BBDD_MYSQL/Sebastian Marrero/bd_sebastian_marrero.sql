-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-12-2026 a las 11:05:19
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bd_sebastian_marrero`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnos`
--

CREATE TABLE `alumnos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumnos`
--

INSERT INTO `alumnos` (`id`, `nombre`, `apellido`) VALUES
(1, 'Veronica', 'Apolinaria'),
(2, 'Erick', 'Matos'),
(3, 'Samuel', 'Regardiz'),
(4, 'Arnaldo', 'Camacho'),
(5, 'Sebastian', 'Marrero');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnos_asignaturas`
--

CREATE TABLE `alumnos_asignaturas` (
  `alumno_id` int(11) NOT NULL,
  `asignatura_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumnos_asignaturas`
--

INSERT INTO `alumnos_asignaturas` (`alumno_id`, `asignatura_id`) VALUES
(1, 1),
(1, 2),
(2, 4),
(3, 1),
(3, 2),
(3, 3),
(3, 4),
(4, 3),
(5, 1),
(5, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignaturas`
--

CREATE TABLE `asignaturas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asignaturas`
--

INSERT INTO `asignaturas` (`id`, `nombre`) VALUES
(1, 'L?gica de programaci?n'),
(2, 'HTML'),
(3, 'JavaScript'),
(4, 'BBDD MySQL');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contactos`
--

CREATE TABLE `contactos` (
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telfcel` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contactos1`
--

CREATE TABLE `contactos1` (
  `id` int(11) NOT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `contactos1`
--

INSERT INTO `contactos1` (`id`, `nombre`, `apellido`, `telefono`, `email`, `direccion`) VALUES
(1, 'ANA', 'PEREZ', '4141234567', 'AP@GMAIL.COM', 'CHACAITO'),
(2, 'YOLANDA', 'TORTOZA', '4149876543', 'YT@GMAIL.COM', 'CATIA LA MAR'),
(3, 'LIBIA', 'COLS', '4123456789', 'LC@GMAIL.COM', 'GUARENAS'),
(4, 'NELLY', 'CONTRERAS', '4125554433', 'NC@GMAIL.COM', 'LA VEGA'),
(6, 'YOLANDA', 'TORTOZA', '4149876543', 'YT@GMAIL.COM', 'CATIA LA MAR'),
(7, 'LIBIA', 'COLS', '4123456789', 'LC@GMAIL.COM', 'GUARENAS'),
(8, 'NELLY', 'CONTRERAS', '4125554433', 'NC@GMAIL.COM', 'LA VEGA'),
(9, 'ANA', 'PEREZ', '4141234567', 'AP@GMAIL.COM', 'CHACAITO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contactos2`
--

CREATE TABLE `contactos2` (
  `id` int(11) NOT NULL,
  `cedula` varchar(10) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `contactos2`
--

INSERT INTO `contactos2` (`id`, `cedula`, `nombre`, `apellido`, `telefono`, `email`, `direccion`) VALUES
(1, 'V1234', 'ANA', 'PEREZ', '4141234567', 'AP@GMAIL.COM', 'CHACAITO'),
(2, 'V5678', 'YOLANDA', 'TORTOZA', '4149876543', 'YT@GMAIL.COM', 'CATIA LA MAR'),
(3, 'V9012', 'LIBIA', 'COLS', '4123456789', 'LC@GMAIL.COM', 'GUARENAS'),
(4, 'V3456', 'NELLY', 'CONTRERAS', '4125554433', 'NC@GMAIL.COM', 'LA VEGA'),
(6, 'V2234', 'SUSANA', 'GASTON', '4149234567', 'SG@GMAIL.COM', 'SAN LUIS'),
(7, 'v19012', 'ana', 'vazquez', '4144577854', 'avasquez@gmail.com', 'santa fe');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contactos3`
--

CREATE TABLE `contactos3` (
  `id` int(11) NOT NULL,
  `documento_ced` char(1) DEFAULT NULL,
  `numero_ced` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `contactos3`
--

INSERT INTO `contactos3` (`id`, `documento_ced`, `numero_ced`, `nombre`, `apellido`, `telefono`, `email`, `direccion`) VALUES
(1, 'V', 1234, 'YOLANDA', 'TORTOZA', '04141234567', 'YT@GMAIL.COM', 'CATIA LA MAR'),
(2, 'V', 8907, 'RAFAEL', 'MATOS', '04141234568', 'RM@GMAIL.COM', 'VALLE ABAJO'),
(3, 'V', 7861, 'CAROLINA', 'PARRA', '04141234565', 'CP@GMAIL.COM', 'LOS SIMBOLOS'),
(4, 'V', 7651, 'JESUS', 'PEREZ', '04141234565', 'JESUSP@GMAIL.COM', 'LOS SIMBOLOS');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `proveedor_id` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `existencia` int(11) DEFAULT NULL,
  `precio` decimal(13,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `proveedor_id`, `nombre`, `existencia`, `precio`) VALUES
(1, 1, 'NEVERA', 6, 550.75),
(2, 1, 'COCINA', 12, 320.50),
(3, 1, 'LAVADORA', 3, 800.25),
(4, 1, 'SECADORA', 4, 500.00),
(5, 2, 'AIRE ACONDICIONADO', 9, 450.50),
(6, 2, 'LAVADORA', 8, 780.00),
(7, 2, 'NEVERA', 3, 700.00),
(8, 2, 'COCINA', 8, 420.50),
(9, 3, 'HORNO ELECTRICO', 6, 490.50),
(10, 3, 'HORNO A GAS', 3, 300.75),
(11, 3, 'MICROONDAS', 6, 200.75),
(12, 3, 'AIRE ACONDICIONADO', 6, 600.00),
(13, 4, 'LAVADORA/SECADORA', 3, 1500.00),
(14, 4, 'COCINA ELECTRICA', 12, 370.00),
(15, 4, 'NEVERA', 8, 450.00),
(16, 4, 'MICROONDAS', 12, 320.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos1`
--

CREATE TABLE `productos1` (
  `id` int(11) NOT NULL,
  `proveedor_id` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `existencia` int(11) DEFAULT NULL,
  `precio` decimal(13,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos1`
--

INSERT INTO `productos1` (`id`, `proveedor_id`, `nombre`, `existencia`, `precio`) VALUES
(1, 1, 'NEVERA', 6, 550.75),
(2, 1, 'COCINA', 12, 320.50),
(3, 1, 'LAVADORA', 3, 800.25),
(4, 1, 'SECADORA', 4, 500.00),
(5, 2, 'AIRE ACONDICIONADO', 9, 450.50),
(6, 2, 'LAVADORA', 8, 780.00),
(7, 2, 'NEVERA', 3, 700.00),
(8, 2, 'COCINA', 8, 420.50),
(9, 3, 'HORNO ELECTRICO', 6, 490.50),
(10, 3, 'HORNO A GAS', 3, 300.75),
(11, 3, 'MICROONDAS', 6, 200.75),
(12, 3, 'AIRE ACONDICIONADO', 6, 600.00),
(13, 4, 'LAVADORA/SECADORA', 3, 1500.00),
(14, 4, 'COCINA ELECTRICA', 12, 370.00),
(15, 4, 'NEVERA', 8, 450.00),
(16, 4, 'MICROONDAS', 12, 320.00),
(17, 1, 'NEVERA', 6, 550.75),
(18, 1, 'COCINA', 12, 320.50),
(19, 1, 'LAVADORA', 3, 800.25),
(20, 1, 'SECADORA', 4, 500.00),
(21, 2, 'AIRE ACONDICIONADO', 9, 450.50),
(22, 2, 'LAVADORA', 8, 780.00),
(23, 2, 'NEVERA', 3, 700.00),
(24, 2, 'COCINA', 8, 420.50),
(25, 3, 'HORNO ELECTRICO', 6, 490.50),
(26, 3, 'HORNO A GAS', 3, 300.75),
(27, 3, 'MICROONDAS', 6, 200.75),
(28, 3, 'AIRE ACONDICIONADO', 6, 600.00),
(29, 4, 'LAVADORA/SECADORA', 3, 1500.00),
(30, 4, 'COCINA ELECTRICA', 12, 370.00),
(31, 4, 'NEVERA', 8, 450.00),
(32, 4, 'MICROONDAS', 12, 320.00),
(33, 104, 'LAVADORA/SECADORA', 31, 2500.00),
(34, 104, 'COCINA ELECTRICA', 14, 670.00),
(35, 104, 'NEVERA', 32, 550.00),
(36, 104, 'MICROONDAS', 42, 370.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id`, `nombre`, `direccion`, `telefono`, `email`) VALUES
(1, 'General Electric', 'Av. Lecuna', '02127786543', 'GeneralE@gmail.com'),
(2, 'Whirpool', 'Av. Fco. de Miranda', '02126815642', 'Whirpool1@gmail.com'),
(3, 'Condesa', 'Av. San Martin', '02124587216', 'condesainfo@gmail.com'),
(4, 'Hyundai', 'Av. Romulo Gallegos', '02126694527', 'hyundaicar@gmail.com'),
(5, 'MABE', 'Av. PRESIDENTE MEDINA', '02127733333', 'INFO@MABE.com'),
(6, 'LG', 'Av. FCO DE MIRABN', '02126222222', 'INFO@LG.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores1`
--

CREATE TABLE `proveedores1` (
  `id` int(11) NOT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedores1`
--

INSERT INTO `proveedores1` (`id`, `nombre`, `direccion`, `telefono`, `email`) VALUES
(1, 'General Electric', 'Av. Lecuna', '02127786543', 'GeneralE@gmail.com'),
(2, 'Whirpool', 'Av. Fco. de Miranda', '02126815642', 'Whirpool1@gmail.com'),
(3, 'Condesa', 'Av. San Martin', '02124587216', 'condesainfo@gmail.com'),
(4, 'MABE', 'Av. PRESIDENTE MEDINA', '02127733333', 'INFO@MABE.com'),
(5, 'LG', 'Av. FCO DE MIRABN', '02126222222', 'INFO@LG.com'),
(6, 'Hyundai', 'Av. Romulo Gallegos', '02126694527', 'hyundaicar@gmail.com');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `view_alumnos_asignaturas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `view_alumnos_asignaturas` (
`apellido` varchar(80)
,`nombre` varchar(80)
,`asignatura` varchar(80)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `view_consulta`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `view_consulta` (
`proveedor` varchar(80)
,`email` varchar(80)
,`producto` varchar(80)
,`precio` decimal(13,2)
,`existencia` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `view_consulta_full_join`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `view_consulta_full_join` (
`proveedor` varchar(80)
,`email` varchar(80)
,`producto` varchar(80)
,`precio` decimal(13,2)
,`existencia` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `view_consulta_inner_join`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `view_consulta_inner_join` (
`proveedor` varchar(80)
,`email` varchar(80)
,`producto` varchar(80)
,`precio` decimal(13,2)
,`existencia` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `view_consulta_left_join`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `view_consulta_left_join` (
`proveedor` varchar(80)
,`email` varchar(80)
,`producto` varchar(80)
,`precio` decimal(13,2)
,`existencia` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `view_consulta_right_join`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `view_consulta_right_join` (
`proveedor` varchar(80)
,`email` varchar(80)
,`producto` varchar(80)
,`precio` decimal(13,2)
,`existencia` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `view_resumen`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `view_resumen` (
`proveedor` varchar(80)
,`existencia` decimal(32,0)
,`precio_max` decimal(13,2)
,`precio_min` decimal(13,2)
,`precio_promedio` decimal(14,2)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `view_alumnos_asignaturas`
--
DROP TABLE IF EXISTS `view_alumnos_asignaturas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_alumnos_asignaturas`  AS SELECT `a`.`apellido` AS `apellido`, `a`.`nombre` AS `nombre`, `b`.`nombre` AS `asignatura` FROM ((`alumnos` `a` join `asignaturas` `b`) join `alumnos_asignaturas` `c`) WHERE `c`.`alumno_id` = `a`.`id` AND `c`.`asignatura_id` = `b`.`id` ORDER BY `a`.`apellido` ASC, `a`.`nombre` ASC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `view_consulta`
--
DROP TABLE IF EXISTS `view_consulta`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_consulta`  AS SELECT `a`.`nombre` AS `proveedor`, `a`.`email` AS `email`, `b`.`nombre` AS `producto`, `b`.`precio` AS `precio`, `b`.`existencia` AS `existencia` FROM (`proveedores` `a` join `productos` `b`) WHERE `b`.`proveedor_id` = `a`.`id` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `view_consulta_full_join`
--
DROP TABLE IF EXISTS `view_consulta_full_join`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_consulta_full_join`  AS SELECT `a`.`nombre` AS `proveedor`, `a`.`email` AS `email`, `b`.`nombre` AS `producto`, `b`.`precio` AS `precio`, `b`.`existencia` AS `existencia` FROM (`proveedores` `a` left join `productos` `b` on(`b`.`proveedor_id` = `a`.`id`))union select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`productos1` `b` left join `proveedores1` `a` on(`b`.`proveedor_id` = `a`.`id`))  ;

-- --------------------------------------------------------

--
-- Estructura para la vista `view_consulta_inner_join`
--
DROP TABLE IF EXISTS `view_consulta_inner_join`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_consulta_inner_join`  AS SELECT `a`.`nombre` AS `proveedor`, `a`.`email` AS `email`, `b`.`nombre` AS `producto`, `b`.`precio` AS `precio`, `b`.`existencia` AS `existencia` FROM (`proveedores` `a` join `productos` `b` on(`b`.`proveedor_id` = `a`.`id`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `view_consulta_left_join`
--
DROP TABLE IF EXISTS `view_consulta_left_join`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_consulta_left_join`  AS SELECT `a`.`nombre` AS `proveedor`, `a`.`email` AS `email`, `b`.`nombre` AS `producto`, `b`.`precio` AS `precio`, `b`.`existencia` AS `existencia` FROM (`proveedores` `a` left join `productos` `b` on(`b`.`proveedor_id` = `a`.`id`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `view_consulta_right_join`
--
DROP TABLE IF EXISTS `view_consulta_right_join`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_consulta_right_join`  AS SELECT `a`.`nombre` AS `proveedor`, `a`.`email` AS `email`, `b`.`nombre` AS `producto`, `b`.`precio` AS `precio`, `b`.`existencia` AS `existencia` FROM (`productos` `b` left join `proveedores` `a` on(`b`.`proveedor_id` = `a`.`id`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `view_resumen`
--
DROP TABLE IF EXISTS `view_resumen`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_resumen`  AS SELECT `view_consulta`.`proveedor` AS `proveedor`, sum(`view_consulta`.`existencia`) AS `existencia`, max(`view_consulta`.`precio`) AS `precio_max`, min(`view_consulta`.`precio`) AS `precio_min`, round(avg(`view_consulta`.`precio`),2) AS `precio_promedio` FROM `view_consulta` GROUP BY `view_consulta`.`proveedor` ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `alumnos_asignaturas`
--
ALTER TABLE `alumnos_asignaturas`
  ADD PRIMARY KEY (`alumno_id`,`asignatura_id`),
  ADD KEY `asignatura_id` (`asignatura_id`);

--
-- Indices de la tabla `asignaturas`
--
ALTER TABLE `asignaturas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `contactos1`
--
ALTER TABLE `contactos1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `contactos2`
--
ALTER TABLE `contactos2`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cedula` (`cedula`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `contactos3`
--
ALTER TABLE `contactos3`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `documento_ced` (`documento_ced`,`numero_ced`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `proveedor_id` (`proveedor_id`);

--
-- Indices de la tabla `productos1`
--
ALTER TABLE `productos1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `proveedores1`
--
ALTER TABLE `proveedores1`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `asignaturas`
--
ALTER TABLE `asignaturas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `contactos1`
--
ALTER TABLE `contactos1`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `contactos2`
--
ALTER TABLE `contactos2`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `contactos3`
--
ALTER TABLE `contactos3`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `productos1`
--
ALTER TABLE `productos1`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `proveedores1`
--
ALTER TABLE `proveedores1`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alumnos_asignaturas`
--
ALTER TABLE `alumnos_asignaturas`
  ADD CONSTRAINT `alumnos_asignaturas_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `alumnos` (`id`),
  ADD CONSTRAINT `alumnos_asignaturas_ibfk_2` FOREIGN KEY (`asignatura_id`) REFERENCES `asignaturas` (`id`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
