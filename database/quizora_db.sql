/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-12.3.3-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: quizora_db
-- ------------------------------------------------------
-- Server version	12.3.3-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Current Database: `quizora_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `quizora_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `quizora_db`;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `ix_categories_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES
(5,'RBAC Test Cat','testing','2026-11-26 23:36:45','2026-11-26 23:36:45'),
(9,'Math','Fundamental arithmetic, algebra, and logic','2026-11-30 02:58:45','2026-11-30 02:58:45'),
(10,'Science','Biology, Chemistry, Physics, and Earth Sciences','2026-11-30 02:58:45','2026-11-30 02:58:45'),
(11,'General','History, Geography, Arts, and World Knowledge','2026-11-30 02:58:45','2026-11-30 02:58:45'),
(12,'English','Grammar, literature, reading comprehension, and writing','2026-12-01 22:54:02','2026-12-01 22:54:02'),
(13,'Python Programming Language','Python syntax, data structures, and backend development','2026-12-01 22:54:02','2026-12-01 22:54:02'),
(14,'Java Programming Language','Java fundamentals, OOP, and data structures','2026-12-01 22:54:02','2026-12-01 22:54:02'),
(15,'Kotlin Programming Language','Kotlin basics, coroutines, and Android development','2026-12-01 22:54:02','2026-12-01 22:54:02'),
(16,'Ethics','Professional, computing, and moral philosophy ethics','2026-12-01 22:54:02','2026-12-01 22:54:02');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `choices`
--

DROP TABLE IF EXISTS `choices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `choices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question_id` int(11) NOT NULL,
  `choice_text` text NOT NULL,
  `is_correct` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_choices_question_id` (`question_id`),
  CONSTRAINT `1` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=226 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `choices`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `choices` WRITE;
/*!40000 ALTER TABLE `choices` DISABLE KEYS */;
INSERT INTO `choices` VALUES
(17,7,'3',0),
(18,7,'4',1),
(19,7,'5',0),
(20,7,'6',0),
(21,8,'35',0),
(22,8,'45',1),
(23,8,'55',0),
(24,8,'60',0),
(25,9,'20',0),
(26,9,'25',1),
(27,9,'30',0),
(28,9,'15',0),
(29,10,'6',0),
(30,10,'7',0),
(31,10,'8',1),
(32,10,'9',0),
(33,11,'6',0),
(34,11,'7',0),
(35,11,'8',1),
(36,11,'9',0),
(37,12,'72',0),
(38,12,'81',1),
(39,12,'99',0),
(40,12,'89',0),
(41,13,'100',0),
(42,13,'110',0),
(43,13,'120',1),
(44,13,'140',0),
(45,14,'38',0),
(46,14,'40',1),
(47,14,'42',0),
(48,14,'50',0),
(49,15,'7',0),
(50,15,'8',0),
(51,15,'9',1),
(52,15,'10',0),
(53,16,'54',0),
(54,16,'56',1),
(55,16,'58',0),
(56,16,'64',0),
(57,17,'Venus',0),
(58,17,'Mars',1),
(59,17,'Jupiter',0),
(60,17,'Saturn',0),
(61,18,'O2',0),
(62,18,'CO2',0),
(63,18,'H2O',1),
(64,18,'NaCl',0),
(65,19,'Leaf',1),
(66,19,'Root',0),
(67,19,'Stem',0),
(68,19,'Flower',0),
(69,20,'Nucleus',0),
(70,20,'Ribosome',0),
(71,20,'Mitochondria',1),
(72,20,'Chloroplast',0),
(73,21,'Carbon dioxide',0),
(74,21,'Oxygen',1),
(75,21,'Nitrogen',0),
(76,21,'Hydrogen',0),
(77,22,'90°C',0),
(78,22,'100°C',1),
(79,22,'110°C',0),
(80,22,'120°C',0),
(81,23,'Gold',0),
(82,23,'Iron',0),
(83,23,'Diamond',1),
(84,23,'Quartz',0),
(85,24,'Magnetism',0),
(86,24,'Friction',0),
(87,24,'Gravity',1),
(88,24,'Inertia',0),
(89,25,'186',0),
(90,25,'206',1),
(91,25,'226',0),
(92,25,'246',0),
(93,26,'Electron',0),
(94,26,'Proton',0),
(95,26,'Nucleus',1),
(96,26,'Neutron',0),
(97,27,'Brain',0),
(98,27,'Lungs',0),
(99,27,'Heart',1),
(100,27,'Liver',0),
(101,28,'Mantle',0),
(102,28,'Crust',1),
(103,28,'Outer Core',0),
(104,28,'Inner Core',0),
(105,29,'Ag',0),
(106,29,'Au',1),
(107,29,'Fe',0),
(108,29,'Pb',0),
(109,30,'Earth',0),
(110,30,'Saturn',0),
(111,30,'Jupiter',1),
(112,30,'Neptune',0),
(113,31,'300,000 km/s',1),
(114,31,'150,000 km/s',0),
(115,31,'500,000 km/s',0),
(116,31,'1,000,000 km/s',0),
(121,33,'Atlantic',0),
(122,33,'Indian',0),
(123,33,'Pacific',1),
(124,33,'Arctic',0),
(125,34,'Vincent van Gogh',0),
(126,34,'Pablo Picasso',0),
(127,34,'Leonardo da Vinci',1),
(128,34,'Claude Monet',0),
(129,35,'Won',0),
(130,35,'Yuan',0),
(131,35,'Yen',1),
(132,35,'Baht',0),
(133,36,'Greece',0),
(134,36,'Egypt',1),
(135,36,'Turkey',0),
(136,36,'Jordan',0),
(137,37,'K2',0),
(138,37,'Kangchenjunga',0),
(139,37,'Mount Everest',1),
(140,37,'Lhotse',0),
(141,38,'Asia',0),
(142,38,'Africa',1),
(143,38,'South America',0),
(144,38,'Europe',0),
(145,39,'364',0),
(146,39,'365',0),
(147,39,'366',1),
(148,39,'367',0),
(149,40,'Amazon',0),
(150,40,'Nile',1),
(151,40,'Yangtze',0),
(152,40,'Mississippi',0),
(153,41,'Charles Dickens',0),
(154,41,'Mark Twain',0),
(155,41,'William Shakespeare',1),
(156,41,'Jane Austen',0),
(157,42,'China',0),
(158,42,'Japan',1),
(159,42,'South Korea',0),
(160,42,'Thailand',0),
(161,43,'Monaco',0),
(162,43,'Vatican City',1),
(163,43,'San Marino',0),
(164,43,'Liechtenstein',0),
(165,44,'Red and White',0),
(166,44,'Blue and White',1),
(167,44,'Green and White',0),
(168,44,'Yellow and Blue',0),
(169,45,'5',0),
(170,45,'6',0),
(171,45,'7',1),
(172,45,'8',0),
(173,46,'Guitar',0),
(174,46,'Piano',1),
(175,46,'Violin',0),
(176,46,'Flute',0),
(177,47,'Sydney',0),
(178,47,'Melbourne',0),
(179,47,'Canberra',1),
(180,47,'Brisbane',0),
(181,48,'Buzz Aldrin',0),
(182,48,'Neil Armstrong',1),
(183,48,'Yuri Gagarin',0),
(184,48,'Michael Collins',0),
(185,49,'African Elephant',0),
(186,49,'Blue Whale',1),
(187,49,'Giraffe',0),
(188,49,'Hippopotamus',0),
(189,50,'Basketball',0),
(190,50,'Soccer',0),
(191,50,'American Football',1),
(192,50,'Baseball',0),
(193,51,'Spanish',0),
(194,51,'Portuguese',1),
(195,51,'French',0),
(196,51,'English',0),
(197,32,'Berlin',0),
(198,32,'Madrid',0),
(199,32,'Paris',0),
(200,32,'Rome',0),
(201,32,'Banica',1);
/*!40000 ALTER TABLE `choices` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `questions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `quiz_id` int(11) NOT NULL,
  `question_text` text NOT NULL,
  `question_type` varchar(50) NOT NULL,
  `points` float NOT NULL,
  `order_num` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ix_questions_quiz_id` (`quiz_id`),
  CONSTRAINT `1` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES
(7,9,'What is 2 + 2?','multiple_choice',1,1,'2026-11-29 22:53:26'),
(8,9,'What is 15 x 3?','multiple_choice',1,2,'2026-11-29 22:53:26'),
(9,9,'What is 100 / 4?','multiple_choice',1,3,'2026-11-29 22:53:26'),
(10,9,'Solve for x: x + 7 = 15','multiple_choice',1,4,'2026-11-29 22:53:26'),
(11,9,'What is the square root of 64?','multiple_choice',1,5,'2026-11-29 22:53:26'),
(12,9,'What is 9 x 9?','multiple_choice',1,6,'2026-11-29 22:53:26'),
(13,9,'What is 50% of 240?','multiple_choice',1,7,'2026-11-29 22:53:26'),
(14,9,'What is 12 + 28?','multiple_choice',1,8,'2026-11-29 22:53:26'),
(15,9,'Solve for y: 2y = 18','multiple_choice',1,9,'2026-11-29 22:53:26'),
(16,9,'What is 7 x 8?','multiple_choice',1,10,'2026-11-29 22:53:26'),
(17,10,'What planet is known as the Red Planet?','multiple_choice',1,1,'2026-11-30 02:58:45'),
(18,10,'What is the chemical symbol for water?','multiple_choice',1,2,'2026-11-30 02:58:45'),
(19,10,'What part of the plant conducts photosynthesis?','multiple_choice',1,3,'2026-11-30 02:58:45'),
(20,10,'What is the powerhouse of the cell?','multiple_choice',1,4,'2026-11-30 02:58:45'),
(21,10,'What gas do humans need to breathe to live?','multiple_choice',1,5,'2026-11-30 02:58:45'),
(22,10,'At what temperature Celsius does water boil?','multiple_choice',1,6,'2026-11-30 02:58:45'),
(23,10,'What is the hardest natural substance on Earth?','multiple_choice',1,7,'2026-11-30 02:58:45'),
(24,10,'What force pulls objects toward the center of the Earth?','multiple_choice',1,8,'2026-11-30 02:58:45'),
(25,10,'How many bones are there in an adult human body?','multiple_choice',1,9,'2026-11-30 02:58:45'),
(26,10,'What is the center of an atom called?','multiple_choice',1,10,'2026-11-30 02:58:45'),
(27,10,'Which organ pumps blood throughout the human body?','multiple_choice',1,11,'2026-11-30 02:58:46'),
(28,10,'What layer of the Earth do we live on?','multiple_choice',1,12,'2026-11-30 02:58:46'),
(29,10,'What is the chemical symbol for Gold?','multiple_choice',1,13,'2026-11-30 02:58:46'),
(30,10,'Which planet is the largest in our solar system?','multiple_choice',1,14,'2026-11-30 02:58:46'),
(31,10,'What speed of light is approximately in vacuum?','multiple_choice',1,15,'2026-11-30 02:58:46'),
(32,11,'What is the capital city of France?','multiple_choice',1,1,'2026-11-30 02:58:46'),
(33,11,'Which ocean is the largest on Earth?','multiple_choice',1,2,'2026-11-30 02:58:46'),
(34,11,'Who painted the Mona Lisa?','multiple_choice',1,3,'2026-11-30 02:58:46'),
(35,11,'What is the national currency of Japan?','multiple_choice',1,4,'2026-11-30 02:58:46'),
(36,11,'In which country are the Great Pyramids of Giza located?','multiple_choice',1,5,'2026-11-30 02:58:46'),
(37,11,'What is the tallest mountain in the world?','multiple_choice',1,6,'2026-11-30 02:58:46'),
(38,11,'Which continent is known as the Dark Continent?','multiple_choice',1,7,'2026-11-30 02:58:46'),
(39,11,'How many days are in a leap year?','multiple_choice',1,8,'2026-11-30 02:58:46'),
(40,11,'What is the longest river in the world?','multiple_choice',1,9,'2026-11-30 02:58:46'),
(41,11,'Who wrote the play Romeo and Juliet?','multiple_choice',1,10,'2026-11-30 02:58:46'),
(42,11,'Which country is known as the Land of the Rising Sun?','multiple_choice',1,11,'2026-11-30 02:58:46'),
(43,11,'What is the smallest country in the world by area?','multiple_choice',1,12,'2026-11-30 02:58:46'),
(44,11,'What primary colors are on the flag of the United Nations?','multiple_choice',1,13,'2026-11-30 02:58:46'),
(45,11,'How many continents are there on Earth?','multiple_choice',1,14,'2026-11-30 02:58:46'),
(46,11,'Which instrument has 88 keys?','multiple_choice',1,15,'2026-11-30 02:58:46'),
(47,11,'What is the capital city of Australia?','multiple_choice',1,16,'2026-11-30 02:58:46'),
(48,11,'Who was the first person to step on the Moon?','multiple_choice',1,17,'2026-11-30 02:58:46'),
(49,11,'What is the largest mammal on Earth?','multiple_choice',1,18,'2026-11-30 02:58:46'),
(50,11,'In which sport do you score a touchdown?','multiple_choice',1,19,'2026-11-30 02:58:46'),
(51,11,'What is the main language spoken in Brazil?','multiple_choice',1,20,'2026-11-30 02:58:46');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `quiz_attempts`
--

DROP TABLE IF EXISTS `quiz_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_attempts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `quiz_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `score` float NOT NULL,
  `max_possible_score` float NOT NULL,
  `percentage` float NOT NULL,
  `is_passed` tinyint(1) NOT NULL,
  `status` enum('IN_PROGRESS','COMPLETED','ABANDONED') NOT NULL,
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_quiz_attempts_user_id` (`user_id`),
  KEY `ix_quiz_attempts_quiz_id` (`quiz_id`),
  CONSTRAINT `1` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_attempts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `quiz_attempts` WRITE;
/*!40000 ALTER TABLE `quiz_attempts` DISABLE KEYS */;
INSERT INTO `quiz_attempts` VALUES
(5,9,8,8,10,80,1,'COMPLETED','2025-04-25 10:00:00','2025-04-25 10:08:30'),
(6,10,8,15,15,100,1,'COMPLETED','2025-04-24 14:00:00','2025-04-24 14:13:45'),
(7,11,8,14,20,70,1,'COMPLETED','2025-04-20 09:30:00','2025-04-20 09:44:10'),
(8,10,8,0,0,0,0,'IN_PROGRESS','2026-11-30 17:53:06',NULL),
(9,11,8,0,20,0,0,'COMPLETED','2026-11-30 17:53:21','2026-11-30 10:24:31'),
(10,9,8,0,0,0,0,'IN_PROGRESS','2026-11-30 17:53:49',NULL),
(11,10,8,2,15,13.33,0,'COMPLETED','2026-11-30 17:58:12','2026-11-30 09:58:12'),
(12,10,8,2,15,13.33,0,'COMPLETED','2026-11-30 18:38:58','2026-11-30 10:39:18'),
(13,11,11,20,20,100,1,'COMPLETED','2026-11-30 20:11:08','2026-11-30 12:11:56'),
(14,11,11,20,20,100,1,'COMPLETED','2026-11-30 21:28:28','2026-11-30 13:29:03'),
(15,10,11,9,15,60,0,'COMPLETED','2026-11-30 21:29:36','2026-11-30 13:30:20'),
(17,11,11,20,20,100,1,'COMPLETED','2026-12-01 23:45:03','2026-12-01 15:45:31'),
(18,10,11,0,0,0,0,'IN_PROGRESS','2026-12-01 23:52:29',NULL),
(21,11,11,0,0,0,0,'IN_PROGRESS','2026-12-02 00:17:34',NULL),
(23,9,11,6,10,60,0,'COMPLETED','2026-12-02 02:14:15','2026-12-01 18:15:44');
/*!40000 ALTER TABLE `quiz_attempts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `quizzes`
--

DROP TABLE IF EXISTS `quizzes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `quizzes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `creator_id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `time_limit_minutes` int(11) NOT NULL,
  `passing_score` float NOT NULL,
  `is_published` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ix_quizzes_title` (`title`),
  KEY `ix_quizzes_creator_id` (`creator_id`),
  KEY `ix_quizzes_category_id` (`category_id`),
  CONSTRAINT `1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quizzes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `quizzes` WRITE;
/*!40000 ALTER TABLE `quizzes` DISABLE KEYS */;
INSERT INTO `quizzes` VALUES
(9,9,10,'Math Basics','Fundamental arithmetic and algebra quiz designed to test mental math.',10,70,1,'2026-11-29 22:53:26','2026-11-29 22:53:26'),
(10,10,10,'Science Quiz','Comprehensive science quiz testing biology, physics, and chemistry concepts.',15,70,1,'2026-11-30 02:58:45','2026-11-30 02:58:45'),
(11,11,10,'General Knowledge','Test your trivia knowledge across world history, geography, arts, and culture.',15,70,1,'2026-11-30 02:58:46','2026-12-01 23:43:52');
/*!40000 ALTER TABLE `quizzes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `student_answers`
--

DROP TABLE IF EXISTS `student_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_answers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `attempt_id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `chosen_choice_id` int(11) DEFAULT NULL,
  `is_correct` tinyint(1) NOT NULL,
  `points_awarded` float NOT NULL,
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ix_student_answers_chosen_choice_id` (`chosen_choice_id`),
  KEY `ix_student_answers_attempt_id` (`attempt_id`),
  KEY `ix_student_answers_question_id` (`question_id`),
  CONSTRAINT `1` FOREIGN KEY (`attempt_id`) REFERENCES `quiz_attempts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `3` FOREIGN KEY (`chosen_choice_id`) REFERENCES `choices` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_answers`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `student_answers` WRITE;
/*!40000 ALTER TABLE `student_answers` DISABLE KEYS */;
INSERT INTO `student_answers` VALUES
(6,11,17,57,0,0,'2026-11-30 17:58:12'),
(7,11,18,61,0,0,'2026-11-30 17:58:12'),
(8,11,19,65,1,1,'2026-11-30 17:58:12'),
(9,11,20,69,0,0,'2026-11-30 17:58:12'),
(10,11,21,73,0,0,'2026-11-30 17:58:12'),
(11,11,22,77,0,0,'2026-11-30 17:58:12'),
(12,11,23,81,0,0,'2026-11-30 17:58:12'),
(13,11,24,85,0,0,'2026-11-30 17:58:12'),
(14,11,25,89,0,0,'2026-11-30 17:58:12'),
(15,11,26,93,0,0,'2026-11-30 17:58:12'),
(16,11,27,97,0,0,'2026-11-30 17:58:12'),
(17,11,28,101,0,0,'2026-11-30 17:58:12'),
(18,11,29,105,0,0,'2026-11-30 17:58:12'),
(19,11,30,109,0,0,'2026-11-30 17:58:12'),
(20,11,31,113,1,1,'2026-11-30 17:58:12'),
(21,9,32,NULL,0,0,'2026-11-30 18:24:31'),
(22,9,33,NULL,0,0,'2026-11-30 18:24:31'),
(23,9,34,NULL,0,0,'2026-11-30 18:24:31'),
(24,9,35,NULL,0,0,'2026-11-30 18:24:31'),
(25,9,36,NULL,0,0,'2026-11-30 18:24:31'),
(26,9,37,NULL,0,0,'2026-11-30 18:24:31'),
(27,9,38,NULL,0,0,'2026-11-30 18:24:31'),
(28,9,39,NULL,0,0,'2026-11-30 18:24:31'),
(29,9,40,NULL,0,0,'2026-11-30 18:24:31'),
(30,9,41,NULL,0,0,'2026-11-30 18:24:31'),
(31,9,42,NULL,0,0,'2026-11-30 18:24:31'),
(32,9,43,NULL,0,0,'2026-11-30 18:24:31'),
(33,9,44,NULL,0,0,'2026-11-30 18:24:31'),
(34,9,45,NULL,0,0,'2026-11-30 18:24:31'),
(35,9,46,NULL,0,0,'2026-11-30 18:24:31'),
(36,9,47,NULL,0,0,'2026-11-30 18:24:31'),
(37,9,48,NULL,0,0,'2026-11-30 18:24:31'),
(38,9,49,NULL,0,0,'2026-11-30 18:24:31'),
(39,9,50,NULL,0,0,'2026-11-30 18:24:31'),
(40,9,51,NULL,0,0,'2026-11-30 18:24:31'),
(41,12,17,58,1,1,'2026-11-30 18:39:18'),
(42,12,18,63,1,1,'2026-11-30 18:39:18'),
(43,12,19,NULL,0,0,'2026-11-30 18:39:18'),
(44,12,20,NULL,0,0,'2026-11-30 18:39:18'),
(45,12,21,NULL,0,0,'2026-11-30 18:39:18'),
(46,12,22,NULL,0,0,'2026-11-30 18:39:18'),
(47,12,23,NULL,0,0,'2026-11-30 18:39:18'),
(48,12,24,NULL,0,0,'2026-11-30 18:39:18'),
(49,12,25,NULL,0,0,'2026-11-30 18:39:18'),
(50,12,26,NULL,0,0,'2026-11-30 18:39:18'),
(51,12,27,NULL,0,0,'2026-11-30 18:39:18'),
(52,12,28,NULL,0,0,'2026-11-30 18:39:18'),
(53,12,29,NULL,0,0,'2026-11-30 18:39:18'),
(54,12,30,NULL,0,0,'2026-11-30 18:39:18'),
(55,12,31,NULL,0,0,'2026-11-30 18:39:18'),
(56,13,32,NULL,1,1,'2026-11-30 20:11:56'),
(57,13,33,123,1,1,'2026-11-30 20:11:56'),
(58,13,34,127,1,1,'2026-11-30 20:11:56'),
(59,13,35,131,1,1,'2026-11-30 20:11:56'),
(60,13,36,134,1,1,'2026-11-30 20:11:56'),
(61,13,37,139,1,1,'2026-11-30 20:11:56'),
(62,13,38,142,1,1,'2026-11-30 20:11:56'),
(63,13,39,147,1,1,'2026-11-30 20:11:56'),
(64,13,40,150,1,1,'2026-11-30 20:11:56'),
(65,13,41,155,1,1,'2026-11-30 20:11:56'),
(66,13,42,158,1,1,'2026-11-30 20:11:56'),
(67,13,43,162,1,1,'2026-11-30 20:11:56'),
(68,13,44,166,1,1,'2026-11-30 20:11:56'),
(69,13,45,171,1,1,'2026-11-30 20:11:56'),
(70,13,46,174,1,1,'2026-11-30 20:11:56'),
(71,13,47,179,1,1,'2026-11-30 20:11:56'),
(72,13,48,182,1,1,'2026-11-30 20:11:56'),
(73,13,49,186,1,1,'2026-11-30 20:11:56'),
(74,13,50,191,1,1,'2026-11-30 20:11:56'),
(75,13,51,194,1,1,'2026-11-30 20:11:56'),
(76,14,32,NULL,1,1,'2026-11-30 21:29:03'),
(77,14,33,123,1,1,'2026-11-30 21:29:03'),
(78,14,34,127,1,1,'2026-11-30 21:29:03'),
(79,14,35,131,1,1,'2026-11-30 21:29:03'),
(80,14,36,134,1,1,'2026-11-30 21:29:03'),
(81,14,37,139,1,1,'2026-11-30 21:29:03'),
(82,14,38,142,1,1,'2026-11-30 21:29:03'),
(83,14,39,147,1,1,'2026-11-30 21:29:03'),
(84,14,40,150,1,1,'2026-11-30 21:29:03'),
(85,14,41,155,1,1,'2026-11-30 21:29:03'),
(86,14,42,158,1,1,'2026-11-30 21:29:03'),
(87,14,43,162,1,1,'2026-11-30 21:29:03'),
(88,14,44,166,1,1,'2026-11-30 21:29:03'),
(89,14,45,171,1,1,'2026-11-30 21:29:03'),
(90,14,46,174,1,1,'2026-11-30 21:29:03'),
(91,14,47,179,1,1,'2026-11-30 21:29:03'),
(92,14,48,182,1,1,'2026-11-30 21:29:03'),
(93,14,49,186,1,1,'2026-11-30 21:29:03'),
(94,14,50,191,1,1,'2026-11-30 21:29:03'),
(95,14,51,194,1,1,'2026-11-30 21:29:03'),
(96,15,17,58,1,1,'2026-11-30 21:30:20'),
(97,15,18,63,1,1,'2026-11-30 21:30:20'),
(98,15,19,65,1,1,'2026-11-30 21:30:20'),
(99,15,20,69,0,0,'2026-11-30 21:30:20'),
(100,15,21,73,0,0,'2026-11-30 21:30:20'),
(101,15,22,77,0,0,'2026-11-30 21:30:20'),
(102,15,23,83,1,1,'2026-11-30 21:30:20'),
(103,15,24,87,1,1,'2026-11-30 21:30:20'),
(104,15,25,91,0,0,'2026-11-30 21:30:20'),
(105,15,26,94,0,0,'2026-11-30 21:30:20'),
(106,15,27,99,1,1,'2026-11-30 21:30:20'),
(107,15,28,102,1,1,'2026-11-30 21:30:20'),
(108,15,29,106,1,1,'2026-11-30 21:30:20'),
(109,15,30,112,0,0,'2026-11-30 21:30:20'),
(110,15,31,113,1,1,'2026-11-30 21:30:20'),
(112,17,32,201,1,1,'2026-12-01 23:45:31'),
(113,17,33,123,1,1,'2026-12-01 23:45:31'),
(114,17,34,127,1,1,'2026-12-01 23:45:31'),
(115,17,35,131,1,1,'2026-12-01 23:45:31'),
(116,17,36,134,1,1,'2026-12-01 23:45:31'),
(117,17,37,139,1,1,'2026-12-01 23:45:31'),
(118,17,38,142,1,1,'2026-12-01 23:45:31'),
(119,17,39,147,1,1,'2026-12-01 23:45:31'),
(120,17,40,150,1,1,'2026-12-01 23:45:31'),
(121,17,41,155,1,1,'2026-12-01 23:45:31'),
(122,17,42,158,1,1,'2026-12-01 23:45:31'),
(123,17,43,162,1,1,'2026-12-01 23:45:31'),
(124,17,44,166,1,1,'2026-12-01 23:45:31'),
(125,17,45,171,1,1,'2026-12-01 23:45:31'),
(126,17,46,174,1,1,'2026-12-01 23:45:31'),
(127,17,47,179,1,1,'2026-12-01 23:45:31'),
(128,17,48,182,1,1,'2026-12-01 23:45:31'),
(129,17,49,186,1,1,'2026-12-01 23:45:31'),
(130,17,50,191,1,1,'2026-12-01 23:45:31'),
(131,17,51,194,1,1,'2026-12-01 23:45:31'),
(138,23,7,18,1,1,'2026-12-02 02:15:44'),
(139,23,8,21,0,0,'2026-12-02 02:15:44'),
(140,23,9,26,1,1,'2026-12-02 02:15:44'),
(141,23,10,32,0,0,'2026-12-02 02:15:44'),
(142,23,11,33,0,0,'2026-12-02 02:15:44'),
(143,23,12,38,1,1,'2026-12-02 02:15:44'),
(144,23,13,43,1,1,'2026-12-02 02:15:44'),
(145,23,14,46,1,1,'2026-12-02 02:15:44'),
(146,23,15,51,1,1,'2026-12-02 02:15:44'),
(147,23,16,56,0,0,'2026-12-02 02:15:44');
/*!40000 ALTER TABLE `student_answers` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_sessions`
--

DROP TABLE IF EXISTS `user_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_sessions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `session_token` varchar(255) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `ix_user_sessions_session_token` (`session_token`),
  KEY `ix_user_sessions_user_id` (`user_id`),
  CONSTRAINT `1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_sessions` (intentionally empty for security)
--
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `hashed_password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `school_id` varchar(50) DEFAULT NULL,
  `role` enum('ADMIN','TEACHER','STUDENT') NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `ix_users_email` (`email`),
  UNIQUE KEY `ix_users_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(8,'mobilestudent1','mobile_student@test.com','$argon2id$v=19$m=65536,t=3,p=4$gmrBFNABniOIZlb/b1lvOA$vz/1hJ5MVmmLrXX1tQRiNdK0aH91LLxtrxG1FrzoboI','Test Mobile Student','STU-9999-001','STUDENT',1,'2026-11-29 21:30:33','2026-11-29 21:30:33'),
(10,'prof_math','math_teacher@quizora.com','$argon2id$v=19$m=65536,t=3,p=4$k16nguwCd0IGPl5MQeF+jw$TxtsxaHK22evg9v5ztKkcMfyuMkNU87fm8JIdKhUUWY','Prof. Alan Turing','TCH-2025-001','TEACHER',1,'2026-11-29 22:53:26','2026-11-29 22:53:26'),
(11,'babyninat24','zyrrar@gmail.com','$argon2id$v=19$m=65536,t=3,p=4$bYMj3jXl9FJh0wjq3g7Mpg$BO1LNB2dq64KWfpsPuaCpfSGKqETrmBcnX4OcSLvUBM','Zyrrah Kaye L. Ayopela','STU-2024-0001','STUDENT',1,'2026-11-30 19:57:34','2026-11-30 19:57:34'),
(13,'lucas24','lucas@gmail.com','$argon2id$v=19$m=65536,t=3,p=4$NAsNnrV9r+ejGBw+OJzIyg$42bUrTJ/VZkF3AlxL4m+KxtVeJ9+lkZ4CLx//Go45wg','Lucas lucas','08828393','TEACHER',1,'2026-12-01 21:26:27','2026-12-01 21:26:27');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'quizora_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-02 20:18:45
