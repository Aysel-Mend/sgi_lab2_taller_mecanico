-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 05-10-2025 a las 01:05:52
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
-- Base de datos: `sgi_lab2_taller_mecanico`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `nombre`, `telefono`, `correo`, `direccion`) VALUES
(1, 'Luis Hernández', '7654-3321', 'lhernandez@gmail.com', 'Col. Escalón, San Salvador'),
(2, 'María Velásquez', '7850-1234', 'mvelasquez@yahoo.com', 'Santa Tecla, La Libertad'),
(3, 'José García', '7201-6789', 'jgarcia@hotmail.com', 'San Miguel Centro'),
(4, 'Carla Pérez', '7689-4321', 'cperez@outlook.com', 'Col. Médica, San Salvador'),
(5, 'Andrés Torres', '7012-5566', 'atorres@gmail.com', 'Usulután, Centro'),
(6, 'Rosa Aguilar', '7123-4589', 'raguilar@gmail.com', 'San Vicente, Centro'),
(7, 'Eduardo Campos', '7890-9988', 'ecampos@gmail.com', 'Santa Ana Oeste'),
(8, 'Lucía Rivera', '7455-2333', 'lrivera@icloud.com', 'Soyapango, San Salvador'),
(9, 'Daniel Mendoza', '7777-4444', 'dmendoza@hotmail.com', 'Mejicanos, San Salvador'),
(10, 'Sofía López', '7300-2211', 'slopez@outlook.com', 'Apopa, San Salvador');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ordenes_servicio`
--

CREATE TABLE `ordenes_servicio` (
  `id_orden` int(11) NOT NULL,
  `id_vehiculo` int(11) DEFAULT NULL,
  `id_servicio` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `estado` enum('Pendiente','En Proceso','Completado') DEFAULT 'Pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ordenes_servicio`
--

INSERT INTO `ordenes_servicio` (`id_orden`, `id_vehiculo`, `id_servicio`, `fecha`, `estado`) VALUES
(1, 1, 1, '2025-09-01', 'Completado'),
(2, 2, 3, '2025-09-03', 'En Proceso'),
(3, 3, 5, '2025-09-05', 'Pendiente'),
(4, 4, 2, '2025-09-07', 'Completado'),
(5, 5, 4, '2025-09-10', 'Completado'),
(6, 6, 6, '2025-09-12', 'Pendiente'),
(7, 7, 8, '2025-09-15', 'En Proceso'),
(8, 8, 9, '2025-09-17', 'Completado'),
(9, 9, 10, '2025-09-20', 'Pendiente'),
(10, 10, 7, '2025-09-22', 'Completado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id_servicio` int(11) NOT NULL,
  `nombre_servicio` varchar(100) DEFAULT NULL,
  `costo` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id_servicio`, `nombre_servicio`, `costo`) VALUES
(1, 'Cambio de aceite y filtro', 25.00),
(2, 'Alineación y balanceo', 40.00),
(3, 'Revisión de frenos', 35.00),
(4, 'Cambio de batería', 50.00),
(5, 'Mantenimiento preventivo', 70.00),
(6, 'Revisión eléctrica', 45.00),
(7, 'Cambio de llantas', 60.00),
(8, 'Limpieza de inyectores', 55.00),
(9, 'Diagnóstico computarizado', 30.00),
(10, 'Cambio de bujías', 20.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `id_vehiculo` int(11) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `marca` varchar(50) DEFAULT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `anio` int(11) DEFAULT NULL,
  `placa` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculos`
--

INSERT INTO `vehiculos` (`id_vehiculo`, `id_cliente`, `marca`, `modelo`, `anio`, `placa`) VALUES
(1, 1, 'Toyota', 'Corolla', 2018, 'P123-456'),
(2, 2, 'Honda', 'Civic', 2020, 'P789-654'),
(3, 3, 'Nissan', 'Versa', 2017, 'P321-789'),
(4, 4, 'Mazda', '3', 2019, 'P555-777'),
(5, 5, 'Hyundai', 'Elantra', 2021, 'P888-444'),
(6, 6, 'Ford', 'Focus', 2016, 'P222-999'),
(7, 7, 'Chevrolet', 'Spark', 2015, 'P999-111'),
(8, 8, 'Kia', 'Rio', 2018, 'P444-333'),
(9, 9, 'Volkswagen', 'Jetta', 2019, 'P777-666'),
(10, 10, 'Suzuki', 'Swift', 2020, 'P555-222');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `ordenes_servicio`
--
ALTER TABLE `ordenes_servicio`
  ADD PRIMARY KEY (`id_orden`),
  ADD KEY `id_vehiculo` (`id_vehiculo`),
  ADD KEY `id_servicio` (`id_servicio`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id_servicio`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`id_vehiculo`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `ordenes_servicio`
--
ALTER TABLE `ordenes_servicio`
  MODIFY `id_orden` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id_servicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `id_vehiculo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `ordenes_servicio`
--
ALTER TABLE `ordenes_servicio`
  ADD CONSTRAINT `ordenes_servicio_ibfk_1` FOREIGN KEY (`id_vehiculo`) REFERENCES `vehiculos` (`id_vehiculo`),
  ADD CONSTRAINT `ordenes_servicio_ibfk_2` FOREIGN KEY (`id_servicio`) REFERENCES `servicios` (`id_servicio`);

--
-- Filtros para la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD CONSTRAINT `vehiculos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
