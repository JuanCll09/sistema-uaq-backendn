-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 18, 2025 at 09:47 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `uaq_sistema`
--

-- --------------------------------------------------------

--
-- Table structure for table `Aulas`
--

CREATE TABLE `Aulas` (
  `aula_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `edificio` varchar(100) DEFAULT NULL,
  `capacidad` int(11) DEFAULT 0,
  `tipo` enum('aula','laboratorio','auditorio') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Aulas`
--

INSERT INTO `Aulas` (`aula_id`, `nombre`, `edificio`, `capacidad`, `tipo`) VALUES
(1, 'A01', 'Edificio A', 25, 'aula'),
(5, 'A10', 'Edificio A', 25, 'aula'),
(6, 'Lab Computo D02', 'Edificio D', 30, 'laboratorio'),
(7, 'Lab Electrónica D01', 'Edificio D', 25, 'laboratorio'),
(8, 'Auditorio Principal', 'Auditoría ', 130, 'auditorio'),
(9, 'A22', 'Edificio A', 25, 'aula'),
(10, 'A18', 'Edificio A', 25, 'aula'),
(11, 'C04', 'Innovación ', 30, 'aula');

-- --------------------------------------------------------

--
-- Table structure for table `Calificaciones`
--

CREATE TABLE `Calificaciones` (
  `calificacion_id` int(11) NOT NULL,
  `inscripcion_id` int(11) NOT NULL,
  `calificacion` decimal(4,2) NOT NULL,
  `comentarios` text DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Calificaciones`
--

INSERT INTO `Calificaciones` (`calificacion_id`, `inscripcion_id`, `calificacion`, `comentarios`, `fecha_registro`) VALUES
(38, 3, 10.00, 'Buen Desempeño', '2025-11-17 19:50:35'),
(41, 7, 10.00, 'Buen desempeño', '2025-11-17 21:46:28');

-- --------------------------------------------------------

--
-- Table structure for table `Clases`
--

CREATE TABLE `Clases` (
  `clase_id` int(11) NOT NULL,
  `aula_id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `docente_id` int(11) NOT NULL,
  `dia` enum('Lunes','Martes','Miércoles','Jueves','Viernes','Sabado') NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Clases`
--

INSERT INTO `Clases` (`clase_id`, `aula_id`, `materia_id`, `docente_id`, `dia`, `hora_inicio`, `hora_fin`) VALUES
(4, 1, 3, 14, 'Lunes', '09:00:00', '11:00:00'),
(5, 9, 4, 2, 'Lunes', '07:00:00', '09:00:00'),
(6, 6, 8, 16, 'Lunes', '13:00:00', '15:00:00'),
(7, 11, 5, 20, 'Lunes', '11:00:00', '13:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `Inscripciones`
--

CREATE TABLE `Inscripciones` (
  `inscripcion_id` int(11) NOT NULL,
  `alumno_id` int(11) NOT NULL,
  `clase_id` int(11) NOT NULL,
  `fecha_inscripcion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Inscripciones`
--

INSERT INTO `Inscripciones` (`inscripcion_id`, `alumno_id`, `clase_id`, `fecha_inscripcion`) VALUES
(3, 3, 4, '2025-11-17 19:49:56'),
(4, 19, 5, '2025-11-17 21:36:38'),
(5, 19, 4, '2025-11-17 21:36:40'),
(6, 19, 6, '2025-11-17 21:36:41'),
(7, 19, 7, '2025-11-17 21:43:30');

-- --------------------------------------------------------

--
-- Table structure for table `Materias`
--

CREATE TABLE `Materias` (
  `materia_id` int(11) NOT NULL,
  `clave` varchar(20) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `semestre` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Materias`
--

INSERT INTO `Materias` (`materia_id`, `clave`, `nombre`, `semestre`) VALUES
(1, 'FIS-301', 'Física ', 5),
(3, 'MAT-101', 'Cálculo Diferencial', 1),
(4, 'INFO-501', 'Programación Avanzada', 5),
(5, 'POO-101', 'Programación Orientada a Objetos', 2),
(6, 'RED-201', 'Redes', 3),
(7, 'ELE-150', 'Electrónica', 2),
(8, 'WEB-210', 'Desarrollo Web', 3),
(9, 'DHU-100', 'Desarrollo Humano', 1),
(10, 'CON-120', 'Contabilidad', 1),
(11, 'ALG-101', 'Álgebra', 1),
(12, 'ING-101', 'Inglés', 1),
(13, 'DEP-101', 'Deportes I', 1),
(14, 'DEP-102', 'Deportes II', 2),
(15, 'BD-301', 'Base de Datos', 3);

-- --------------------------------------------------------

--
-- Table structure for table `Notificaciones`
--

CREATE TABLE `Notificaciones` (
  `notificacion_id` int(11) NOT NULL,
  `creador_id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `mensaje` text NOT NULL,
  `tipo` enum('Advertencia','Informacion','Exito') NOT NULL DEFAULT 'Informacion',
  `destinatarios_desc` text DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Notificaciones`
--

INSERT INTO `Notificaciones` (`notificacion_id`, `creador_id`, `titulo`, `mensaje`, `tipo`, `destinatarios_desc`, `fecha_creacion`) VALUES
(1, 1, 'Cambio de Aula - Fisica Cuántica', 'La clase de Fisica Cuántica del martes 15:30 se traslada del Aula 205 al Aula 301 debido a mantenimiento.', 'Advertencia', 'Estudiantes Fisica, Todos los profesores', '2025-11-17 05:51:55'),
(2, 1, 'Mantenimiento Laboratorio Informática', 'El Laboratorio de Informática 3 estará fuera de servicio mañana de 8:00 a 12:00 por mantenimiento preventivo.', 'Informacion', 'Profesores Informática, Estudiantes - Sistemas', '2025-11-17 05:51:55'),
(3, 1, 'Cambio de horario en Programación Web', 'El grupo de Programación Web cambiará su horario a las 10:00 AM los martes.', 'Informacion', 'Dirigido a estudiantes de Programación Web', '2025-11-17 20:55:32'),
(4, 2, 'Mantenimiento de la red', 'El servicio de internet no estará disponible de 3 PM a 5 PM por mantenimiento.', 'Advertencia', 'Todos los usuarios del campus', '2025-11-17 20:55:32'),
(5, 1, 'Entrega de proyecto final', 'Recuerda que la entrega del proyecto final es este viernes antes de las 11:59 PM.', 'Advertencia', 'Estudiantes de POO', '2025-11-17 20:55:32'),
(6, 3, 'Nuevo recurso académico disponible', 'Se ha añadido un nuevo osciloscopio al laboratorio de electrónica.', 'Exito', 'Laboratorio de Electrónica', '2025-11-17 20:55:32'),
(7, 1, 'Bienvenida al semestre', 'Damos inicio oficial al semestre. Mucho éxito a todos.', 'Informacion', 'Toda la comunidad estudiantil', '2025-11-17 20:55:32'),
(8, 2, 'Suspensión de clases', 'Las clases del miércoles se suspenden debido a actividades institucionales.', 'Advertencia', 'Todos los grupos', '2025-11-17 20:55:32'),
(9, 3, 'Actualización del sistema', 'La plataforma estará en modo mantenimiento de 12 AM a 2 AM.', 'Informacion', 'Usuarios registrados', '2025-11-17 20:55:32'),
(10, 1, 'Nuevo video disponible', 'Se añadió un nuevo video sobre Álgebra Lineal en recursos académicos.', 'Exito', 'Estudiantes de Álgebra', '2025-11-17 20:55:32'),
(11, 2, 'Recordatorio de examen', 'El examen de Redes será este jueves a las 9:00 AM en el Aula 305.', 'Informacion', 'Estudiantes de Redes', '2025-11-17 20:55:32'),
(12, 3, 'Evento deportivo', 'Inscripciones abiertas para el torneo interno de fútbol.', 'Informacion', 'Toda la comunidad escolar', '2025-11-17 20:55:32');

-- --------------------------------------------------------

--
-- Table structure for table `Recursos`
--

CREATE TABLE `Recursos` (
  `recurso_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `estado` enum('disponible','en_uso','mantenimiento') NOT NULL DEFAULT 'disponible',
  `responsable` varchar(100) DEFAULT NULL,
  `fecha_adquisicion` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Recursos`
--

INSERT INTO `Recursos` (`recurso_id`, `nombre`, `categoria`, `estado`, `responsable`, `fecha_adquisicion`) VALUES
(1, 'Proyector Epson PowerLite', 'Tecnologia', 'disponible', 'Ing. Gonzalo ', '2025-01-15'),
(4, 'Proyector Epson X200', 'equipamiento', 'disponible', 'Sergio López', '2023-02-10'),
(5, 'Laptop Dell Inspiron', 'computo', 'en_uso', 'María Hernández', '2022-08-15'),
(6, 'Osciloscopio Rigol DS1102', 'laboratorio', 'mantenimiento', 'Ing. Ramírez', '2021-11-03'),
(7, 'Kit de Arduino UNO', 'laboratorio', 'disponible', 'Laboratorio de Electrónica', '2023-05-20'),
(8, 'Router Cisco 2900', 'redes', 'disponible', 'Depto. de Redes', '2022-01-12'),
(9, 'Multímetro Digital Fluke 17B', 'laboratorio', 'en_uso', 'Carlos Bautista', '2022-09-22'),
(10, 'Biblioteca: Álgebra Lineal', 'libro', 'disponible', 'Biblioteca Central', '2020-03-10'),
(11, 'Biblioteca: Redes de Computadoras', 'libro', 'disponible', 'Biblioteca Central', '2019-07-14'),
(12, 'Cámara Canon EOS M50', 'multimedia', 'disponible', 'Depto. Comunicación', '2023-10-01'),
(13, 'Microscopio Nikon H600L', 'laboratorio', 'mantenimiento', 'Laboratorio de Biología', '2020-12-18'),
(14, 'Panel Solar Educativo', 'proyecto', 'en_uso', 'Club de Energías Renovables', '2023-09-05'),
(15, 'Servidor HP ProLiant DL380', 'computo', 'disponible', 'Área de TI', '2021-05-16');

-- --------------------------------------------------------

--
-- Table structure for table `Usuarios`
--

CREATE TABLE `Usuarios` (
  `usuario_id` int(11) NOT NULL,
  `nombre_completo` varchar(150) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contrasena_hash` varchar(255) NOT NULL,
  `rol` enum('admin','docente','alumno') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Usuarios`
--

INSERT INTO `Usuarios` (`usuario_id`, `nombre_completo`, `email`, `contrasena_hash`, `rol`) VALUES
(1, 'Administrador General', 'admin@uaq.mx', '$2y$10$TiTpYx.YvNdyaac9EtdYA..8PefcJTHRTodVzBbqD/QiFxX13YZl6', 'admin'),
(2, 'Gerardo Sousa', 'sousag@uaq.mx', '$2y$10$TiTpYx.YvNdyaac9EtdYA..8PefcJTHRTodVzBbqD/QiFxX13YZl6', 'docente'),
(3, 'Juan Casillas', 'jmartinez@uaq.mx', '$2y$10$TiTpYx.YvNdyaac9EtdYA..8PefcJTHRTodVzBbqD/QiFxX13YZl6', 'alumno'),
(14, 'Juan Carlos Gonzales', 'jcar_gonzales@uaq.mx', '$2y$10$nnGhVohjGfKPsEK4f9rrfeAlH.1QH3L.km4rImN/6YLjASc.tmUwC', 'docente'),
(15, 'Gerardo Pavon Vega', 'pavonvgerardo@uaq.mx', '$2y$10$1Q3s2UZaai40AIyKgn5wDeCPvHL44DXm2qFJqrbweZQreHSQhM6S6', 'alumno'),
(16, 'Sebastián Martínez', 'sebmartinez@uaq.mx', '$2y$10$xZUhNw5kGqWuTx2f/yfUj.bcXgmNWAH4ll68AGVzDvI4480VJnLxW', 'docente'),
(17, 'Uriel Ortiz', 'urortiz@uaq.mx', '$2y$10$9nbgcWubpAPgmha95lpbnekor7BIS94YpwfqOHI1hceF..7dnHBCu', 'alumno'),
(18, 'Diego de Anda', 'Dandadiego@uaq.mx', '$2y$10$9VuZTd2xYfd9WJrxhjgSeOaf/ZtHrqLY0nuDvD49nSgEP4GHbkMOS', 'alumno'),
(19, 'Pablo Martinez Casillas', 'pablocasillas@uaq.mx', '$2y$10$1HjL6My/nNA9QV0VztbrJu9KhH0lIAzhe3gJsz.j/E0va8GzCnh66', 'alumno'),
(20, 'Diego Corona', 'coronadieg@uaq.mx', '$2y$10$ZgrHOl4E0nIb.t8.AWHyFeO9UJe40bqFkOmIemfv6wkgU8RVBHeRe', 'docente');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Aulas`
--
ALTER TABLE `Aulas`
  ADD PRIMARY KEY (`aula_id`);

--
-- Indexes for table `Calificaciones`
--
ALTER TABLE `Calificaciones`
  ADD PRIMARY KEY (`calificacion_id`),
  ADD UNIQUE KEY `idx_inscripcion_unica` (`inscripcion_id`);

--
-- Indexes for table `Clases`
--
ALTER TABLE `Clases`
  ADD PRIMARY KEY (`clase_id`),
  ADD KEY `aula_id` (`aula_id`),
  ADD KEY `fk_clases_materias` (`materia_id`),
  ADD KEY `fk_clases_usuarios` (`docente_id`);

--
-- Indexes for table `Inscripciones`
--
ALTER TABLE `Inscripciones`
  ADD PRIMARY KEY (`inscripcion_id`),
  ADD UNIQUE KEY `idx_alumno_clase_unica` (`alumno_id`,`clase_id`),
  ADD KEY `clase_id` (`clase_id`);

--
-- Indexes for table `Materias`
--
ALTER TABLE `Materias`
  ADD PRIMARY KEY (`materia_id`),
  ADD UNIQUE KEY `clave` (`clave`);

--
-- Indexes for table `Notificaciones`
--
ALTER TABLE `Notificaciones`
  ADD PRIMARY KEY (`notificacion_id`),
  ADD KEY `creador_id` (`creador_id`);

--
-- Indexes for table `Recursos`
--
ALTER TABLE `Recursos`
  ADD PRIMARY KEY (`recurso_id`);

--
-- Indexes for table `Usuarios`
--
ALTER TABLE `Usuarios`
  ADD PRIMARY KEY (`usuario_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Aulas`
--
ALTER TABLE `Aulas`
  MODIFY `aula_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `Calificaciones`
--
ALTER TABLE `Calificaciones`
  MODIFY `calificacion_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `Clases`
--
ALTER TABLE `Clases`
  MODIFY `clase_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `Inscripciones`
--
ALTER TABLE `Inscripciones`
  MODIFY `inscripcion_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `Materias`
--
ALTER TABLE `Materias`
  MODIFY `materia_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `Notificaciones`
--
ALTER TABLE `Notificaciones`
  MODIFY `notificacion_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `Recursos`
--
ALTER TABLE `Recursos`
  MODIFY `recurso_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `Usuarios`
--
ALTER TABLE `Usuarios`
  MODIFY `usuario_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Calificaciones`
--
ALTER TABLE `Calificaciones`
  ADD CONSTRAINT `calificaciones_ibfk_1` FOREIGN KEY (`inscripcion_id`) REFERENCES `Inscripciones` (`inscripcion_id`) ON DELETE CASCADE;

--
-- Constraints for table `Clases`
--
ALTER TABLE `Clases`
  ADD CONSTRAINT `clases_ibfk_1` FOREIGN KEY (`aula_id`) REFERENCES `Aulas` (`aula_id`),
  ADD CONSTRAINT `fk_clases_materias` FOREIGN KEY (`materia_id`) REFERENCES `Materias` (`materia_id`),
  ADD CONSTRAINT `fk_clases_usuarios` FOREIGN KEY (`docente_id`) REFERENCES `Usuarios` (`usuario_id`);

--
-- Constraints for table `Inscripciones`
--
ALTER TABLE `Inscripciones`
  ADD CONSTRAINT `inscripciones_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `Usuarios` (`usuario_id`),
  ADD CONSTRAINT `inscripciones_ibfk_2` FOREIGN KEY (`clase_id`) REFERENCES `Clases` (`clase_id`) ON DELETE CASCADE;

--
-- Constraints for table `Notificaciones`
--
ALTER TABLE `Notificaciones`
  ADD CONSTRAINT `notificaciones_ibfk_1` FOREIGN KEY (`creador_id`) REFERENCES `Usuarios` (`usuario_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
