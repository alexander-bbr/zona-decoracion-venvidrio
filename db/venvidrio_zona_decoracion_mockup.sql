-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-12-2026 a las 00:19:06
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

--
-- Volcado de datos para la tabla `gestion_productiva_cabecera`
--

INSERT INTO `gestion_productiva_cabecera` (`id_cabecera`, `fecha`, `turno`, `tecnico`, `cant_envases_d1`, `cant_envases_d2`, `cant_envases_d3`, `cant_envases_d4`, `total_envases`, `total_gruesas`, `grupo`, `tipo_turno`) VALUES
(1, '2026-09-01', 1, 'MIGUEL BETHANCOURT', 50000, 10000, 0, 0, 60000, 416.67, 'A', '2 Turnos'),
(2, '2026-09-02', 1, 'DANIEL PÉREZ', 50000, 55600, 0, 0, 105600, 733.33, 'A', '2 Turnos'),
(3, '2026-09-03', 1, 'DANIEL PÉREZ', 15000, 10000, 0, 0, 25000, 173.61, 'A', '3 Turnos'),
(4, '2026-09-04', 2, 'MIGUEL BETHANCOURT', 15000, 20000, 0, 0, 35000, 243.06, 'B', '3 Turnos'),
(5, '2026-09-05', 3, 'FABIO ROMERO', 30000, 15000, 0, 0, 45000, 312.50, 'C', '3 Turnos'),
(6, '2026-09-06', 3, 'FABIO ROMERO', 15000, 10000, 0, 0, 25000, 173.61, 'B', '3 Turnos'),
(7, '2026-09-07', 1, 'MIGUEL BETHANCOURT', 30000, 10000, 0, 0, 40000, 277.78, 'B', '2 Turnos'),
(8, '2026-09-08', 1, 'DANIEL PÉREZ', 9000, 5000, 0, 0, 14000, 97.22, 'A', '2 Turnos'),
(9, '2026-09-09', 2, 'DANIEL PÉREZ', 10000, 10000, 0, 0, 20000, 138.89, 'B', '3 Turnos'),
(10, '2026-09-10', 1, 'MIGUEL BETHANCOURT', 50000, 25000, 0, 0, 75000, 520.83, 'A', '2 Turnos'),
(11, '2026-09-11', 1, 'JOSE FARIA', 20000, 20000, 0, 0, 40000, 277.78, 'A', '2 Turnos'),
(12, '2026-09-12', 1, 'JOSE FARIA', 50000, 50000, 0, 0, 100000, 694.44, 'B', '2 Turnos'),
(13, '2026-09-13', 3, 'JOSE FARIA', 25000, 15000, 0, 0, 40000, 277.78, 'D', '3 Turnos'),
(14, '2026-09-14', 2, 'JOSE FARIA', 10000, 0, 0, 0, 10000, 69.44, 'B', '2 Turnos'),
(15, '2026-09-15', 1, 'FABIO ROMERO', 90000, 10000, 0, 0, 100000, 694.44, 'B', '2 Turnos'),
(16, '2026-09-16', 1, 'MIGUEL BETHANCOURT', 47500, 13000, 0, 0, 60500, 420.14, 'B', '3 Turnos'),
(17, '2026-09-17', 3, 'DANIEL PÉREZ', 25000, 25000, 0, 0, 50000, 347.22, 'D', '3 Turnos'),
(18, '2026-09-18', 3, 'DANIEL PÉREZ', 29050, 18000, 0, 0, 47050, 326.74, 'C', '3 Turnos'),
(19, '2026-09-19', 1, 'FABIO ROMERO', 32000, 8000, 0, 0, 40000, 277.78, 'C', '2 Turnos'),
(20, '2026-09-20', 1, 'MIGUEL BETHANCOURT', 105600, 0, 0, 0, 105600, 733.33, 'A', '2 Turnos'),
(21, '2026-09-21', 1, 'JOSE FARIA', 98000, 0, 0, 0, 98000, 680.56, 'B', '2 Turnos'),
(22, '2026-09-22', 1, 'MIGUEL BETHANCOURT', 105000, 0, 0, 0, 105000, 729.17, 'A', '2 Turnos'),
(23, '2026-09-23', 1, 'MIGUEL BETHANCOURT', 58000, 0, 0, 0, 58000, 402.78, 'A', '2 Turnos'),
(24, '2026-09-24', 1, 'FABIO ROMERO', 10000, 0, 0, 0, 10000, 69.44, 'B', '2 Turnos'),
(25, '2026-09-25', 1, 'FABIO ROMERO', 67000, 0, 0, 0, 67000, 465.28, 'A', '2 Turnos'),
(26, '2026-09-26', 2, 'FABIO ROMERO', 27000, 0, 0, 0, 27000, 187.50, 'D', '3 Turnos'),
(27, '2026-09-27', 1, 'JOSE FARIA', 200000, 0, 0, 0, 200000, 1388.89, 'A', '2 Turnos'),
(28, '2026-09-28', 2, 'JOSE FARIA', 98000, 0, 0, 0, 98000, 680.56, 'A', '2 Turnos'),
(29, '2026-09-29', 2, 'MIGUEL BETHANCOURT', 225000, 0, 0, 0, 225000, 1562.50, 'B', '3 Turnos'),
(30, '2026-09-30', 1, 'DANIEL PÉREZ', 100000, 0, 0, 0, 100000, 694.44, 'A', '2 Turnos'),
(31, '2026-10-13', 1, 'DANIEL PÉREZ', 10000, 0, 0, 0, 10000, 69.44, 'A', '2 Turnos'),
(32, '2026-11-04', 3, 'MIGUEL ALEXANDER', 200000, 0, 0, 0, 200000, 1388.89, 'D', '3 Turnos'),
(33, '2026-11-04', 1, 'OSWALD', 0, 0, 25000, 23000, 48000, 333.33, 'A', '2 Turnos');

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

--
-- Volcado de datos para la tabla `gestion_productiva_entrada`
--

INSERT INTO `gestion_productiva_entrada` (`id_entrada`, `id_cabecera`, `maquina`, `cant_envases`, `hora_entrada`, `id_molde`) VALUES
(338, 1, 1, 50000, '00:00', 'V-0003575'),
(339, 1, 2, 10000, '00:00', 'V-0004514'),
(358, 3, 1, 15000, '00:00', 'V-0003575'),
(359, 3, 2, 10000, '00:00', 'V-0003575'),
(360, 4, 1, 15000, '00:00', 'V-0004514'),
(361, 4, 2, 20000, '00:00', 'V-0003575'),
(364, 6, 1, 15000, '16:54', 'V-0003805'),
(365, 6, 2, 10000, '18:54', 'V-0003805'),
(366, 7, 1, 30000, '15:14', 'V-0003575'),
(367, 7, 2, 10000, '18:15', 'V-0003829'),
(370, 9, 1, 10000, '20:33', 'V-0003829'),
(371, 9, 2, 10000, '18:33', 'V-0003575'),
(372, 10, 1, 50000, '09:11', 'V-0003575'),
(373, 10, 2, 25000, '09:14', 'V-0004514'),
(374, 11, 1, 20000, '10:19', 'V-0003575'),
(375, 11, 2, 20000, '10:19', 'V-0003575'),
(378, 5, 1, 30000, '00:00', 'V-0003829'),
(379, 5, 2, 15000, '00:00', 'V-0004051'),
(380, 2, 1, 50000, '19:09', 'V-0003575'),
(381, 2, 2, 55600, '19:09', 'V-0003575'),
(382, 8, 1, 9000, '18:18', 'V-0004514'),
(383, 8, 2, 5000, '19:18', 'V-0004514'),
(384, 13, 1, 25000, '22:34', 'V-0003805'),
(385, 13, 2, 15000, '22:34', 'V-0003805'),
(386, 14, 1, 10000, '10:36', 'V-0003829'),
(387, 15, 1, 90000, '10:37', 'V-0003575'),
(388, 15, 2, 10000, '10:37', 'V-0003575'),
(389, 12, 1, 50000, '10:31', 'V-0004051'),
(390, 12, 2, 50000, '10:31', 'V-0004051'),
(391, 16, 1, 47500, '10:38', 'V-0003575'),
(392, 16, 2, 13000, '10:38', 'V-0003575'),
(395, 17, 1, 25000, '22:40', 'V-0004051'),
(396, 17, 2, 25000, '22:40', 'V-0004051'),
(397, 18, 1, 29050, '10:42', 'V-0003575'),
(398, 18, 2, 18000, '10:42', 'V-0003575'),
(399, 19, 1, 32000, '10:42', 'V-0003575'),
(400, 19, 2, 8000, '10:43', 'V-0003575'),
(401, 20, 1, 105600, '00:00', 'V-0003575'),
(403, 21, 1, 98000, '12:45', 'V-0003575'),
(404, 22, 1, 105000, '00:00', 'V-0003829'),
(405, 23, 1, 58000, '10:50', 'V-0003575'),
(406, 24, 1, 10000, '00:00', 'V-0003805'),
(407, 25, 1, 67000, '00:00', 'V-0003575'),
(408, 26, 1, 27000, '22:54', 'V-0003575'),
(409, 27, 1, 200000, '00:00', 'V-0003805'),
(410, 28, 1, 98000, '00:00', 'V-0004514'),
(411, 29, 1, 75000, '10:57', 'V-0003829'),
(412, 29, 1, 150000, '22:57', 'V-0004514'),
(419, 30, 1, 100000, '22:59', 'V-0003575'),
(429, 31, 1, 10000, '00:00', 'V-0003575'),
(440, 32, 1, 200000, '09:49', 'V-0003575'),
(443, 33, 3, 25000, '06:00', 'V-0004051'),
(444, 33, 4, 23000, '06:00', 'V-0004051');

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

--
-- Volcado de datos para la tabla `gestion_productiva_resultado`
--

INSERT INTO `gestion_productiva_resultado` (`id_resultado`, `id_cabecera`, `total_gruesas_lisas`, `total_envases_lisos`, `total_gruesas_decoradas`, `total_envases_decorados`, `total_envases_perdidos`, `total_gruesas_perdidas`, `eficiencia_productiva`, `deficiencia_productiva`, `observaciones`) VALUES
(289, 1, 48.89, 7040, 349.56, 50336, 9664, 67.11, 83.89, 16.11, 'TUTU'),
(290, 2, 24.44, 3520, 708.89, 102080, 3520, 24.44, 96.67, 3.33, 'Estoy probando el nuevo guardado'),
(291, 3, 122.22, 17600, 171.11, 24640, 360, 2.50, 98.56, 1.44, 'ggg'),
(292, 4, 78.83, 11352, 234.67, 33792, 1208, 8.39, 96.55, 3.45, ''),
(293, 5, 66.21, 9534, 291.11, 41920, 3080, 21.39, 93.16, 6.84, ''),
(294, 6, 39.93, 5750, 159.72, 23000, 2000, 13.89, 92.00, 8.00, ''),
(295, 7, 0.00, 0, 255.44, 36784, 3216, 22.33, 91.96, 8.04, 'dd'),
(296, 8, 0.00, 0, 78.83, 11352, 2648, 18.39, 81.09, 18.91, ''),
(297, 9, 0.00, 0, 129.56, 18656, 1344, 9.33, 93.28, 6.72, ''),
(298, 10, 0.00, 0, 475.44, 68464, 6536, 45.39, 91.29, 8.71, 'Posibles daños'),
(299, 11, 0.00, 0, 244.44, 35200, 4800, 33.33, 88.00, 12.00, ''),
(300, 12, 119.79, 17250, 598.96, 86250, 13750, 95.49, 86.25, 13.75, ''),
(301, 13, 0.00, 0, 199.65, 28750, 11250, 78.13, 71.88, 28.13, ''),
(302, 14, 0.00, 0, 52.56, 7568, 2432, 16.89, 75.68, 24.32, ''),
(303, 15, 244.44, 35200, 611.11, 88000, 12000, 83.33, 88.00, 12.00, ''),
(304, 16, 48.89, 7040, 415.56, 59840, 660, 4.58, 98.91, 1.09, ''),
(305, 17, 678.82, 97750, 319.44, 46000, 4000, 27.78, 92.00, 8.00, 'Alta cantidad de Producción Lisa por exceso de carga de Zona Caliente'),
(306, 18, 0.00, 0, 317.78, 45760, 1290, 8.96, 97.26, 2.74, ''),
(307, 19, 0.00, 0, 268.89, 38720, 1280, 8.89, 96.80, 3.20, ''),
(308, 20, 0.00, 0, 733.33, 105600, 0, 0.00, 100.00, 0.00, 'Tuvimos 100% de eficiencia de decoración. Ha sido un éxito rotundo'),
(309, 21, 0.00, 0, 611.11, 88000, 10000, 69.44, 89.80, 10.20, ''),
(310, 22, 210.22, 30272, 656.94, 94600, 10400, 72.22, 90.10, 9.90, ''),
(311, 23, 0.00, 0, 97.78, 14080, 43920, 305.00, 24.28, 75.72, 'Ocurrieron diferentes problemas durante el proceso de decoración'),
(312, 24, 39.93, 5750, 39.93, 5750, 4250, 29.51, 57.50, 42.50, ''),
(313, 25, 73.33, 10560, 366.67, 52800, 14200, 98.61, 78.81, 21.19, ''),
(314, 26, 24.44, 3520, 171.11, 24640, 2360, 16.39, 91.26, 8.74, ''),
(315, 27, 0.00, 0, 1357.64, 195500, 4500, 31.25, 97.75, 2.25, ''),
(316, 28, 367.89, 52976, 656.94, 94600, 3400, 23.61, 96.53, 3.47, ''),
(317, 29, 394.17, 56760, 1445.28, 208120, 16880, 117.22, 92.50, 7.50, ''),
(318, 30, 122.22, 17600, 48.89, 7040, 92960, 645.56, 7.04, 92.96, ''),
(319, 31, 146.67, 21120, 48.89, 7040, 2960, 20.56, 70.40, 29.60, 'jiji'),
(320, 32, 244.44, 35200, 1222.22, 176000, 24000, 166.67, 88.00, 12.00, 'Probandoooo uy'),
(321, 33, 39.93, 5750, 319.44, 46000, 2000, 13.89, 95.83, 4.17, '');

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

--
-- Volcado de datos para la tabla `gestion_productiva_salida`
--

INSERT INTO `gestion_productiva_salida` (`id_eficiencia`, `id_cabecera`, `total_paletas_molde`, `cant_paletas_lisas`, `cant_camadas_lisas`, `cant_envases_lisas`, `cant_gruesas_lisas`, `cant_paletas_decoradas`, `cant_camadas_decoradas`, `cant_envases_decoradas`, `cant_gruesas_decoradas`, `modelo_molde`) VALUES
(700, 1, 12, 2, 16, 7040, 48.89, 10, 80, 35200, 244.44, 'V-0003575'),
(701, 1, 4, 0, 0, 0, 0.00, 4, 32, 15136, 105.11, 'V-0004514'),
(715, 3, 12, 5, 40, 17600, 122.22, 7, 56, 24640, 171.11, 'V-0003575'),
(716, 4, 11, 3, 24, 11352, 78.83, 8, 64, 30272, 210.22, 'V-0004514'),
(717, 4, 1, 0, 0, 0, 0.00, 1, 8, 3520, 24.44, 'V-0003575'),
(720, 6, 5, 1, 10, 5750, 39.93, 4, 40, 23000, 159.72, 'V-0003805'),
(721, 7, 4, 0, 0, 0, 0.00, 4, 32, 14080, 97.78, 'V-0003575'),
(722, 7, 6, 0, 0, 0, 0.00, 6, 48, 22704, 157.67, 'V-0003829'),
(724, 9, 4, 0, 0, 0, 0.00, 4, 32, 15136, 105.11, 'V-0003829'),
(725, 9, 1, 0, 0, 0, 0.00, 1, 8, 3520, 24.44, 'V-0003575'),
(726, 10, 13, 0, 0, 0, 0.00, 13, 104, 45760, 317.78, 'V-0003575'),
(727, 10, 6, 0, 0, 0, 0.00, 6, 48, 22704, 157.67, 'V-0004514'),
(728, 11, 10, 0, 0, 0, 0.00, 10, 80, 35200, 244.44, 'V-0003575'),
(730, 5, 6, 1, 8, 3784, 26.28, 5, 40, 18920, 131.39, 'V-0003829'),
(731, 5, 5, 1, 10, 5750, 39.93, 4, 40, 23000, 159.72, 'V-0004051'),
(732, 2, 30, 1, 8, 3520, 24.44, 29, 232, 102080, 708.89, 'V-0003575'),
(733, 8, 3, 0, 0, 0, 0.00, 3, 24, 11352, 78.83, 'V-0004514'),
(734, 13, 5, 0, 0, 0, 0.00, 5, 50, 28750, 199.65, 'V-0003805'),
(735, 14, 2, 0, 0, 0, 0.00, 2, 16, 7568, 52.56, 'V-0003829'),
(736, 15, 35, 10, 80, 35200, 244.44, 25, 200, 88000, 611.11, 'V-0003575'),
(737, 12, 18, 3, 30, 17250, 119.79, 15, 150, 86250, 598.96, 'V-0004051'),
(738, 16, 19, 2, 16, 7040, 48.89, 17, 136, 59840, 415.56, 'V-0003575'),
(740, 17, 25, 17, 170, 97750, 678.82, 8, 80, 46000, 319.44, 'V-0004051'),
(741, 18, 13, 0, 0, 0, 0.00, 13, 104, 45760, 317.78, 'V-0003575'),
(742, 19, 11, 0, 0, 0, 0.00, 11, 88, 38720, 268.89, 'V-0003575'),
(743, 20, 30, 0, 0, 0, 0.00, 30, 240, 105600, 733.33, 'V-0003575'),
(745, 21, 25, 0, 0, 0, 0.00, 25, 200, 88000, 611.11, 'V-0003575'),
(746, 22, 33, 8, 64, 30272, 210.22, 25, 200, 94600, 656.94, 'V-0003829'),
(747, 23, 4, 0, 0, 0, 0.00, 4, 32, 14080, 97.78, 'V-0003575'),
(748, 24, 2, 1, 10, 5750, 39.93, 1, 10, 5750, 39.93, 'V-0003805'),
(749, 25, 18, 3, 24, 10560, 73.33, 15, 120, 52800, 366.67, 'V-0003575'),
(750, 26, 8, 1, 8, 3520, 24.44, 7, 56, 24640, 171.11, 'V-0003575'),
(751, 27, 34, 0, 0, 0, 0.00, 34, 340, 195500, 1357.64, 'V-0003805'),
(752, 28, 39, 14, 112, 52976, 367.89, 25, 200, 94600, 656.94, 'V-0004514'),
(753, 29, 20, 2, 16, 7568, 52.56, 18, 144, 68112, 473.00, 'V-0003829'),
(754, 29, 50, 13, 104, 49192, 341.61, 37, 296, 140008, 972.28, 'V-0004514'),
(761, 30, 7, 5, 40, 17600, 122.22, 2, 16, 7040, 48.89, 'V-0003575'),
(770, 31, 8, 6, 53328, 21120, 146.67, 2, 17776, 7040, 48.89, 'V-0003575'),
(777, 32, 60, 10, 88880, 35200, 244.44, 50, 444400, 176000, 1222.22, 'V-0003575'),
(779, 33, 9, 1, 10, 5750, 39.93, 8, 80, 46000, 319.44, 'V-0004051');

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
(1, 'Pintura', 1, 'lote001', 'SM 00-0200VT38 Blanco', 'Kilogramo', 100.00, 50.00, 1),
(2, 'Pintura', 1, 'lote001', 'SM 00-2208  - VT azul pepsi', 'Kilogramo', 100.00, 50.00, 1),
(3, 'Pintura', 1, 'lote001', 'SM 00-8255  - TA Rojo', 'Kilogramo', 100.00, 50.00, 1),
(4, 'Malla', 0, NULL, 'Malla 230', 'Rollo', 100.00, 50.00, 1),
(5, 'Malla', 0, NULL, 'Malla 220', 'Rollo', 100.00, 50.00, 1),
(6, 'Malla', 0, NULL, 'Malla 200', 'Rollo', 100.00, 50.00, 1),
(7, 'Malla', 0, NULL, 'Malla 165', 'Rollo', 100.00, 50.00, 1),
(8, 'Malla', 0, NULL, 'Malla 180', 'Rollo', 100.00, 50.00, 1),
(9, 'Malla', 0, NULL, 'Malla 160', 'Rollo', 100.00, 50.00, 1),
(10, 'Malla', 0, NULL, 'Malla 325', 'Rollo', 100.00, 50.00, 1),
(11, 'Goma', 0, NULL, 'Goma - Decoracion', 'N/A', 100.00, 50.00, 1),
(12, 'Emulsion', 0, NULL, 'Emulsion Foteco', '(4Kg)', 100.00, 50.00, 1),
(13, 'Emulsion', 0, NULL, 'Emulsion Ferro', '(10Kg)', 100.00, 50.00, 1),
(14, 'Lecitina', 0, NULL, 'Lecitina de Soya', 'Pipa', 100.00, 50.00, 1),
(15, 'Pega', 0, NULL, 'Pega Hercules (Amarilla)', 'Galon', 100.00, 50.00, 1),
(16, 'Tirro', 0, NULL, 'Tirro 1\"', 'N/A', 100.00, 50.00, 1),
(17, 'Tirro', 0, NULL, 'Tirro 2\"', 'N/A', 100.00, 50.00, 1),
(18, 'cinta', 0, NULL, 'Cinta Plástica de 2\"', 'N/A', 40.00, 50.00, 1),
(19, 'Dicromato', 0, NULL, 'Dicromato de Potacio', 'N/A', 100.00, 50.00, 1),
(20, 'Fleje', 0, NULL, 'Fleje 1718', 'Rollo', 100.00, 50.00, 1),
(21, 'Stretch', 0, NULL, 'Stretch-23-micras', 'Kilogramo', 100.00, 50.00, 1),
(22, 'Cap-Sheet', 0, NULL, 'Cap-Sheet', 'Kilogramo', 5.00, 50.00, 1),
(23, 'Plástico Termo', 0, NULL, 'TERMOENCOGIBLE DE 24\"', 'Kilogramo', 100.00, 50.00, 1),
(24, 'Plástico Termo', 0, NULL, 'TERMOENCOGIBLE DE 28\"', 'Kilogramo', 100.00, 50.00, 1),
(25, 'prueba', 0, NULL, 'ggg', 'string', 100.00, 50.00, 0),
(26, 'emulsion', 0, NULL, 'emulsion saati', 'galon', 8.00, 3.00, 1);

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

--
-- Volcado de datos para la tabla `inventario_insumos_entrada`
--

INSERT INTO `inventario_insumos_entrada` (`id_inventario_entrada`, `id_insumo`, `lote`, `fecha`, `encargado`, `turno`, `grupo`, `cantidad`) VALUES
(1, 1, 'lote001', '2026-09-13 13:50:29', 'string', 'string', 'string', 5.05),
(2, 2, 'lote001', '2026-09-13 14:15:49', 'string', 'string', 'string', 50.80),
(3, 1, 'lote001', '2026-09-14 15:22:31', '222', 'Turno 1', 'Grupo A', 150.55),
(4, 22, NULL, '2026-09-25 18:30:30', '222', 'Turno 1', 'Grupo A', 1.00),
(5, 22, NULL, '2026-09-25 18:31:44', '222', 'Turno 1', 'Grupo A', 50.00),
(6, 22, NULL, '2026-10-18 14:33:26', '222', 'Turno 1', 'Grupo A', 60.00),
(7, 22, NULL, '2026-10-25 13:41:22', 'Javier', 'Turno 1', 'Grupo A', 105.00),
(8, 26, NULL, '2026-11-04 14:36:37', 'olwald', 'Turno 1', 'Grupo A', 8.00);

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

--
-- Volcado de datos para la tabla `inventario_insumos_salida`
--

INSERT INTO `inventario_insumos_salida` (`id_inventario_salida`, `id_insumo`, `lote`, `fecha`, `encargado`, `turno`, `grupo`, `cantidad`) VALUES
(1, 1, 'lote001', '2026-09-13 13:51:40', 'string', 'string', 'string', 1.05),
(2, 2, 'lote001', '2026-09-13 14:16:20', 'string', 'string', 'string', 10.86),
(3, 1, 'lote001', '2026-09-14 15:24:57', '222', 'Turno 2', 'Grupo A', 34.00),
(4, 22, NULL, '2026-09-25 18:32:16', '222', 'Turno 1', 'Grupo A', 2.00),
(5, 22, NULL, '2026-10-18 14:32:08', '222', 'Turno 1', 'Grupo A', 60.00),
(6, 22, NULL, '2026-10-25 13:48:05', 'Miguel', 'Turno 1', 'Grupo A', 200.00),
(7, 18, NULL, '2026-11-29 18:23:56', 'daniel', 'Turno 1', 'Grupo A', 60.00);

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
(6, 'Pantalla Polar Light', 'Diseño para decoración de botella Polar Light', 'Cuerpo Blanco', 14, 10, 1, 1),
(7, 'Pantalla Polarcita 222 ML', 'Diseño para decoración de botella Polarcita 222 ML', 'Malla 120T', 10, 10, 1, 1),
(8, 'Pantalla Golden 350 ML', 'Diseño para decoración de botella Golden 350 ML', 'Malla 150T', 0, 10, 1, 1),
(9, 'Pantalla Pepsi 350 ML', 'Diseño para decoración de botella Pepsi 350 ML', 'Malla 150T', 0, 10, 1, 1),
(10, 'Pantalla Cerveza 330 RET', 'Diseño para decoración de botella Cerveza 330 RET', 'Malla 90T', 0, 10, 1, 1);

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

--
-- Volcado de datos para la tabla `inventario_pantallas_entrada`
--

INSERT INTO `inventario_pantallas_entrada` (`id_inventario_entrada`, `id_pantalla`, `fecha`, `encargado`, `turno`, `grupo`, `cantidad`) VALUES
(1, 6, '2026-10-09 21:42:57', 'string', 'string', 'string', 50),
(2, 7, '2026-10-09 21:43:09', 'string', 'string', 'string', 50),
(3, 6, '2026-10-12 19:16:37', '222', 'Turno 1', 'Grupo A', 50),
(4, 8, '2026-10-12 19:16:58', '222', 'Turno 2', 'Grupo C', 50),
(5, 6, '2026-10-25 15:43:06', 'Miguel Bethancourt', 'Turno 1', 'Grupo A', 9),
(6, 6, '2026-11-04 14:59:30', 'oswald', 'Turno 1', 'Grupo A', 5),
(7, 7, '2026-11-04 15:03:38', 'g', 'Turno 2', 'Grupo B', 10);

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

--
-- Volcado de datos para la tabla `inventario_pantallas_salida`
--

INSERT INTO `inventario_pantallas_salida` (`id_inventario_salida`, `id_pantalla`, `fecha`, `encargado`, `turno`, `grupo`, `cantidad`) VALUES
(1, 6, '2026-10-09 21:43:28', 'string', 'string', 'string', 0),
(2, 6, '2026-10-09 21:43:42', 'string', 'string', 'string', 30),
(3, 7, '2026-10-09 21:43:48', 'string', 'string', 'string', 30);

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
(1, 2026, 'enero', 85.00, 0),
(2, 2026, 'febrero', 92.00, 0),
(3, 2026, 'marzo', 93.00, 0),
(4, 2026, 'abril', 87.00, 0),
(5, 2026, 'mayo', 75.00, 0),
(6, 2026, 'junio', 85.00, 0),
(7, 2026, 'julio', 80.00, 0),
(8, 2026, 'agosto', 78.00, 0),
(9, 2026, 'septiembre', 95.00, 0),
(10, 2026, 'octubre', 76.00, 0),
(11, 2026, 'noviembre', 89.00, 0),
(12, 2026, 'diciembre', 95.00, 1);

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
('V-0000001', 'Polar', 'Molde de Prueba', 20, 20, 0.14, 0),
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
(834, 15, 2),
(835, 15, 1),
(836, 15, 3),
(837, 15, 7),
(838, 15, 13),
(839, 15, 4),
(840, 15, 5),
(841, 15, 6),
(842, 15, 8),
(843, 15, 9),
(844, 15, 10),
(845, 15, 11),
(846, 15, 12),
(847, 15, 18),
(848, 15, 17),
(849, 15, 15),
(850, 15, 16),
(851, 15, 14),
(852, 16, 1),
(853, 16, 2),
(854, 16, 3),
(855, 16, 7),
(856, 16, 13),
(857, 16, 4),
(858, 16, 5),
(859, 16, 6),
(860, 16, 8),
(861, 16, 9),
(862, 16, 10),
(863, 16, 11),
(864, 16, 12),
(865, 16, 18),
(866, 16, 17),
(867, 16, 16),
(868, 16, 15),
(869, 16, 14),
(906, 13, 1),
(907, 13, 2),
(908, 13, 3),
(909, 13, 4),
(910, 13, 5),
(911, 13, 6),
(912, 13, 7),
(913, 13, 8),
(914, 13, 9),
(915, 13, 10),
(916, 13, 11),
(917, 13, 12),
(918, 13, 13),
(919, 13, 14),
(920, 13, 15),
(921, 13, 16),
(922, 13, 17),
(923, 13, 18),
(942, 14, 2),
(943, 14, 1),
(944, 14, 3),
(945, 14, 7),
(946, 14, 13),
(947, 14, 4),
(948, 14, 5),
(949, 14, 6),
(950, 14, 8),
(951, 14, 9),
(952, 14, 10),
(953, 14, 11),
(954, 14, 12),
(955, 14, 18),
(956, 14, 17),
(957, 14, 16),
(958, 14, 15),
(959, 14, 14);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `produccion_justificantes`
--

CREATE TABLE `produccion_justificantes` (
  `id_cabecera` int(11) NOT NULL,
  `id_justificante` int(11) NOT NULL,
  `modelo_molde` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `produccion_justificantes`
--

INSERT INTO `produccion_justificantes` (`id_cabecera`, `id_justificante`, `modelo_molde`) VALUES
(1, 4, 'V-0003575'),
(2, 5, 'V-0003575'),
(10, 1, 'V-0003575'),
(10, 5, 'V-0004514'),
(11, 3, 'V-0003575'),
(12, 2, 'V-0004051'),
(13, 1, 'V-0003805'),
(14, 4, 'V-0003829'),
(15, 2, 'V-0003575'),
(16, 3, 'V-0003575'),
(17, 1, 'V-0004051'),
(21, 3, 'V-0003575'),
(23, 1, 'V-0003575'),
(23, 2, 'V-0003575'),
(23, 3, 'V-0003575'),
(23, 4, 'V-0003575'),
(25, 5, 'V-0003575'),
(27, 1, 'V-0003805'),
(30, 3, 'V-0003575'),
(32, 3, 'V-0003575'),
(32, 5, 'V-0003575'),
(33, 3, 'V-0004051');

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
(13, '30670857', '111', '$argon2id$v=19$m=65536,t=3,p=4$Q3u6fMBXG8gEHQIhfGUojg$Drm1LW+20g2J02h0dyKaQEoNoYJ8+oNb1zDS19NnQuI', 'Daniel Alexander', 'Pérez Moreno', '04167383181', 'd30670857@gmail.com', 'administrador', 1, '2026-10-11 19:30:27', 0),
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
  MODIFY `id_cabecera` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `gestion_productiva_entrada`
--
ALTER TABLE `gestion_productiva_entrada`
  MODIFY `id_entrada` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=445;

--
-- AUTO_INCREMENT de la tabla `gestion_productiva_resultado`
--
ALTER TABLE `gestion_productiva_resultado`
  MODIFY `id_resultado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=322;

--
-- AUTO_INCREMENT de la tabla `gestion_productiva_salida`
--
ALTER TABLE `gestion_productiva_salida`
  MODIFY `id_eficiencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=780;

--
-- AUTO_INCREMENT de la tabla `inventario_insumos`
--
ALTER TABLE `inventario_insumos`
  MODIFY `id_insumo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `inventario_insumos_entrada`
--
ALTER TABLE `inventario_insumos_entrada`
  MODIFY `id_inventario_entrada` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `inventario_insumos_salida`
--
ALTER TABLE `inventario_insumos_salida`
  MODIFY `id_inventario_salida` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `inventario_pantallas`
--
ALTER TABLE `inventario_pantallas`
  MODIFY `id_pantalla` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `inventario_pantallas_entrada`
--
ALTER TABLE `inventario_pantallas_entrada`
  MODIFY `id_inventario_entrada` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `inventario_pantallas_salida`
--
ALTER TABLE `inventario_pantallas_salida`
  MODIFY `id_inventario_salida` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `justificantes`
--
ALTER TABLE `justificantes`
  MODIFY `id_justificante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `metas_rendimiento`
--
ALTER TABLE `metas_rendimiento`
  MODIFY `id_meta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `permisos_modulos`
--
ALTER TABLE `permisos_modulos`
  MODIFY `id_permisom` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `permisos_usuarios`
--
ALTER TABLE `permisos_usuarios`
  MODIFY `id_permisou` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=960;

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
