-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-12-2026 a las 12:14:12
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
-- Base de datos: `bd_samuel_tienda1`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificaciones`
--

CREATE TABLE `calificaciones` (
  `id` int(11) UNSIGNED NOT NULL,
  `producto_id` int(11) UNSIGNED NOT NULL,
  `usuario_id` int(11) UNSIGNED NOT NULL,
  `calificacion_id` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `calificaciones`
--

INSERT INTO `calificaciones` (`id`, `producto_id`, `usuario_id`, `calificacion_id`) VALUES
(1, 1, 2, 5),
(2, 1, 3, 4),
(3, 2, 2, 4),
(4, 3, 5, 5),
(5, 4, 3, 3),
(6, 5, 4, 5),
(7, 6, 2, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificacion_valores`
--

CREATE TABLE `calificacion_valores` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `descripcion` varchar(132) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `calificacion_valores`
--

INSERT INTO `calificacion_valores` (`id`, `descripcion`) VALUES
(4, 'Bueno'),
(5, 'Excelente'),
(2, 'Malo'),
(1, 'Muy malo'),
(3, 'Regular');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) UNSIGNED NOT NULL,
  `descripcion` varchar(132) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `descripcion`) VALUES
(4, 'Deportes'),
(1, 'Electrónica'),
(2, 'Hogar y Cocina'),
(5, 'Oficina'),
(3, 'Ropa y Accesorios');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `etiquetas`
--

CREATE TABLE `etiquetas` (
  `id` int(11) UNSIGNED NOT NULL,
  `producto_id` int(11) UNSIGNED NOT NULL,
  `descripcion` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `etiquetas`
--

INSERT INTO `etiquetas` (`id`, `producto_id`, `descripcion`) VALUES
(1, 1, 'bluetooth'),
(2, 1, 'cancelacion-ruido'),
(3, 2, 'gaming'),
(4, 2, 'mecanico'),
(5, 3, 'cocina-saludable'),
(6, 4, 'basicos'),
(7, 5, 'hidratacion'),
(8, 6, 'home-office');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `imagenes`
--

CREATE TABLE `imagenes` (
  `id` int(11) UNSIGNED NOT NULL,
  `producto_id` int(11) UNSIGNED NOT NULL,
  `archivo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `imagenes`
--

INSERT INTO `imagenes` (`id`, `producto_id`, `archivo`) VALUES
(1, 1, 'img/productos/auriculares-anc-front.webp'),
(2, 1, 'img/productos/auriculares-anc-estuche.webp'),
(3, 2, 'img/productos/teclado-65-principal.webp'),
(4, 3, 'img/productos/airfryer-55l.webp'),
(5, 4, 'img/productos/camiseta-organica-negra.webp'),
(6, 5, 'img/productos/botella-termica-1l.webp'),
(7, 6, 'img/productos/lampara-led-escritorio.webp');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) UNSIGNED NOT NULL,
  `nombre` varchar(132) NOT NULL,
  `precio` decimal(13,2) UNSIGNED NOT NULL,
  `existencia` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `descripcion` text NOT NULL,
  `categoria_id` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `precio`, `existencia`, `descripcion`, `categoria_id`) VALUES
(1, 'Auriculares Inalámbricos ANC', 89.99, 25, 'Auriculares over-ear con cancelación activa de ruido y 30h de batería.', 1),
(2, 'Teclado Mecánico Compacto', 64.50, 18, 'Teclado 65% con switches táctiles y retroiluminación LED.', 1),
(3, 'Freidora de Aire 5.5L', 115.00, 12, 'Freidora sin aceite con panel digital y 8 programas predefinidos.', 2),
(4, 'Camiseta Algodón Orgánico', 19.90, 60, 'Camiseta unisex de corte clásico, 100% algodón orgánico.', 3),
(5, 'Botella Térmica Acero 1L', 24.00, 40, 'Mantiene bebidas frías por 24h y calientes por 12h.', 4),
(6, 'Lámpara Escritorio LED', 32.75, 30, 'Luz regulable con brazo articulado y puerto de carga USB.', 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` int(11) UNSIGNED NOT NULL,
  `usuario_id` int(11) UNSIGNED NOT NULL,
  `descripcion` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `usuario_id`, `descripcion`) VALUES
(1, 1, 'ADMIN'),
(2, 2, 'CLIENTE'),
(3, 3, 'CLIENTE'),
(4, 4, 'GESTOR_INVENTARIO'),
(5, 5, 'CLIENTE');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) UNSIGNED NOT NULL,
  `cedula` varchar(20) NOT NULL,
  `email` varchar(132) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `apellido` varchar(60) NOT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `cedula`, `email`, `nombre`, `apellido`, `creado_en`) VALUES
(1, 'V-18452910', 'samuel.mendoza@ejemplo.com', 'Samuel', 'Mendoza', '2026-12-18 10:28:43'),
(2, 'V-21904312', 'valentina.rojas@ejemplo.com', 'Valentina', 'Rojas', '2026-12-18 10:28:43'),
(3, 'V-15783421', 'andres.gutierrez@ejemplo.com', 'Andrés', 'Gutiérrez', '2026-12-18 10:28:43'),
(4, 'V-24611890', 'camila.herrera@ejemplo.com', 'Camila', 'Herrera', '2026-12-18 10:28:43'),
(5, 'V-19330567', 'diego.silva@ejemplo.com', 'Diego', 'Silva', '2026-12-18 10:28:43');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_calificaciones_producto_usuario` (`producto_id`,`usuario_id`),
  ADD KEY `idx_calificaciones_usuario` (`usuario_id`),
  ADD KEY `idx_calificaciones_valor` (`calificacion_id`);

--
-- Indices de la tabla `calificacion_valores`
--
ALTER TABLE `calificacion_valores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_calificacion_valores_descripcion` (`descripcion`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_categorias_descripcion` (`descripcion`);

--
-- Indices de la tabla `etiquetas`
--
ALTER TABLE `etiquetas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_etiquetas_producto_descripcion` (`producto_id`,`descripcion`);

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
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_roles_usuario_descripcion` (`usuario_id`,`descripcion`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_usuarios_cedula` (`cedula`),
  ADD UNIQUE KEY `uq_usuarios_email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `calificacion_valores`
--
ALTER TABLE `calificacion_valores`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `etiquetas`
--
ALTER TABLE `etiquetas`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `imagenes`
--
ALTER TABLE `imagenes`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  ADD CONSTRAINT `fk_calificaciones_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_calificaciones_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_calificaciones_valor` FOREIGN KEY (`calificacion_id`) REFERENCES `calificacion_valores` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `etiquetas`
--
ALTER TABLE `etiquetas`
  ADD CONSTRAINT `fk_etiquetas_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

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
-- Filtros para la tabla `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `fk_roles_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
