-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-12-2026 a las 12:12:19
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
-- Base de datos: `bd_consulta_veronica`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `cedula` varchar(15) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `apellido` varchar(80) NOT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes_raw`
--

CREATE TABLE `clientes_raw` (
  `id` int(11) NOT NULL,
  `cedula` varchar(30) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` varchar(40) DEFAULT NULL,
  `fecha_carga` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `clientes_raw`
--

INSERT INTO `clientes_raw` (`id`, `cedula`, `nombre`, `apellido`, `direccion`, `telefono`, `fecha_carga`) VALUES
(1, 'V-14.258.963', 'José María', 'Pérez-González', 'Av. Libertador, Edif. Sol, Piso 3, Caracas', '0414-555-1234', '2026-12-18 10:45:08'),
(2, '18741256', 'Sofía', 'Núñez', 'Calle 5 #12-34, Valencia', '+58 412 8901234', '2026-12-18 10:45:08'),
(3, 'v 20456789', 'Andrés', 'O\'Connor', 'Urb. El Rosal, Qta. María, Caracas', '(0212) 951.23.45', '2026-12-18 10:45:08'),
(4, 'E-82.345.678-9', 'François', 'Muñoz', 'Av. 4 de Mayo, Porlamar', '416-7778899', '2026-12-18 10:45:08'),
(5, 'V123456', 'Camila', 'Argüelles', 'Carrera 19 con Calle 23, Barquisimeto', '0424 123 45', '2026-12-18 10:45:08'),
(6, '22.334.455-A', 'René', 'Peña', 'Sector Las Mercedes, Calle París, Caracas', '0414/555/9876 ext 12', '2026-12-18 10:45:08'),
(7, 'J-30123456-7', 'Lucía', 'D\'Angelo', 'Av. Bolívar Norte, Maracay', '0212-555-ABCD', '2026-12-18 10:45:08'),
(8, 'V-9876543', 'Íñigo', 'Báez', 'Calle Los Pinos, Res. Ávila, Mérida', '00584261112233', '2026-12-18 10:45:08'),
(9, '15 678 901', 'Valeria', 'Chávez & Co.', 'Av. Universidad, Esq. El Chorro, Caracas', '0412.333.44.55', '2026-12-18 10:45:08'),
(10, NULL, 'María-José', 'Rodríguez', 'Calle Real, Casa Nro. 8, San Cristóbal', 'S/T', '2026-12-18 10:45:08');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_clientes_cedula` (`cedula`);

--
-- Indices de la tabla `clientes_raw`
--
ALTER TABLE `clientes_raw`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `clientes_raw`
--
ALTER TABLE `clientes_raw`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
