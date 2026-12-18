SET NAMES utf8mb4;
SET time_zone = '+00:00';
START TRANSACTION;

CREATE TABLE IF NOT EXISTS `categorias` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_categorias_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `productos` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `categoria_id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(132) NOT NULL,
  `descripcion` text NOT NULL,
  `precio` decimal(13,2) UNSIGNED NOT NULL,
  `existencia` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_productos_categoria` (`categoria_id`),
  KEY `idx_productos_nombre` (`nombre`),
  CONSTRAINT `fk_productos_categoria`
    FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_productos_precio` CHECK (`precio` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `imagenes` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `producto_id` int(10) UNSIGNED NOT NULL,
  `archivo` varchar(512) NOT NULL,
  `es_principal` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_imagenes_producto` (`producto_id`),
  CONSTRAINT `fk_imagenes_producto`
    FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `cedula` varchar(20) NOT NULL,
  `email` varchar(132) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `apellido` varchar(80) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_usuarios_cedula` (`cedula`),
  UNIQUE KEY `uq_usuarios_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `roles` (
  `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_roles_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `usuario_roles` (
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `rol_id` tinyint(3) UNSIGNED NOT NULL,
  PRIMARY KEY (`usuario_id`, `rol_id`),
  KEY `idx_usuario_roles_rol` (`rol_id`),
  CONSTRAINT `fk_ur_usuario`
    FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ur_rol`
    FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `calificacion_valores` (
  `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT,
  `valor` tinyint(3) UNSIGNED NOT NULL,
  `descripcion` varchar(132) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_calificacion_valor` (`valor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `calificaciones` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `producto_id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `calificacion_id` tinyint(3) UNSIGNED NOT NULL,
  `comentario` text DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_calif_producto_usuario` (`producto_id`, `usuario_id`),
  KEY `idx_calif_usuario` (`usuario_id`),
  KEY `idx_calif_valor` (`calificacion_id`),
  CONSTRAINT `fk_calif_producto`
    FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_calif_usuario`
    FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_calif_valor`
    FOREIGN KEY (`calificacion_id`) REFERENCES `calificacion_valores` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `etiquetas` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_etiquetas_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS `producto_etiquetas` (
  `producto_id` int(10) UNSIGNED NOT NULL,
  `etiqueta_id` int(10) UNSIGNED NOT NULL,
  PRIMARY KEY (`producto_id`, `etiqueta_id`),
  KEY `idx_pe_etiqueta` (`etiqueta_id`),
  CONSTRAINT `fk_pe_producto`
    FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pe_etiqueta`
    FOREIGN KEY (`etiqueta_id`) REFERENCES `etiquetas` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

COMMIT;


--SCRIPT DE CARGA DE DATOS GENERADOS POR GEMINIS

SET NAMES utf8mb4;
SET time_zone = '+00:00';
START TRANSACTION;

-- 1. Catálogo de roles
INSERT INTO `roles` (`id`, `nombre`) VALUES
  (1, 'admin'),
  (2, 'vendedor'),
  (3, 'cliente');

-- 2. Valores de calificación (1 a 5)
INSERT INTO `calificacion_valores` (`id`, `valor`, `descripcion`) VALUES
  (1, 1, 'Muy mala'),
  (2, 2, 'Mala'),
  (3, 3, 'Regular'),
  (4, 4, 'Buena'),
  (5, 5, 'Excelente');

-- 3. Categorías
INSERT INTO `categorias` (`id`, `nombre`, `descripcion`) VALUES
  (1, 'Electrónica', 'Dispositivos, cables y accesorios electrónicos'),
  (2, 'Hogar', 'Artículos de cocina, organización y limpieza'),
  (3, 'Oficina', 'Escritorio, papelería y ergonomía'),
  (4, 'Moda', 'Ropa casual y calzado');

-- 4. Etiquetas reutilizables
INSERT INTO `etiquetas` (`id`, `nombre`) VALUES
  (1, 'nuevo'),
  (2, 'oferta'),
  (3, 'destacado'),
  (4, 'inalámbrico'),
  (5, 'ecológico');

-- 5. Usuarios (hashes de ejemplo; en producción usa password_hash() con Argon2id o bcrypt)
INSERT INTO `usuarios` (`id`, `cedula`, `email`, `password_hash`, `nombre`, `apellido`, `activo`) VALUES
  (1, 'V-18452109', 'erick.admin@tienda.local', '$2y$10$EjemploHashAdminNoUsarEnProd0000000000000000000000000', 'Erick', 'Mendoza', 1),
  (2, 'V-21983412', 'ana.ventas@tienda.local', '$2y$10$EjemploHashVentasNoUsarEnProd000000000000000000000000', 'Ana', 'Rojas', 1),
  (3, 'V-25610944', 'carlos.perez@correo.com', '$2y$10$EjemploHashCli1NoUsarEnProd0000000000000000000000000', 'Carlos', 'Pérez', 1),
  (4, 'V-27331890', 'maria.gomez@correo.com', '$2y$10$EjemploHashCli2NoUsarEnProd0000000000000000000000000', 'María', 'Gómez', 1);

-- 6. Asignación usuario-rol
INSERT INTO `usuario_roles` (`usuario_id`, `rol_id`) VALUES
  (1, 1),
  (2, 2),
  (3, 3),
  (4, 3);

-- 7. Productos
INSERT INTO `productos` (`id`, `categoria_id`, `nombre`, `descripcion`, `precio`, `existencia`) VALUES
  (1, 1, 'Audífonos Bluetooth Pro', 'Cancelación pasiva de ruido y estuche de carga USB-C', 49.99, 35),
  (2, 1, 'Mouse Inalámbrico Ergonómico', 'Sensor de 1600 DPI y batería de larga duración', 24.50, 60),
  (3, 2, 'Termo Acero Inoxidable 1L', 'Conserva temperatura hasta 24 horas, libre de BPA', 18.00, 45),
  (4, 3, 'Soporte Metálico para Laptop', 'Elevación ajustable en 6 niveles con ventilación', 32.00, 20),
  (5, 4, 'Franela Algodón Orgánico', 'Corte clásico unisex, tejido transpirable', 15.75, 80);

-- 8. Imágenes de productos
INSERT INTO `imagenes` (`id`, `producto_id`, `archivo`, `es_principal`) VALUES
  (1, 1, '/uploads/productos/audifonos-pro-1.webp', 1),
  (2, 1, '/uploads/productos/audifonos-pro-2.webp', 0),
  (3, 2, '/uploads/productos/mouse-ergo-1.webp', 1),
  (4, 3, '/uploads/productos/termo-1l-1.webp', 1),
  (5, 4, '/uploads/productos/soporte-laptop-1.webp', 1),
  (6, 5, '/uploads/productos/franela-organica-1.webp', 1);

-- 9. Relación producto-etiqueta
INSERT INTO `producto_etiquetas` (`producto_id`, `etiqueta_id`) VALUES
  (1, 1), (1, 3), (1, 4),
  (2, 2), (2, 4),
  (3, 3), (3, 5),
  (4, 1),
  (5, 2), (5, 5);

-- 10. Calificaciones
INSERT INTO `calificaciones` (`id`, `producto_id`, `usuario_id`, `calificacion_id`, `comentario`) VALUES
  (1, 1, 3, 5, 'Excelente autonomía y sonido limpio.'),
  (2, 1, 4, 4, 'Muy cómodos, aunque la caja llegó algo golpeada.'),
  (3, 3, 3, 5, 'No gotea y mantiene el café caliente toda la mañana.'),
  (4, 5, 4, 4, 'Buena tela para el precio.');

COMMIT;

