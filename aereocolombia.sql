-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-06-2026 a las 16:35:35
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
-- Base de datos: `aereocolombia`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `destinos`
--

CREATE TABLE `destinos` (
  `id` int(11) NOT NULL,
  `ciudad` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `destinos`
--

INSERT INTO `destinos` (`id`, `ciudad`, `precio`) VALUES
(1, 'Armenia', 135000.00),
(2, 'Neiva', 175000.00),
(3, 'Valledupar', 260000.00),
(4, 'Riohacha', 285000.00),
(5, 'Popayan', 145000.00),
(6, 'Sincelejo', 210000.00),
(7, 'Ibague', 155000.00),
(8, 'Villavicencio', 165000.00),
(9, 'Monteria', 225000.00),
(10, 'Pasto', 190000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personas`
--

CREATE TABLE `personas` (
  `codigo` varchar(10) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `saldo` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `personas`
--

INSERT INTO `personas` (`codigo`, `nombre`, `saldo`) VALUES
('CDE0123457', 'Felipe Torres', 850000.00),
('FGH1234568', 'Juliana Moreno', 470000.00),
('IJK2345679', 'Santiago Vargas', 720000.00),
('KLM4567891', 'Andres Castillo', 125000.00),
('LMN3456780', 'Paula Rojas', 560000.00),
('NOP5678902', 'Camila Rodriguez', 420000.00),
('QRS6789013', 'Sebastian Lopez', 780000.00),
('TUV7890124', 'Daniela Martinez', 950000.00),
('WXY8901235', 'Mateo Ramirez', 170000.00),
('ZAB9012346', 'Valentina Herrera', 620000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id` int(11) NOT NULL,
  `codigo_persona` varchar(10) NOT NULL,
  `destino_id` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `valor_pagado` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id`, `codigo_persona`, `destino_id`, `fecha_hora`, `valor_pagado`) VALUES
(1, 'KLM4567891', 2, '2026-06-30 16:19:13', 175000.00),
(2, 'KLM4567891', 2, '2026-06-30 16:22:46', 175000.00),
(3, 'KLM4567891', 2, '2026-06-30 16:26:12', 175000.00),
(4, 'WXY8901235', 6, '2026-06-30 16:26:29', 210000.00);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `destinos`
--
ALTER TABLE `destinos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `personas`
--
ALTER TABLE `personas`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `codigo_persona` (`codigo_persona`),
  ADD KEY `destino_id` (`destino_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `destinos`
--
ALTER TABLE `destinos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`codigo_persona`) REFERENCES `personas` (`codigo`),
  ADD CONSTRAINT `ventas_ibfk_2` FOREIGN KEY (`destino_id`) REFERENCES `destinos` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
