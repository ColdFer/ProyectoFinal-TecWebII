CREATE DATABASE db_ef;

USE db_ef;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(250),
    apellido VARCHAR(250),
    correo VARCHAR(250),
    created DATETIME,
    modified DATETIME
);
ALTER TABLE users
  ADD COLUMN password VARCHAR(255) ,
  ADD COLUMN language VARCHAR(10) DEFAULT 'es';


-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 172.25.0.219
-- Tiempo de generación: 07-04-2026 a las 06:35:25
-- Versión del servidor: 12.2.2-MariaDB-ubu2404
-- Versión de PHP: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `db_ef`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `duracion_min` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `created` datetime DEFAULT current_timestamp(),
  `modified` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id`, `nombre`, `duracion_min`, `precio`, `descripcion`, `estado`, `created`, `modified`) VALUES
(1, 'Corte clásico', 30, 20.00, 'Corte tradicional para caballero', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(2, 'Fade (degradado)', 40, 25.00, 'Corte moderno con degradado', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(3, 'Afeitado de barba', 25, 15.00, 'Afeitado con navaja y toalla caliente', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(4, 'Perfilado de barba', 20, 12.00, 'Definición y estilo de barba', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(5, 'Corte + barba', 50, 35.00, 'Servicio completo de corte y barba', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(6, 'Lavado masculino', 15, 10.00, 'Lavado con shampoo especializado', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(7, 'Masaje capilar', 20, 18.00, 'Relajación y estimulación capilar', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(8, 'Tinte masculino', 60, 50.00, 'Aplicación de color para caballero', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(9, 'Tratamiento anti-caída', 45, 40.00, 'Tratamiento para fortalecer el cabello', 'activo', '2026-04-06 08:19:49', '2026-04-06 08:19:49'),
(10, 'Servicio VIP', 90, 80.00, 'Experiencia completa premium', 'inactivo', '2026-04-06 08:19:49', '2026-04-06 08:19:49');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nombre` varchar(250) NOT NULL,
  `apellido` varchar(250) NOT NULL,
  `edad` int(11) DEFAULT NULL,
  `correo` varchar(250) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `language` varchar(10) DEFAULT 'es',
  `created` datetime NOT NULL DEFAULT current_timestamp(),
  `modified` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `nombre`, `apellido`, `edad`, `correo`, `password`, `language`, `created`, `modified`) VALUES
(6, 'fernando', 'mayorga', 17, 'fernando@gmail.com', '$2y$12$5VFs2ebMPI/9KD328wuzVufrR.cyte8EQEAE22yM072WA75Q2n10i', 'es', '2026-04-02 05:15:15', '2026-04-02 05:15:15'),
(7, 'david', 'fernandez', 25, 'joel@gmail.com', '$2y$12$ljmiH7nw71pr40JHxOY1qeBSYnks7psh2yIYGR4al0nHwfFXdAE.W', 'es', '2026-04-02 05:37:08', '2026-04-02 05:37:08'),
(8, 'anahid', 'fernandez', 19, 'ana@example.com', '$2y$12$MalOo2fFm4wx117YZ/tANu84pZwp417cWs7njyy6n7hNpPfW2zVCG', 'es', '2026-04-02 05:42:24', '2026-04-02 05:42:24');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;