SQL

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `bd_samuel_tienda`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE `bd_samuel_tienda`;

CREATE TABLE `categorias` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(132) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_categorias_descripcion` (`descripcion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `calificacion_valores` (
  `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(132) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_calificacion_valores_descripcion` (`descripcion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `usuarios` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `cedula` varchar(20) NOT NULL,
  `email` varchar(132) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `apellido` varchar(60) NOT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_usuarios_cedula` (`cedula`),
  UNIQUE KEY `uq_usuarios_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `roles` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) UNSIGNED NOT NULL,
  `descripcion` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_roles_usuario_descripcion` (`usuario_id`, `descripcion`),
  CONSTRAINT `fk_roles_usuario`
    FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `productos` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` varchar(132) NOT NULL,
  `precio` decimal(13,2) UNSIGNED NOT NULL,
  `existencia` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `descripcion` text NOT NULL,
  `categoria_id` int(11) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_productos_categoria` (`categoria_id`),
  KEY `idx_productos_nombre` (`nombre`),
  CONSTRAINT `fk_productos_categoria`
    FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `imagenes` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `producto_id` int(11) UNSIGNED NOT NULL,
  `archivo` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_imagenes_producto` (`producto_id`),
  CONSTRAINT `fk_imagenes_producto`
    FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `etiquetas` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `producto_id` int(11) UNSIGNED NOT NULL,
  `descripcion` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_etiquetas_producto_descripcion` (`producto_id`, `descripcion`),
  CONSTRAINT `fk_etiquetas_producto`
    FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `calificaciones` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `producto_id` int(11) UNSIGNED NOT NULL,
  `usuario_id` int(11) UNSIGNED NOT NULL,
  `calificacion_id` tinyint(3) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_calificaciones_producto_usuario` (`producto_id`, `usuario_id`),
  KEY `idx_calificaciones_usuario` (`usuario_id`),
  KEY `idx_calificaciones_valor` (`calificacion_id`),
  CONSTRAINT `fk_calificaciones_valor`
    FOREIGN KEY (`calificacion_id`) REFERENCES `calificacion_valores` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_calificaciones_producto`
    FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_calificaciones_usuario`
    FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

COMMIT;