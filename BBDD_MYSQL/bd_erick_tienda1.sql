-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-12-2026 a las 12:13:13
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bd_erick_tienda1`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificaciones`
--

CREATE TABLE `calificaciones` (
  `id` int(10) UNSIGNED NOT NULL,
  `producto_id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `calificacion_id` tinyint(3) UNSIGNED NOT NULL,
  `comentario` text DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `calificaciones`
--

INSERT INTO `calificaciones` (`id`, `producto_id`, `usuario_id`, `calificacion_id`, `comentario`, `creado_en`) VALUES
(1, 1, 3, 5, 'Excelente autonomía y sonido limpio.', '2026-12-18 10:25:59'),
(2, 1, 4, 4, 'Muy cómodos, aunque la caja llegó algo golpeada.', '2026-12-18 10:25:59'),
(3, 3, 3, 5, 'No gotea y mantiene el café caliente toda la mañana.', '2026-12-18 10:25:59'),
(4, 5, 4, 4, 'Buena tela para el precio.', '2026-12-18 10:25:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificacion_valores`
--

CREATE TABLE `calificacion_valores` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `valor` tinyint(3) UNSIGNED NOT NULL,
  `descripcion` varchar(132) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `calificacion_valores`
--

INSERT INTO `calificacion_valores` (`id`, `valor`, `descripcion`) VALUES
(1, 1, 'Muy mala'),
(2, 2, 'Mala'),
(3, 3, 'Regular'),
(4, 4, 'Buena'),
(5, 5, 'Excelente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`, `descripcion`, `creado_en`) VALUES
(1, 'Electrónica', 'Dispositivos, cables y accesorios electrónicos', '2026-12-18 10:25:59'),
(2, 'Hogar', 'Artículos de cocina, organización y limpieza', '2026-12-18 10:25:59'),
(3, 'Oficina', 'Escritorio, papelería y ergonomía', '2026-12-18 10:25:59'),
(4, 'Moda', 'Ropa casual y calzado', '2026-12-18 10:25:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `etiquetas`
--

CREATE TABLE `etiquetas` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `etiquetas`
--

INSERT INTO `etiquetas` (`id`, `nombre`) VALUES
(3, 'destacado'),
(5, 'ecológico'),
(4, 'inalámbrico'),
(1, 'nuevo'),
(2, 'oferta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `imagenes`
--

CREATE TABLE `imagenes` (
  `id` int(10) UNSIGNED NOT NULL,
  `producto_id` int(10) UNSIGNED NOT NULL,
  `archivo` varchar(512) NOT NULL,
  `es_principal` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `imagenes`
--

INSERT INTO `imagenes` (`id`, `producto_id`, `archivo`, `es_principal`) VALUES
(1, 1, '/uploads/productos/audifonos-pro-1.webp', 1),
(2, 1, '/uploads/productos/audifonos-pro-2.webp', 0),
(3, 2, '/uploads/productos/mouse-ergo-1.webp', 1),
(4, 3, '/uploads/productos/termo-1l-1.webp', 1),
(5, 4, '/uploads/productos/soporte-laptop-1.webp', 1),
(6, 5, '/uploads/productos/franela-organica-1.webp', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(10) UNSIGNED NOT NULL,
  `categoria_id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(132) NOT NULL,
  `descripcion` text NOT NULL,
  `precio` decimal(13,2) UNSIGNED NOT NULL,
  `existencia` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `categoria_id`, `nombre`, `descripcion`, `precio`, `existencia`, `creado_en`, `actualizado_en`) VALUES
(1, 1, 'Audífonos Bluetooth Pro', 'Cancelación pasiva de ruido y estuche de carga USB-C', 49.99, 35, '2026-12-18 10:25:59', '2026-12-18 10:25:59'),
(2, 1, 'Mouse Inalámbrico Ergonómico', 'Sensor de 1600 DPI y batería de larga duración', 24.50, 60, '2026-12-18 10:25:59', '2026-12-18 10:25:59'),
(3, 2, 'Termo Acero Inoxidable 1L', 'Conserva temperatura hasta 24 horas, libre de BPA', 18.00, 45, '2026-12-18 10:25:59', '2026-12-18 10:25:59'),
(4, 3, 'Soporte Metálico para Laptop', 'Elevación ajustable en 6 niveles con ventilación', 32.00, 20, '2026-12-18 10:25:59', '2026-12-18 10:25:59'),
(5, 4, 'Franela Algodón Orgánico', 'Corte clásico unisex, tejido transpirable', 15.75, 80, '2026-12-18 10:25:59', '2026-12-18 10:25:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto_etiquetas`
--

CREATE TABLE `producto_etiquetas` (
  `producto_id` int(10) UNSIGNED NOT NULL,
  `etiqueta_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `producto_etiquetas`
--

INSERT INTO `producto_etiquetas` (`producto_id`, `etiqueta_id`) VALUES
(1, 1),
(1, 3),
(1, 4),
(2, 2),
(2, 4),
(3, 3),
(3, 5),
(4, 1),
(5, 2),
(5, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `nombre`) VALUES
(1, 'admin'),
(3, 'cliente'),
(2, 'vendedor');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(10) UNSIGNED NOT NULL,
  `cedula` varchar(20) NOT NULL,
  `email` varchar(132) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `apellido` varchar(80) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `cedula`, `email`, `password_hash`, `nombre`, `apellido`, `activo`, `creado_en`) VALUES
(1, 'V-18452109', 'erick.admin@tienda.local', '$2y$10$EjemploHashAdminNoUsarEnProd0000000000000000000000000', 'Erick', 'Mendoza', 1, '2026-12-18 10:25:59'),
(2, 'V-21983412', 'ana.ventas@tienda.local', '$2y$10$EjemploHashVentasNoUsarEnProd000000000000000000000000', 'Ana', 'Rojas', 1, '2026-12-18 10:25:59'),
(3, 'V-25610944', 'carlos.perez@correo.com', '$2y$10$EjemploHashCli1NoUsarEnProd0000000000000000000000000', 'Carlos', 'Pérez', 1, '2026-12-18 10:25:59'),
(4, 'V-27331890', 'maria.gomez@correo.com', '$2y$10$EjemploHashCli2NoUsarEnProd0000000000000000000000000', 'María', 'Gómez', 1, '2026-12-18 10:25:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_roles`
--

CREATE TABLE `usuario_roles` (
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `rol_id` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `usuario_roles`
--

INSERT INTO `usuario_roles` (`usuario_id`, `rol_id`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 3);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_calif_producto_usuario` (`producto_id`,`usuario_id`),
  ADD KEY `idx_calif_usuario` (`usuario_id`),
  ADD KEY `idx_calif_valor` (`calificacion_id`);

--
-- Indices de la tabla `calificacion_valores`
--
ALTER TABLE `calificacion_valores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_calificacion_valor` (`valor`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_categorias_nombre` (`nombre`);

--
-- Indices de la tabla `etiquetas`
--
ALTER TABLE `etiquetas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_etiquetas_nombre` (`nombre`);

--
-- Indices de la tabla `imagenes`
--
ALTER TABLE `imagenes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_imagenes_producto` (`producto_id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_productos_categoria` (`categoria_id`),
  ADD KEY `idx_productos_nombre` (`nombre`);

--
-- Indices de la tabla `producto_etiquetas`
--
ALTER TABLE `producto_etiquetas`
  ADD PRIMARY KEY (`producto_id`,`etiqueta_id`),
  ADD KEY `idx_pe_etiqueta` (`etiqueta_id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_roles_nombre` (`nombre`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_usuarios_cedula` (`cedula`),
  ADD UNIQUE KEY `uq_usuarios_email` (`email`);

--
-- Indices de la tabla `usuario_roles`
--
ALTER TABLE `usuario_roles`
  ADD PRIMARY KEY (`usuario_id`,`rol_id`),
  ADD KEY `idx_usuario_roles_rol` (`rol_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `calificacion_valores`
--
ALTER TABLE `calificacion_valores`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `etiquetas`
--
ALTER TABLE `etiquetas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `imagenes`
--
ALTER TABLE `imagenes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  ADD CONSTRAINT `fk_calif_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_calif_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_calif_valor` FOREIGN KEY (`calificacion_id`) REFERENCES `calificacion_valores` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `imagenes`
--
ALTER TABLE `imagenes`
  ADD CONSTRAINT `fk_imagenes_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_productos_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `producto_etiquetas`
--
ALTER TABLE `producto_etiquetas`
  ADD CONSTRAINT `fk_pe_etiqueta` FOREIGN KEY (`etiqueta_id`) REFERENCES `etiquetas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pe_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `usuario_roles`
--
ALTER TABLE `usuario_roles`
  ADD CONSTRAINT `fk_ur_rol` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ur_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
