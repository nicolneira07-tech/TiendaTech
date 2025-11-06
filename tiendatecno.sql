-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 06-11-2025 a las 05:04:02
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
-- Base de datos: `tiendatecno`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `nombre_cliente` varchar(100) NOT NULL,
  `ciudad` varchar(50) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `nombre_cliente`, `ciudad`, `correo`, `fecha_registro`) VALUES
(1, 'Luna Cabrera', 'Manizales', 'luna.cabrera23@correo.com', '2025-03-12'),
(2, 'Samuel Rojas', 'Tunja', 'samuelr07@correo.com', '2025-03-25'),
(3, 'Danna Paredes', 'Neiva', 'danna.paredes01@correo.com', '2025-11-05'),
(4, 'Mauricio Vélez', 'Pasto', 'm.velez.tech@correo.com', '2025-04-02'),
(5, 'Sofía Márquez', 'Villavicencio', 'sofia.mz92@correo.com', '2025-04-10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre_producto` varchar(100) NOT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `fecha_ingreso` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre_producto`, `categoria`, `precio`, `stock`, `fecha_ingreso`) VALUES
(1, 'Auriculares Sony X9', 'Audio', 329900.00, 25, '2025-11-05'),
(2, 'Cámara Orbitek 360', 'Fotografía', 1589000.00, 10, '2025-11-05'),
(3, 'Teclado RBG Pro', 'Periféricos', 289000.00, 15, '2025-11-05'),
(4, 'Smartwatch V2', 'Wearables', 799000.00, 8, '2025-11-05'),
(5, 'Mini Drone SkyBee', 'Drones', 1350000.00, 6, '2025-11-05'),
(6, 'Auriculares Sony X9', 'Audio', 329900.00, 25, '2025-11-05'),
(7, 'Cámara Orbitek 360', 'Fotografía', 1589000.00, 10, '2025-11-05'),
(8, 'Teclado RBG Pro', 'Periféricos', 289000.00, 15, '2025-11-05'),
(9, 'Smartwatch V2', 'Wearables', 799000.00, 8, '2025-11-05'),
(10, 'Mini Drone SkyBee', 'Drones', 1350000.00, 6, '2025-11-05');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `resumen_ventas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `resumen_ventas` (
`id_venta` int(11)
,`nombre_cliente` varchar(100)
,`nombre_producto` varchar(100)
,`cantidad` int(11)
,`valor_total` decimal(10,2)
,`fecha_venta` date
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `valor_total` decimal(10,2) DEFAULT NULL,
  `fecha_venta` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id_venta`, `id_producto`, `id_cliente`, `cantidad`, `valor_total`, `fecha_venta`) VALUES
(1, 1, 3, 2, 659800.00, '2025-11-05'),
(2, 2, 5, 1, 1589000.00, '2025-04-10'),
(3, 3, 1, 1, 289000.00, '2025-03-12'),
(4, 4, 2, 1, 799000.00, '2025-03-25'),
(5, 5, 4, 1, 1350000.00, '2025-04-02');

-- --------------------------------------------------------

--
-- Estructura para la vista `resumen_ventas`
--
DROP TABLE IF EXISTS `resumen_ventas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `resumen_ventas`  AS SELECT `v`.`id_venta` AS `id_venta`, `c`.`nombre_cliente` AS `nombre_cliente`, `p`.`nombre_producto` AS `nombre_producto`, `v`.`cantidad` AS `cantidad`, `v`.`valor_total` AS `valor_total`, `v`.`fecha_venta` AS `fecha_venta` FROM ((`ventas` `v` join `clientes` `c`) join `productos` `p`) WHERE `v`.`id_cliente` = `c`.`id_cliente` AND `v`.`id_producto` = `p`.`id_producto` ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id_venta`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
