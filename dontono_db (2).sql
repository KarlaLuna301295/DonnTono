-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-05-2026 a las 04:47:04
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
-- Base de datos: `dontono_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `imagen2` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `categoria`, `stock`, `imagen`, `imagen2`) VALUES
(1, 'Martillo', 'Martillo de acero resistente', 10.50, 'Herramientas', 20, 'hammer.jpg', NULL),
(2, 'Tornillo', 'Tornillo para madera', 0.25, 'Construcción', 200, 'screw.jpg', NULL),
(3, 'Llave Spanner', 'Llave ajustable', 15.00, 'Herramientas', 15, 'spanner.jpg', NULL),
(4, 'Woodburning Pen', 'Herramienta para grabado en madera', 25.00, 'Herramientas', 10, 'woodburning pen.jpg', NULL),
(0, 'Cubeta', 'Lorem Ipsum', 14.00, 'Herramientas', 34, 'Captura de pantalla 2026-03-28 185135.png', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sucursales`
--

CREATE TABLE `sucursales` (
  `sucursalesID` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `ubicacion` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sucursales`
--

INSERT INTO `sucursales` (`sucursalesID`, `nombre`, `ubicacion`, `descripcion`, `imagen`) VALUES
(1, 'Ferretería Don Toño - Las Cañas', 'San Salvador, Colonia Escalón', 'Sucursal principal ubicada en el corazón de la capital.', 'sansalvador.webp'),
(2, 'Ferretería Don Toño - Las Colinas', 'Santa Tecla, La Libertad', 'Sucursal moderna con área de exhibición de maquinaria.', 'santatecla.webp'),
(3, 'Ferretería Don Toño - Las Champitas', 'Soyapango, San Salvador', 'Sucursal estratégica para clientes de la zona oriente.', 'soyapango.jpg'),
(4, 'Ferretería Don Toño - Los Sánchez', 'San Miguel, Barrio San Francisco', 'Sucursal con gran inventario de materiales eléctricos.', 'sanmiguel.webp'),
(5, 'Ferretería Don Toño - Los Campos', 'Santa Ana, Colonia El Palmar', 'Sucursal con enfoque en carpintería y herramientas.', 'santaana.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `usuarioID` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `correo` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','usuario') DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`usuarioID`, `nombre`, `correo`, `password`, `rol`) VALUES
(3, 'mirian', 'josue.morales2025@adoc.superate.org.sv', '$2y$10$pXp23uUsgJL8iu4T3mamAecXA/VvVoZqw7n1nzb7RPqhEBDqRMqLi', 'usuario'),
(6, 'mirian', 'adrian.torres2025@adoc.superate.org.sv', '$2y$10$dfw4pF3KkhkQwtyMi/9izuyN4sTawT/ClZ.tHhYmNzLa3AgHZOby2', 'usuario'),
(7, 'mirian', 'adrian2025@adoc.superate.org.sv', '$2y$10$uRZp/fEpvj/mswiG0yKzB.iYwETjpp68Zk3zRFaQZ9TzKZ0tiI65G', 'usuario'),
(9, 'mirian', 'adrian2025@adoc.superate.org', '$2y$10$93odcZp77Dqe1QN9y7h6D.KfT6jaGnf5JiZ3ptd7rZbFkg5zJkwyG', 'usuario'),
(10, 'mirian', 'mirian@gmail.com', '$2y$10$xYlHHudp5Qdcs2sTAedGrukZ7.Cmt2YrFjBUsTGwZqttEB4Sdass6', 'usuario'),
(11, 'mirian', 'mirian1@gmail.com', '$2y$10$b7Ius9zf5Dq1TmY6VG4m2uEanawuVj1ndmdcPqGqrAZitBqnvTBTi', 'usuario'),
(12, 'Admin Don Toño', 'andmin@gmail.com', '$2y$10$b7Ius9zf5Dq1TmY6VG4m2uEanawuVj1ndmdcPqGqrAZitBqnvTBTi', 'admin'),
(13, 'karla', 'karla@gmail.com', '$2y$10$3xX8Lw4hKt2zGPhIimf6R.5RXnp3sDE/GLtK.YK3b8.vFpd.PjRnC', 'usuario');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `sucursales`
--
ALTER TABLE `sucursales`
  ADD PRIMARY KEY (`sucursalesID`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`usuarioID`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `sucursales`
--
ALTER TABLE `sucursales`
  MODIFY `sucursalesID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `usuarioID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
