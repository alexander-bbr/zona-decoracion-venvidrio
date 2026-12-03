-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-12-2026 a las 17:20:41
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `venvidrio_zona_decoracion`
--
CREATE DATABASE IF NOT EXISTS `venvidrio_zona_decoracion` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `venvidrio_zona_decoracion`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_productiva_cabecera`
--

CREATE TABLE `gestion_productiva_cabecera` (
  `id_cabecera` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `turno` int(10) NOT NULL,
  `tecnico` varchar(150) NOT NULL,
  `cant_envases_d1` int(11) DEFAULT NULL,
  `cant_envases_d2` int(11) DEFAULT NULL,
  `cant_envases_d3` int(11) DEFAULT NULL,
  `cant_envases_d4` int(11) DEFAULT NULL,
  `total_envases` int(11) DEFAULT NULL,
  `total_gruesas` decimal(12,2) DEFAULT NULL,
  `grupo` varchar(10) DEFAULT NULL,
  `tipo_turno` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_productiva_entrada`
--

CREATE TABLE `gestion_productiva_entrada` (
  `id_entrada` int(11) NOT NULL,
  `id_cabecera` int(11) NOT NULL,
  `maquina` int(11) NOT NULL,
  `cant_envases` int(11) NOT NULL,
  `hora_entrada` varchar(10) DEFAULT NULL,
  `id_molde` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_productiva_resultado`
--

CREATE TABLE `gestion_productiva_resultado` (
  `id_resultado` int(11) NOT NULL,
  `id_cabecera` int(11) NOT NULL,
  `total_gruesas_lisas` decimal(12,2) DEFAULT 0.00,
  `total_envases_lisos` int(11) DEFAULT 0,
  `total_gruesas_decoradas` decimal(12,2) DEFAULT 0.00,
  `total_envases_decorados` int(11) DEFAULT 0,
  `total_envases_perdidos` int(11) DEFAULT 0,
  `total_gruesas_perdidas` decimal(12,2) DEFAULT 0.00,
  `eficiencia_productiva` decimal(5,2) DEFAULT 0.00,
  `deficiencia_productiva` decimal(5,2) DEFAULT 0.00,
  `observaciones` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_productiva_salida`
--

CREATE TABLE `gestion_productiva_salida` (
  `id_eficiencia` int(11) NOT NULL,
  `id_cabecera` int(11) NOT NULL,
  `total_paletas_molde` int(11) DEFAULT 0,
  `cant_paletas_lisas` int(11) DEFAULT NULL,
  `cant_camadas_lisas` int(11) DEFAULT NULL,
  `cant_envases_lisas` int(11) DEFAULT NULL,
  `cant_gruesas_lisas` decimal(10,2) DEFAULT 0.00,
  `cant_paletas_decoradas` int(11) DEFAULT NULL,
  `cant_camadas_decoradas` int(11) DEFAULT NULL,
  `cant_envases_decoradas` int(11) DEFAULT NULL,
  `cant_gruesas_decoradas` decimal(10,2) DEFAULT 0.00,
  `modelo_molde` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_insumos`
--

CREATE TABLE `inventario_insumos` (
  `id_insumo` int(11) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `es_pintura` tinyint(1) NOT NULL DEFAULT 0,
  `lote` varchar(50) DEFAULT NULL,
  `articulo` varchar(150) NOT NULL,
  `unidad` varchar(20) NOT NULL,
  `cantidad_actual` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cantidad_minima` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario_insumos`
--

INSERT INTO `inventario_insumos` (`id_insumo`, `tipo`, `es_pintura`, `lote`, `articulo`, `unidad`, `cantidad_actual`, `cantidad_minima`, `estado`) VALUES
(1, 'Pintura', 1, 'lote001', 'SM 00-0200VT38 Blanco', 'Kilogramo', 0.00, 0.00, 1),
(2, 'Pintura', 1, 'lote001', 'SM 00-2208  - VT azul pepsi', 'Kilogramo', 0.00, 0.00, 1),
(3, 'Pintura', 1, 'lote001', 'SM 00-8255  - TA Rojo', 'Kilogramo', 0.00, 0.00, 1),
(4, 'Malla', 0, NULL, 'Malla 230', 'Rollo', 0.00, 0.00, 1),
(5, 'Malla', 0, NULL, 'Malla 220', 'Rollo', 0.00, 0.00, 1),
(6, 'Malla', 0, NULL, 'Malla 200', 'Rollo', 0.00, 0.00, 1),
(7, 'Malla', 0, NULL, 'Malla 165', 'Rollo', 0.00, 0.00, 1),
(8, 'Malla', 0, NULL, 'Malla 180', 'Rollo', 0.00, 0.00, 1),
(9, 'Malla', 0, NULL, 'Malla 160', 'Rollo', 0.00, 0.00, 1),
(10, 'Malla', 0, NULL, 'Malla 325', 'Rollo', 0.00, 0.00, 1),
(11, 'Goma', 0, NULL, 'Goma - Decoracion', 'N/A', 0.00, 0.00, 1),
(12, 'Emulsion', 0, NULL, 'Emulsion Foteco', '(4Kg)', 0.00, 0.00, 1),
(13, 'Emulsion', 0, NULL, 'Emulsion Ferro', '(10Kg)', 0.00, 0.00, 1),
(14, 'Lecitina', 0, NULL, 'Lecitina de Soya', 'Pipa', 0.00, 0.00, 1),
(15, 'Pega', 0, NULL, 'Pega Hercules (Amarilla)', 'Galon', 0.00, 0.00, 1),
(16, 'Tirro', 0, NULL, 'Tirro 1\"', 'N/A', 0.00, 0.00, 1),
(17, 'Tirro', 0, NULL, 'Tirro 2\"', 'N/A', 0.00, 0.00, 1),
(18, 'cinta', 0, NULL, 'Cinta Plástica de 2\"', 'N/A', 0.00, 0.00, 1),
(19, 'Dicromato', 0, NULL, 'Dicromato de Potacio', 'N/A', 0.00, 0.00, 1),
(20, 'Fleje', 0, NULL, 'Fleje 1718', 'Rollo', 0.00, 0.00, 1),
(21, 'Stretch', 0, NULL, 'Stretch-23-micras', 'Kilogramo', 0.00, 0.00, 1),
(22, 'Cap-Sheet', 0, NULL, 'Cap-Sheet', 'Kilogramo', 0.00, 0.00, 1),
(23, 'Plástico Termo', 0, NULL, 'TERMOENCOGIBLE DE 24\"', 'Kilogramo', 0.00, 0.00, 1),
(24, 'Plástico Termo', 0, NULL, 'TERMOENCOGIBLE DE 28\"', 'Kilogramo', 0.00, 0.00, 1),
(26, 'emulsion', 0, NULL, 'emulsion saati', 'galon', 0.00, 0.00, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_insumos_entrada`
--

CREATE TABLE `inventario_insumos_entrada` (
  `id_inventario_entrada` int(11) NOT NULL,
  `id_insumo` int(11) NOT NULL,
  `lote` varchar(50) DEFAULT NULL,
  `fecha` datetime NOT NULL,
  `encargado` varchar(100) NOT NULL,
  `turno` varchar(20) NOT NULL,
  `grupo` varchar(20) NOT NULL,
  `cantidad` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_insumos_salida`
--

CREATE TABLE `inventario_insumos_salida` (
  `id_inventario_salida` int(11) NOT NULL,
  `id_insumo` int(11) NOT NULL,
  `lote` varchar(50) DEFAULT NULL,
  `fecha` datetime NOT NULL,
  `encargado` varchar(100) NOT NULL,
  `turno` varchar(20) NOT NULL,
  `grupo` varchar(20) NOT NULL,
  `cantidad` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_pantallas`
--

CREATE TABLE `inventario_pantallas` (
  `id_pantalla` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `cantidad_actual` int(11) NOT NULL DEFAULT 0,
  `cantidad_minima` int(11) NOT NULL DEFAULT 10,
  `notificaciones` tinyint(1) NOT NULL DEFAULT 1,
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario_pantallas`
--

INSERT INTO `inventario_pantallas` (`id_pantalla`, `nombre`, `descripcion`, `tipo`, `cantidad_actual`, `cantidad_minima`, `notificaciones`, `estado`) VALUES
(6, 'Pantalla Polar Light', 'Diseño para decoración de botella Polar Light', 'Cuerpo Blanco', 0, 0, 1, 1),
(7, 'Pantalla Polarcita 222 ML', 'Diseño para decoración de botella Polarcita 222 ML', 'Malla 120T', 0, 0, 1, 1),
(8, 'Pantalla Golden 350 ML', 'Diseño para decoración de botella Golden 350 ML', 'Malla 150T', 0, 0, 1, 1),
(9, 'Pantalla Pepsi 350 ML', 'Diseño para decoración de botella Pepsi 350 ML', 'Malla 150T', 0, 0, 1, 1),
(10, 'Pantalla Cerveza 330 RET', 'Diseño para decoración de botella Cerveza 330 RET', 'Malla 90T', 0, 0, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_pantallas_entrada`
--

CREATE TABLE `inventario_pantallas_entrada` (
  `id_inventario_entrada` int(11) NOT NULL,
  `id_pantalla` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `encargado` varchar(100) NOT NULL,
  `turno` varchar(20) NOT NULL,
  `grupo` varchar(20) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_pantallas_salida`
--

CREATE TABLE `inventario_pantallas_salida` (
  `id_inventario_salida` int(11) NOT NULL,
  `id_pantalla` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `encargado` varchar(100) NOT NULL,
  `turno` varchar(20) NOT NULL,
  `grupo` varchar(20) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `justificantes`
--

CREATE TABLE `justificantes` (
  `id_justificante` int(11) NOT NULL,
  `etiqueta` varchar(150) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `justificantes`
--

INSERT INTO `justificantes` (`id_justificante`, `etiqueta`, `descripcion`, `estado`) VALUES
(1, 'Desperfecto en el decorado', 'Pérdida por mal decorado de la máquina, envases con imperfecciones visuales', 1),
(2, 'Rotura por mal cocido', 'Envases quebrados debido a una cocción deficiente en el proceso de fabricación', 1),
(3, 'Falla mecánica de la máquina', 'Parada de producción ocasionada por avería o mal funcionamiento del equipo', 1),
(4, 'Material defectuoso', 'Pérdida originada por lote de materia prima en mal estado o fuera de especificación', 1),
(5, 'Error de operario', 'Pérdida atribuida a manipulación incorrecta del equipo o del proceso por parte del personal', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `metas_rendimiento`
--

CREATE TABLE `metas_rendimiento` (
  `id_meta` int(11) NOT NULL,
  `anio` int(11) NOT NULL,
  `mes` varchar(20) NOT NULL,
  `eficiencia` decimal(5,2) NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `metas_rendimiento`
--

INSERT INTO `metas_rendimiento` (`id_meta`, `anio`, `mes`, `eficiencia`, `estado`) VALUES
(1, 2026, 'enero', 0.00, 0),
(2, 2026, 'febrero', 0.00, 0),
(3, 2026, 'marzo', 0.00, 0),
(4, 2026, 'abril', 0.00, 0),
(5, 2026, 'mayo', 0.00, 0),
(6, 2026, 'junio', 0.00, 0),
(7, 2026, 'julio', 0.00, 0),
(8, 2026, 'agosto', 0.00, 0),
(9, 2026, 'diciembre', 95.00, 1),
(10, 2026, 'octubre', 0.00, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `moldes`
--

CREATE TABLE `moldes` (
  `item` varchar(20) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `numero_camadas` int(11) NOT NULL,
  `numero_envases` int(11) NOT NULL,
  `numero_gruesas` decimal(10,2) NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `moldes`
--

INSERT INTO `moldes` (`item`, `nombre`, `descripcion`, `numero_camadas`, `numero_envases`, `numero_gruesas`, `estado`) VALUES
('V-0003567', 'GX01067', 'Molde de Prueba', 7, 1024, 7.11, 1),
('V-0003575', 'GX01335', 'CERVEZA 330,0 RET.', 8888, 3520, 24.44, 1),
('V-0003805', 'GX01944', 'POLAR LIGHT', 10, 5750, 39.93, 1),
('V-0003829', 'GV02156', 'GOLDEN 350 ML', 8, 3784, 26.28, 1),
('V-0004051', 'GX01944', 'POLARCITA 222 ML', 10, 5750, 39.93, 1),
('V-0004514', 'GV02156', 'PEPSI 350 ML', 8, 3784, 26.28, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos_modulos`
--

CREATE TABLE `permisos_modulos` (
  `id_permisom` int(11) NOT NULL,
  `modulo` varchar(100) NOT NULL,
  `accion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `permisos_modulos`
--

INSERT INTO `permisos_modulos` (`id_permisom`, `modulo`, `accion`) VALUES
(1, 'inventario_insumos', 'ver_inventario'),
(2, 'inventario_insumos', 'entrada_insumos'),
(3, 'inventario_insumos', 'salida_insumos'),
(4, 'rendimiento', 'ver'),
(5, 'gestion_usuarios', 'ver_usuarios'),
(6, 'gestion_usuarios', 'crear_editar'),
(7, 'inventario_insumos', 'historial_movimientos'),
(8, 'gestion_productiva', 'registrar_produccion'),
(9, 'gestion_productiva', 'ver_produccion'),
(10, 'gestion_productiva', 'editar'),
(11, 'gestion_productiva', 'gestion_moldes'),
(12, 'gestion_productiva', 'gestion_justificantes'),
(13, 'inventario_insumos', 'gestion_insumos'),
(14, 'inventario_pantallas', 'ver_inventario'),
(15, 'inventario_pantallas', 'entrada_pantallas'),
(16, 'inventario_pantallas', 'salida_pantallas'),
(17, 'inventario_pantallas', 'historial_movimientos'),
(18, 'inventario_pantallas', 'gestion_pantallas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos_usuarios`
--

CREATE TABLE `permisos_usuarios` (
  `id_permisou` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_permisom` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `permisos_usuarios`
--

INSERT INTO `permisos_usuarios` (`id_permisou`, `id_usuario`, `id_permisom`) VALUES
(762, 17, 1),
(763, 17, 2),
(764, 17, 3),
(765, 17, 13),
(766, 17, 7),
(767, 17, 4),
(768, 17, 6),
(769, 17, 5),
(770, 17, 8),
(771, 17, 9),
(772, 17, 10),
(773, 17, 11),
(774, 17, 12),
(775, 17, 18),
(776, 17, 17),
(777, 17, 16),
(778, 17, 15),
(779, 17, 14),
(780, 18, 1),
(781, 18, 2),
(782, 18, 7),
(783, 18, 3),
(784, 18, 13),
(785, 18, 4),
(786, 18, 5),
(787, 18, 6),
(788, 18, 14),
(789, 18, 15),
(790, 18, 16),
(791, 18, 17),
(792, 18, 18),
(793, 18, 8),
(794, 18, 9),
(795, 18, 10),
(796, 18, 11),
(797, 18, 12),
(852, 13, 1),
(853, 13, 2),
(854, 13, 3),
(855, 13, 4),
(856, 13, 5),
(857, 13, 6),
(858, 13, 7),
(859, 13, 8),
(860, 13, 9),
(861, 13, 10),
(862, 13, 11),
(863, 13, 12),
(864, 13, 13),
(865, 13, 14),
(866, 13, 15),
(867, 13, 16),
(868, 13, 17),
(869, 13, 18),
(870, 14, 2),
(871, 14, 1),
(872, 14, 3),
(873, 14, 7),
(874, 14, 13),
(875, 14, 4),
(876, 14, 5),
(877, 14, 6),
(878, 14, 8),
(879, 14, 9),
(880, 14, 10),
(881, 14, 11),
(882, 14, 12),
(883, 14, 18),
(884, 14, 17),
(885, 14, 16),
(886, 14, 15),
(887, 14, 14),
(888, 15, 2),
(889, 15, 1),
(890, 15, 3),
(891, 15, 7),
(892, 15, 13),
(893, 15, 4),
(894, 15, 5),
(895, 15, 6),
(896, 15, 8),
(897, 15, 9),
(898, 15, 10),
(899, 15, 11),
(900, 15, 12),
(901, 15, 18),
(902, 15, 17),
(903, 15, 15),
(904, 15, 16),
(905, 15, 14),
(906, 16, 1),
(907, 16, 2),
(908, 16, 3),
(909, 16, 7),
(910, 16, 13),
(911, 16, 4),
(912, 16, 5),
(913, 16, 6),
(914, 16, 8),
(915, 16, 9),
(916, 16, 10),
(917, 16, 11),
(918, 16, 12),
(919, 16, 18),
(920, 16, 17),
(921, 16, 16),
(922, 16, 15),
(923, 16, 14);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `produccion_justificantes`
--

CREATE TABLE `produccion_justificantes` (
  `id_cabecera` int(11) NOT NULL,
  `id_justificante` int(11) NOT NULL,
  `modelo_molde` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `cedula` varchar(20) NOT NULL,
  `carnet_usuario` varchar(20) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(150) NOT NULL,
  `cargo` enum('administrador','operador') NOT NULL,
  `activo_usuario` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `notificaciones` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `cedula`, `carnet_usuario`, `contrasena`, `nombres`, `apellidos`, `telefono`, `correo`, `cargo`, `activo_usuario`, `creado_en`, `notificaciones`) VALUES
(13, '30670857', '111', '$argon2id$v=19$m=65536,t=3,p=4$LJKqlSKfphUrIkFff/EaSA$8F6vTjRDhHv5JZnjt1evddXMMXeLUUmsAdg/UqJrz3o', 'Daniel Alexander', 'Perez Moreno', '04167383181', 'd30670857@gmail.com', 'administrador', 1, '2026-10-11 19:30:27', 0),
(14, '30717851', '000', '$argon2id$v=19$m=65536,t=3,p=4$x/QQCA/JxHuixjEeobBEmQ$0CZI5aV04wf+KST8GKZ5wlQAzHuGFVHaceyRh8Wo7z0', 'Miguel Alexander', 'Bethancourt Briceño', '0412-1986816', 'mbethancourt2005@gmail.com', 'administrador', 1, '2026-10-19 01:02:21', 0),
(15, '30670913', '222', '$argon2id$v=19$m=65536,t=3,p=4$NeLkqwwBYzKncudy7Vju+Q$e+oWBNu1NtFuypnR+XT4/FFJ12GhhxDsfwlA0pBxykA', 'Fabio David', 'Romero Vera', '0416-3660482', 'fabioromero7809@gmail.com', 'administrador', 1, '2026-10-19 01:04:28', 0),
(16, '30535948', '333', '$argon2id$v=19$m=65536,t=3,p=4$m5xx0hIvYu5dueetuyocOg$7snVCHPBYCz4IzVrGEsKDS4OCPc3IL/NIZ9igWBZwYU', 'Jose Andrés', 'Faria Peñaloza', '412-8908379', 'josefaria1409@gmail.com', 'administrador', 1, '2026-10-19 01:06:31', 0),
(17, '25302951', '555', '$argon2id$v=19$m=65536,t=3,p=4$qS4pQOJcSQ5BlkAI+ZPsEQ$TWOC0mZbbNmKCKDEjWwGmWXLYPwWwFMyRvJPEeJ2s2g', 'Simón', 'Garzo', '0414-7543342', 'simon@gmail.com', 'administrador', 1, '2026-10-23 22:55:16', 0),
(18, '14718921', '112464', '$argon2id$v=19$m=65536,t=3,p=4$1pGZPv06bX5KQweYLPrRVg$fqnKoCr0PMslLmFPkyU3S4qYKQr/so9OV0+FH/H6ehY', 'Oswald', 'Rodríguez', '04122465082', 'oswald.rodriguez@venvidrio.com.ve', 'administrador', 1, '2026-11-04 17:58:39', 0);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `gestion_productiva_cabecera`
--
ALTER TABLE `gestion_productiva_cabecera`
  ADD PRIMARY KEY (`id_cabecera`);

--
-- Indices de la tabla `gestion_productiva_entrada`
--
ALTER TABLE `gestion_productiva_entrada`
  ADD PRIMARY KEY (`id_entrada`),
  ADD KEY `id_produccion` (`id_cabecera`),
  ADD KEY `fk_entrada_molde` (`id_molde`);

--
-- Indices de la tabla `gestion_productiva_resultado`
--
ALTER TABLE `gestion_productiva_resultado`
  ADD PRIMARY KEY (`id_resultado`),
  ADD KEY `fk_resultado_produccion` (`id_cabecera`);

--
-- Indices de la tabla `gestion_productiva_salida`
--
ALTER TABLE `gestion_productiva_salida`
  ADD PRIMARY KEY (`id_eficiencia`),
  ADD KEY `fk_salida_produccion` (`id_cabecera`),
  ADD KEY `fk_salida_molde` (`modelo_molde`);

--
-- Indices de la tabla `inventario_insumos`
--
ALTER TABLE `inventario_insumos`
  ADD PRIMARY KEY (`id_insumo`);

--
-- Indices de la tabla `inventario_insumos_entrada`
--
ALTER TABLE `inventario_insumos_entrada`
  ADD PRIMARY KEY (`id_inventario_entrada`),
  ADD KEY `id_insumo` (`id_insumo`),
  ADD KEY `idx_fecha` (`fecha`);

--
-- Indices de la tabla `inventario_insumos_salida`
--
ALTER TABLE `inventario_insumos_salida`
  ADD PRIMARY KEY (`id_inventario_salida`),
  ADD KEY `id_insumo` (`id_insumo`),
  ADD KEY `idx_fecha` (`fecha`);

--
-- Indices de la tabla `inventario_pantallas`
--
ALTER TABLE `inventario_pantallas`
  ADD PRIMARY KEY (`id_pantalla`);

--
-- Indices de la tabla `inventario_pantallas_entrada`
--
ALTER TABLE `inventario_pantallas_entrada`
  ADD PRIMARY KEY (`id_inventario_entrada`),
  ADD KEY `id_pantalla` (`id_pantalla`),
  ADD KEY `idx_fecha` (`fecha`);

--
-- Indices de la tabla `inventario_pantallas_salida`
--
ALTER TABLE `inventario_pantallas_salida`
  ADD PRIMARY KEY (`id_inventario_salida`),
  ADD KEY `id_pantalla` (`id_pantalla`),
  ADD KEY `idx_fecha` (`fecha`);

--
-- Indices de la tabla `justificantes`
--
ALTER TABLE `justificantes`
  ADD PRIMARY KEY (`id_justificante`);

--
-- Indices de la tabla `metas_rendimiento`
--
ALTER TABLE `metas_rendimiento`
  ADD PRIMARY KEY (`id_meta`),
  ADD UNIQUE KEY `uk_anio_mes` (`anio`,`mes`);

--
-- Indices de la tabla `moldes`
--
ALTER TABLE `moldes`
  ADD PRIMARY KEY (`item`);

--
-- Indices de la tabla `permisos_modulos`
--
ALTER TABLE `permisos_modulos`
  ADD PRIMARY KEY (`id_permisom`);

--
-- Indices de la tabla `permisos_usuarios`
--
ALTER TABLE `permisos_usuarios`
  ADD PRIMARY KEY (`id_permisou`),
  ADD KEY `id_ususario` (`id_usuario`),
  ADD KEY `id_permisom` (`id_permisom`);

--
-- Indices de la tabla `produccion_justificantes`
--
ALTER TABLE `produccion_justificantes`
  ADD UNIQUE KEY `id_cabecera` (`id_cabecera`,`modelo_molde`,`id_justificante`),
  ADD KEY `id_justificante` (`id_justificante`),
  ADD KEY `fk_justificantes_molde` (`modelo_molde`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `cedula` (`cedula`),
  ADD UNIQUE KEY `carnet_usuario` (`carnet_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `gestion_productiva_cabecera`
--
ALTER TABLE `gestion_productiva_cabecera`
  MODIFY `id_cabecera` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `gestion_productiva_entrada`
--
ALTER TABLE `gestion_productiva_entrada`
  MODIFY `id_entrada` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `gestion_productiva_resultado`
--
ALTER TABLE `gestion_productiva_resultado`
  MODIFY `id_resultado` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `gestion_productiva_salida`
--
ALTER TABLE `gestion_productiva_salida`
  MODIFY `id_eficiencia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `inventario_insumos`
--
ALTER TABLE `inventario_insumos`
  MODIFY `id_insumo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `inventario_insumos_entrada`
--
ALTER TABLE `inventario_insumos_entrada`
  MODIFY `id_inventario_entrada` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `inventario_insumos_salida`
--
ALTER TABLE `inventario_insumos_salida`
  MODIFY `id_inventario_salida` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `inventario_pantallas`
--
ALTER TABLE `inventario_pantallas`
  MODIFY `id_pantalla` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `inventario_pantallas_entrada`
--
ALTER TABLE `inventario_pantallas_entrada`
  MODIFY `id_inventario_entrada` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `inventario_pantallas_salida`
--
ALTER TABLE `inventario_pantallas_salida`
  MODIFY `id_inventario_salida` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `justificantes`
--
ALTER TABLE `justificantes`
  MODIFY `id_justificante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `metas_rendimiento`
--
ALTER TABLE `metas_rendimiento`
  MODIFY `id_meta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `permisos_modulos`
--
ALTER TABLE `permisos_modulos`
  MODIFY `id_permisom` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `permisos_usuarios`
--
ALTER TABLE `permisos_usuarios`
  MODIFY `id_permisou` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=924;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `gestion_productiva_entrada`
--
ALTER TABLE `gestion_productiva_entrada`
  ADD CONSTRAINT `fk_entrada_molde` FOREIGN KEY (`id_molde`) REFERENCES `moldes` (`item`) ON UPDATE CASCADE,
  ADD CONSTRAINT `gestion_productiva_entrada_ibfk_1` FOREIGN KEY (`id_cabecera`) REFERENCES `gestion_productiva_cabecera` (`id_cabecera`) ON DELETE CASCADE;

--
-- Filtros para la tabla `gestion_productiva_resultado`
--
ALTER TABLE `gestion_productiva_resultado`
  ADD CONSTRAINT `fk_resultado_produccion` FOREIGN KEY (`id_cabecera`) REFERENCES `gestion_productiva_cabecera` (`id_cabecera`) ON DELETE CASCADE;

--
-- Filtros para la tabla `gestion_productiva_salida`
--
ALTER TABLE `gestion_productiva_salida`
  ADD CONSTRAINT `fk_salida_molde` FOREIGN KEY (`modelo_molde`) REFERENCES `moldes` (`item`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_salida_produccion` FOREIGN KEY (`id_cabecera`) REFERENCES `gestion_productiva_cabecera` (`id_cabecera`) ON DELETE CASCADE;

--
-- Filtros para la tabla `inventario_insumos_entrada`
--
ALTER TABLE `inventario_insumos_entrada`
  ADD CONSTRAINT `inventario_insumos_entrada_ibfk_1` FOREIGN KEY (`id_insumo`) REFERENCES `inventario_insumos` (`id_insumo`);

--
-- Filtros para la tabla `inventario_insumos_salida`
--
ALTER TABLE `inventario_insumos_salida`
  ADD CONSTRAINT `inventario_insumos_salida_ibfk_1` FOREIGN KEY (`id_insumo`) REFERENCES `inventario_insumos` (`id_insumo`);

--
-- Filtros para la tabla `inventario_pantallas_entrada`
--
ALTER TABLE `inventario_pantallas_entrada`
  ADD CONSTRAINT `inventario_pantallas_entrada_ibfk_1` FOREIGN KEY (`id_pantalla`) REFERENCES `inventario_pantallas` (`id_pantalla`);

--
-- Filtros para la tabla `inventario_pantallas_salida`
--
ALTER TABLE `inventario_pantallas_salida`
  ADD CONSTRAINT `inventario_pantallas_salida_ibfk_1` FOREIGN KEY (`id_pantalla`) REFERENCES `inventario_pantallas` (`id_pantalla`);

--
-- Filtros para la tabla `permisos_usuarios`
--
ALTER TABLE `permisos_usuarios`
  ADD CONSTRAINT `permisos_usu
arios_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `permisos_usu
arios_ibfk_2` FOREIGN KEY (`id_permisom`) REFERENCES `permisos_modulos` (`id_permisom`);

--
-- Filtros para la tabla `produccion_justificantes`
--
ALTER TABLE `produccion_justificantes`
  ADD CONSTRAINT `fk_justificantes_molde` FOREIGN KEY (`modelo_molde`) REFERENCES `moldes` (`item`) ON UPDATE CASCADE,
  ADD CONSTRAINT `produccion_justificantes_ibfk_1` FOREIGN KEY (`id_cabecera`) REFERENCES `gestion_productiva_cabecera` (`id_cabecera`) ON DELETE CASCADE,
  ADD CONSTRAINT `produccion_justificantes_ibfk_3` FOREIGN KEY (`id_justificante`) REFERENCES `justificantes` (`id_justificante`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
