-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 24, 2026 at 04:37 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `apes_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `lecciones`
--

CREATE TABLE `lecciones` (
  `id` int(11) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lecciones`
--

INSERT INTO `lecciones` (`id`, `category`, `title`, `content`, `type`) VALUES
(1, 'ordenador', 'Lección 1: Partes del ordenador', '\nComputer = Ordenador\nScreen = Pantalla\nKeyboard = Teclado\nMouse = Ratón\n\nEjemplos:\n- I use the computer = Uso el ordenador\n- The screen is big = La pantalla es grande\n', 'leeccion'),
(2, 'ordenador', 'Lección 2: Teclado y Ratón', '\nTeclado = Keyboard  \nRatón = Mouse  \n\nPartes del teclado:\n- Letras (A, B, C...)\n- Números (1, 2, 3...)\n- Teclas especiales (Enter, Shift, Space)\n\nUso del ratón:\n- Click izquierdo = seleccionar\n- Click derecho = opciones\n- Scroll = subir y bajar\n\nEjemplos:\n- Uso el teclado para escribir.\n- Muevo el ratón para hacer click.\n\n', 'leeccion'),
(3, 'ordenador', 'Test 1: Lecciones 1-2', '\n1. ¿Qué es \"Keyboard\"?\na) Pantalla\nb) Teclado \nc) Ratón\n\n2. ¿Qué es \"Mouse\"?\na) Ratón \nb) Teclado\nc) Ordenador\n\n3. ¿Qué parte usamos para escribir?\na) Ratón\nb) Teclado \n', 'test'),
(4, 'ordenador', 'Lección 3: Sistema operativo', '\r\nSistema operativo = Operating System  \r\n\r\nEjemplos:\r\n- Windows\r\n- Linux\r\n- MacOS  \r\n\r\nEs el programa principal del ordenador.\r\n', 'leeccion'),
(5, 'ordenador', 'Lección 4: Internet', '\r\nInternet = red de internet \r\n\r\nUso:\r\n- Buscar información\r\n- Ver vídeos\r\n- Comunicar\r\n\r\nEjemplo:\r\n- Uso internet para estudiar.\r\n', 'leeccion'),
(6, 'ordenador', 'Test 2: Lecciones 3-4', '\r\n1. ¿Qué es Windows?\r\na) Navegador\r\nb) Sistema operativo \r\nc) Ratón\r\n\r\n2. ¿Para qué sirve internet?\r\na) Jugar solo\r\nb) Buscar información \r\nc) Apagar ordenador\r\n', 'test'),
(7, 'ordenador', 'Lección 5: Navegadores', '\r\nNavegador = Browser  \r\n\r\nEjemplos:\r\n- Chrome\r\n- Firefox\r\n- Edge  \r\n\r\nSe usa para entrar a páginas web.\r\n', 'leeccion'),
(8, 'ordenador', 'Lección 6: Archivos', '\r\nArchivo = File  \r\n\r\nTipos:\r\n- Documento\r\n- Imagen\r\n- Vídeo\r\n\r\nEjemplo:\r\n- Guardar un archivo en el ordenador.\r\n', 'leeccion'),
(9, 'ordenador', 'Test 3: Lecciones 5-6', '\n1. ¿Qué es Chrome?\na) Navegador \nb) Archivo\nc) Sistema\n\n2. ¿Qué es un archivo?\na) Algo que se guarda \nb) Internet\nc) Teclado\n', 'test'),
(10, 'ordenador', 'Lección 7: Carpetas', '\r\nCarpeta = Folder  \r\n\r\nSirve para organizar archivos.\r\n\r\nEjemplo:\r\n- Carpeta de fotos\r\n- Carpeta de documentos\r\n', 'leeccion'),
(11, 'ordenador', 'Lección 8: Seguridad básica', '\r\nNo abrir archivos desconocidos  \r\nNo compartir contraseñas  \r\n\r\nSeguridad en internet es importante.\r\n', 'leeccion'),
(12, 'ordenador', 'Test 4: Lecciones 7-8', '\n1. ¿Para qué sirve una carpeta?\na) Guardar archivos \nb) Internet\nc) Pantalla\n\n2. ¿Qué es importante en internet?\na) Seguridad \nb) Mouse\nc) Teclado\n', 'test'),
(13, 'ordenador', 'Lección 9: Email', '\r\nEmail = correo electrónico  \r\n\r\nSe usa para enviar mensajes.\r\n\r\nEjemplo:\r\n- Enviar un mensaje a un profesor.\r\n', 'leeccion'),
(14, 'ordenador', 'Lección 10: Repaso general', '\nRepaso de todo:\n\n- Teclado\n- Ratón\n- Internet\n- Archivos\n- Carpetas\n\nFinal del curso básico de ordenador.\n', 'leeccion'),
(15, 'supermercado', 'Lección 1: Frutas', '\r\nManzana = Apple  \r\nBanana = Banana  \r\nNaranja = Orange  \r\n\r\nEjemplo:\r\nQuiero comprar manzanas en el supermercado.\r\n', 'leeccion'),
(16, 'supermercado', 'Lección 2: Verduras', '\r\nTomate = Tomato  \r\nZanahoria = Carrot  \r\nLechuga = Lettuce  \r\n\r\nEjemplo:\r\nLas verduras son saludables.\r\n', 'leeccion'),
(17, 'supermercado', 'Test 1: Frutas y Verduras', '\r\n1. ¿Qué es \"Manzana\"?\r\na) Banana\r\nb) Apple \r\nc) Carrot\r\n\r\n2. ¿Qué es \"Tomate\"?\r\na) Tomato \r\nb) Lettuce\r\nc) Banana\r\n', 'test'),
(18, 'supermercado', 'Lección 3: Bebidas', '\r\nAgua = Water  \r\nJugo = Juice  \r\nLeche = Milk  \r\n\r\nEjemplo:\r\nQuiero una bebida fría.\r\n', 'leeccion'),
(19, 'supermercado', 'Lección 4: Panadería', '\r\nPan = Bread  \r\nCroissant = Croissant  \r\nTorta = Cake  \r\n\r\nEjemplo:\r\nCompro pan cada día.\r\n', 'leeccion'),
(20, 'supermercado', 'Test 2: Bebidas y Panadería', '\r\n1. ¿Qué es \"Agua\"?\r\na) Milk\r\nb) Water \r\nc) Juice\r\n\r\n2. ¿Qué es \"Pan\"?\r\na) Bread \r\nb) Cake\r\nc) Water\r\n', 'test'),
(21, 'supermercado', 'Lección 5: Carnes', '\r\nPollo = Chicken  \r\nCarne = Meat  \r\nPescado = Fish  \r\n\r\nEjemplo:\r\nCompro pollo en el supermercado.\r\n', 'leeccion'),
(22, 'supermercado', 'Lección 6: Productos de limpieza', '\r\nJabón = Soap  \r\nDetergente = Detergent  \r\nEsponja = Sponge  \r\n\r\nEjemplo:\r\nNecesito jabón.\r\n', 'leeccion'),
(23, 'supermercado', 'Test 3: Carnes y Limpieza', '\r\n1. ¿Qué es \"Pollo\"?\r\na) Chicken \r\nb) Fish\r\nc) Milk\r\n\r\n2. ¿Qué es \"Jabón\"?\r\na) Soap \r\nb) Bread\r\nc) Juice\r\n', 'test'),
(24, 'supermercado', 'Lección 7: Congelados', '\r\nHelado = Ice cream  \r\nPizza congelada = Frozen pizza  \r\n\r\nEjemplo:\r\nCompro comida congelada.\r\n', 'leeccion'),
(25, 'supermercado', 'Lección 8: Caja y pago', '\nCaja = Cash register  \nDinero = Money  \nTarjeta = Card  \n\nEjemplo:\nPago con tarjeta.\n', 'leeccion'),
(26, 'supermercado', 'Test 4: Congelados y Pago', '\r\n1. ¿Qué es \"Helado\"?\r\na) Ice cream \r\nb) Bread\r\nc) Milk\r\n\r\n2. ¿Qué es \"Tarjeta\"?\r\na) Card \r\nb) Cash\r\nc) Water\r\n', 'test'),
(27, 'supermercado', 'Lección 9: Ofertas', '\r\nOferta = Sale  \r\nDescuento = Discount  \r\n\r\nEjemplo:\r\nHay muchas ofertas hoy.\r\n', 'leeccion'),
(28, 'supermercado', 'Lección 10: Repaso general', '\r\nRepaso:\r\n\r\nFrutas, verduras, bebidas, carnes, pago.\r\n\r\nFin del curso de supermercado.\r\n', 'leeccion'),
(29, 'supermercado', 'Test Final: Supermercado', '\r\n1. ¿Qué es \"Banana\"?\r\na) Manzana\r\nb) Banana \r\nc) Tomate\r\n\r\n2. ¿Qué es \"Tarjeta\"?\r\na) Card \r\nb) Cash\r\nc) Milk\r\n\r\n3. ¿Qué es \"Leche\"?\r\na) Milk \r\nb) Bread\r\nc) Juice\r\n', 'test'),
(30, 'comunicacion', 'Lesson 1: Greetings', '\r\nHello = Hola  \r\nGood morning = Buenos días  \r\nGood night = Buenas noches  \r\n\r\nExample:\r\nHello, how are you?\r\nHOLA , COMO ESTAS\r\n', NULL),
(31, 'comunicacion', 'Lesson 2: Introducing yourself', '\r\nMy name is = Me llamo  \r\nI am = Soy  \r\nI am from = Soy de  \r\n\r\nExample:\r\nMy name is Ahmed.\r\nMe llamo Ahmed\r\n', NULL),
(32, 'comunicacion', 'Test 1: Greetings & Introduction', '\r\n1. What is \"Hello\"?\r\na) Adiós\r\nb) Hola \r\nc) Gracias\r\n\r\n2. What is \"Me llamo\"?\r\na) I am\r\nb) My name is \r\nc) Where are you\r\n', 'test'),
(33, 'comunicacion', 'Lesson 3: Questions', '\r\nWhat = Qué  \r\nWhere = Dónde  \r\nWhy = Por qué  \r\n\r\nExample:\r\nWhere are you?\r\nDonde estas\r\n', NULL),
(34, 'comunicacion', 'Lesson 4: Directions', '\r\nRight = Derecha  \r\nLeft = Izquierda  \r\nStraight = Recto  \r\n\r\nExample:\r\nTurn right.\r\nGira a la derecha.\r\n', NULL),
(35, 'comunicacion', 'Test 2: Questions & Directions', '\r\n1. What is \"Dónde\"?\r\na) Where \r\nb) Why\r\nc) What\r\n\r\n2. What is \"Derecha\"?\r\na) Left\r\nb) Right \r\nc) Straight\r\n', 'test'),
(36, 'comunicacion', 'Lesson 5: Work', '\r\nWork = Trabajo  \r\nBoss = Jefe  \r\nColleague = Compañero  \r\n\r\nExample:\r\nI work in an office.\r\nyo trabajo en un oficina\r\n', NULL),
(37, 'comunicacion', 'Lesson 6: Time', '\r\nToday = Hoy  \r\nTomorrow = Mañana  \r\nYesterday = Ayer  \r\n\r\nExample:\r\nToday I study.\r\nhoy yo estudio\r\n', NULL),
(38, 'comunicacion', 'Test 3: Work & Time', '\r\n1. What is \"Hoy\"?\r\na) Yesterday\r\nb) Today \r\nc) Tomorrow\r\n\r\n2. What is \"Jefe\"?\r\na) Boss \r\nb) Worker\r\nc) Friend\r\n', 'test'),
(39, 'comunicacion', 'Lesson 7: Emergencies', '\r\nHelp = Ayuda  \r\nPolice = Policía  \r\nHospital = Hospital  \r\n\r\nExample:\r\nI need help!\r\nnecesito ayoda\r\n', NULL),
(40, 'comunicacion', 'Lesson 8: Feelings', '\r\nHappy = Feliz  \r\nSad = Triste  \r\nTired = Cansado  \r\n\r\nExample:\r\nI am happy.\r\nestoy feliz\r\n', NULL),
(41, 'comunicacion', 'Test 4: Emergencies & Feelings', '\r\n1. What is \"Ayuda\"?\r\na) Help \r\nb) Work\r\nc) Home\r\n\r\n2. What is \"Feliz\"?\r\na) Sad\r\nb) Happy \r\nc) Angry\r\n', 'test'),
(42, 'comunicacion', 'Lesson 9: Shopping', '\r\nHow much? = ¿Cuánto cuesta?  \r\nCheap = Barato  \r\nExpensive = Caro  \r\n\r\nExample:\r\nHow much does it cost?\r\n lo cuanto cuesto\r\n', NULL),
(43, 'comunicacion', 'Lesson 10: Final Review', '\r\nReview:\r\n\r\nHello, Work, Time, Help, Feelings, Shopping.\r\n\r\nEnd of Communication Course.\r\n', NULL),
(44, 'comunicacion', 'Test Final: Communication', '\r\n1. What is \"Hola\"?\r\na) Bye\r\nb) Hello \r\nc) Thanks\r\n\r\n2. What is \"Hospital\"?\r\na) School\r\nb) Hospital \r\nc) Shop\r\n\r\n3. What is \"Feliz\"?\r\na) Sad\r\nb) Happy \r\nc) Angry\r\n', 'test');

-- --------------------------------------------------------

--
-- Table structure for table `tests`
--

CREATE TABLE `tests` (
  `id` int(11) NOT NULL,
  `leccion_id` int(11) DEFAULT NULL,
  `pregunta` varchar(200) DEFAULT NULL,
  `category` varchar(200) DEFAULT NULL,
  `a` varchar(200) DEFAULT NULL,
  `b` varchar(200) DEFAULT NULL,
  `c` varchar(200) DEFAULT NULL,
  `correcto` varchar(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tests`
--

INSERT INTO `tests` (`id`, `leccion_id`, `pregunta`, `category`, `a`, `b`, `c`, `correcto`) VALUES
(18, 3, '¿Qué es \"Keyboard\"?', 'ordenador', 'Pantalla', 'Teclado', 'Ratón', 'b'),
(19, 3, '¿Qué es \"Mouse\"?', 'ordenador', 'Ratón', 'Teclado', 'Ordenador', 'a'),
(20, 3, '¿Qué parte usamos para escribir?', 'ordenador', 'Ratón', 'Teclado', 'Pantalla', 'b'),
(21, 6, '¿Qué es Windows?', 'ordenador', 'Navegador', 'Sistema operativo', 'Ratón', 'b'),
(22, 6, '¿Para qué sirve internet?', 'ordenador', 'Jugar solo', 'Buscar información', 'Apagar ordenador', 'b'),
(23, 9, '¿Qué es Chrome?', 'ordenador', 'Navegador', 'Archivo', 'Sistema', 'a'),
(24, 9, '¿Qué es un archivo?', 'ordenador', 'Algo que se guarda', 'Internet', 'Teclado', 'a'),
(25, 12, '¿Para qué sirve una carpeta?', 'ordenador', 'Guardar archivos', 'Internet', 'Pantalla', 'a'),
(26, 12, '¿Qué es importante en internet?', 'ordenador', 'Seguridad', 'Mouse', 'Teclado', 'a'),
(27, 13, '¿Para qué sirve el email?', 'ordenador', 'Enviar mensajes', 'Jugar', 'Borrar archivos', 'a'),
(28, 13, '¿Qué es un repaso?', 'ordenador', 'Revisar todo', 'Borrar', 'Apagar', 'a'),
(29, 17, '¿Qué es \"Manzana\"?', 'supermercado', 'Banana', 'Apple', 'Carrot', 'b'),
(30, 17, '¿Qué es \"Tomate\"?', 'supermercado', 'Tomato', 'Lettuce', 'Banana', 'a'),
(31, 20, '¿Qué es \"Agua\"?', 'supermercado', 'Milk', 'Water', 'Juice', 'b'),
(32, 20, '¿Qué es \"Pan\"?', 'supermercado', 'Bread', 'Cake', 'Water', 'a'),
(33, 23, '¿Qué es \"Pollo\"?', 'supermercado', 'Chicken', 'Fish', 'Milk', 'a'),
(34, 23, '¿Qué es \"Jabón\"?', 'supermercado', 'Soap', 'Bread', 'Juice', 'a'),
(35, 26, '¿Qué es \"Helado\"?', 'supermercado', 'Ice cream', 'Bread', 'Milk', 'a'),
(36, 26, '¿Qué es \"Tarjeta\"?', 'supermercado', 'Card', 'Cash', 'Water', 'a'),
(37, 29, '¿Qué es \"Banana\"?', 'supermercado', 'Manzana', 'Banana', 'Tomate', 'b'),
(38, 29, '¿Qué es \"Leche\"?', 'supermercado', 'Milk', 'Bread', 'Juice', 'a'),
(39, 32, '¿Qué es \"Hello\"?', 'comunicacion', 'Adiós', 'Hola', 'Gracias', 'b'),
(40, 32, '¿Qué es \"Me llamo\"?', 'comunicacion', 'I am', 'My name is', 'Where are you', 'b'),
(41, 35, '¿Qué es \"Dónde\"?', 'comunicacion', 'Where', 'Why', 'What', 'a'),
(42, 35, '¿Qué es \"Derecha\"?', 'comunicacion', 'Left', 'Right', 'Straight', 'b'),
(43, 38, '¿Qué es \"Hoy\"?', 'comunicacion', 'Yesterday', 'Today', 'Tomorrow', 'b'),
(44, 38, '¿Qué es \"Jefe\"?', 'comunicacion', 'Boss', 'Worker', 'Friend', 'a'),
(45, 41, '¿Qué es \"Ayuda\"?', 'comunicacion', 'Help', 'Work', 'Home', 'a'),
(46, 41, '¿Qué es \"Feliz\"?', 'comunicacion', 'Sad', 'Happy', 'Angry', 'b'),
(47, 44, '¿Qué es \"Hola\"?', 'comunicacion', 'Bye', 'Hello', 'Thanks', 'b'),
(48, 44, '¿Qué es \"Hospital\"?', 'comunicacion', 'School', 'Hospital', 'Shop', 'b');

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `estrella` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `lecciones`
--
ALTER TABLE `lecciones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tests`
--
ALTER TABLE `tests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leccion_id` (`leccion_id`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `lecciones`
--
ALTER TABLE `lecciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `tests`
--
ALTER TABLE `tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tests`
--
ALTER TABLE `tests`
  ADD CONSTRAINT `tests_ibfk_1` FOREIGN KEY (`leccion_id`) REFERENCES `lecciones` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
