-- Ejemplo de ajustes clave sobre el esquema original
ALTER TABLE `usuarios`
  CHANGE COLUMN `apelldo` `apellido` VARCHAR(80) NOT NULL;

ALTER TABLE `roles`
  MODIFY COLUMN `nombre` VARCHAR(60) NOT NULL;

ALTER TABLE `imagenes`
  MODIFY COLUMN `archivo` VARCHAR(255) NOT NULL;

ALTER TABLE `calificaciones`
  ADD UNIQUE KEY `uq_calificacion_usuario_producto` (`usuario_id`, `producto_id`);

-- Evitar borrado accidental de productos al eliminar una categoría
ALTER TABLE `productos`
  DROP FOREIGN KEY `productos_ibfk_1`;

ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1`
    FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- scripts de carga de datos:
USE `bd_profesor_tienda`;

START TRANSACTION;

-- 1. Valores de calificación (catálogo)
INSERT INTO `calificacion_valores` (`id`, `descripcion`) VALUES
(1, 'Muy malo'),
(2, 'Malo'),
(3, 'Regular'),
(4, 'Bueno'),
(5, 'Excelente');

-- 2. Categorías
INSERT INTO `categorias` (`id`, `descripcion`) VALUES
(1, 'Electrónica y accesorios'),
(2, 'Hogar y cocina'),
(3, 'Librería y oficina'),
(4, 'Deportes y aire libre');

-- 3. Usuarios (respeta el nombre de columna 'apelldo' del dump original)
INSERT INTO `usuarios` (`id`, `cedula`, `email`, `nombre`, `apellido`) VALUES
(1, 'V-14258963', 'ana.perez@ejemplo.com', 'Ana', 'Pérez'),
(2, 'V-18741256', 'carlos.mendoza@ejemplo.com', 'Carlos', 'Mendoza'),
(3, 'V-20456789', 'laura.gomez@ejemplo.com', 'Laura', 'Gómez'),
(4, 'V-11987654', 'miguel.torres@ejemplo.com', 'Miguel', 'Torres'),
(5, 'V-22334455', 'sofia.rivas@ejemplo.com', 'Sofía', 'Rivas');

-- 4. Roles por usuario
INSERT INTO `roles` (`id`, `usuario_id`, `nombre`) VALUES
(1, 1, 'Administrador'),
(2, 2, 'Vendedor'),
(3, 3, 'Cliente'),
(4, 4, 'Cliente'),
(5, 5, 'Soporte');

-- 5. Productos
INSERT INTO `productos` (`id`, `nombre`, `precio`, `existencia`, `descripcion`, `categoria_id`) VALUES
(1, 'Mouse inalámbrico ergonómico', 18.50, 45, 'Mouse óptico inalámbrico 2.4 GHz con receptor USB y batería recargable.', 1),
(2, 'Teclado mecánico compacto 65%', 54.99, 20, 'Teclado mecánico con switches táctiles, retroiluminación LED y cable USB-C.', 1),
(3, 'Cafetera de goteo programable 12 tazas', 39.00, 15, 'Jarra de vidrio refractario, filtro permanente y función para mantener caliente.', 2),
(4, 'Cuaderno tapa dura rayado A5', 6.75, 120, 'Cuaderno de 100 hojas de 80 g/m² con cinta separadora y cierre elástico.', 3),
(5, 'Botella térmica acero inoxidable 750ml', 14.25, 60, 'Doble pared al vacío que conserva bebidas frías hasta 24h y calientes hasta 12h.', 4);

-- 6. Imágenes de productos
INSERT INTO `imagenes` (`id`, `producto_id`, `archivo`) VALUES
(1, 1, 'productos/mouse-ergonomico-frente.jpg'),
(2, 1, 'productos/mouse-ergonomico-lateral.jpg'),
(3, 2, 'productos/teclado-65-principal.png'),
(4, 3, 'productos/cafetera-12-tazas.jpg'),
(5, 4, 'productos/cuaderno-a5-portada.jpg'),
(6, 5, 'productos/botella-termica-750.webp');

-- 7. Etiquetas de productos
INSERT INTO `etiquetas` (`id`, `producto_id`, `descripcion`) VALUES
(1, 1, 'inalámbrico'),
(2, 1, 'oficina'),
(3, 2, 'gaming'),
(4, 2, 'mecánico'),
(5, 3, 'hogar'),
(6, 3, 'cocina'),
(7, 4, 'papeleria'),
(8, 5, 'deporte'),
(9, 5, 'hidratación');

-- 8. Calificaciones
INSERT INTO `calificaciones` (`id`, `producto_id`, `usuario_id`, `calificacion_id`) VALUES
(1, 1, 3, 5),
(2, 1, 4, 4),
(3, 2, 3, 5),
(4, 3, 4, 4),
(5, 4, 3, 4),
(6, 5, 4, 5);

-- Ajustar AUTO_INCREMENT de todas las tablas
ALTER TABLE `calificacion_valores` AUTO_INCREMENT = 6;
ALTER TABLE `categorias` AUTO_INCREMENT = 5;
ALTER TABLE `usuarios` AUTO_INCREMENT = 6;
ALTER TABLE `roles` AUTO_INCREMENT = 6;
ALTER TABLE `productos` AUTO_INCREMENT = 6;
ALTER TABLE `imagenes` AUTO_INCREMENT = 7;
ALTER TABLE `etiquetas` AUTO_INCREMENT = 10;
ALTER TABLE `calificaciones` AUTO_INCREMENT = 7;

COMMIT;