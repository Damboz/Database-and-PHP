-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Aug 24, 2025 at 10:42 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mubas`
--

-- --------------------------------------------------------

--
-- Table structure for table `assessments`
--

DROP TABLE IF EXISTS `assessments`;
CREATE TABLE IF NOT EXISTS `assessments` (
  `assessmentID` int NOT NULL AUTO_INCREMENT,
  `assessmentName` varchar(30) DEFAULT NULL,
  `moduleID` int DEFAULT NULL,
  PRIMARY KEY (`assessmentID`),
  KEY `moduleID` (`moduleID`)
) ENGINE=MyISAM AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `assessments`
--

INSERT INTO `assessments` (`assessmentID`, `assessmentName`, `moduleID`) VALUES
(1, 'AS1', 3),
(2, 'AS2', 3),
(3, 'AS3', 3),
(4, 'Mid T', 3),
(5, 'Exam', 3),
(6, 'Mid T', 1),
(7, 'Exam', 1),
(8, 'Exam', 2),
(9, 'Exam', 4),
(10, 'Exam', 6),
(11, 'Exam', 5),
(12, 'Exam', 7),
(13, 'Exam', 8),
(14, 'Mid T', 9),
(15, 'Exam', 9),
(16, 'Exam', 10),
(17, 'As1', 11),
(18, 'Mid T', 11),
(19, 'Exam', 11),
(20, 'Mid t', 12),
(21, 'Exam', 12),
(42, 'Exam', 24),
(41, 'Mid t', 24),
(40, 'Exam', 23),
(39, 'Mid t', 23),
(38, 'AS1', 23),
(37, 'Exam', 22),
(36, 'Exam', 21),
(35, 'Mid T', 21),
(34, 'Exam', 20),
(33, 'Exam', 19),
(32, 'Exam', 18),
(31, 'Exam', 17),
(30, 'Exam', 16),
(29, 'Exam', 14),
(28, 'Exam', 13),
(27, 'Mid T', 13),
(26, 'Exam', 15),
(25, 'Mid T', 15),
(24, 'AS3', 15),
(23, 'AS2', 15),
(22, 'AS1', 15);

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
CREATE TABLE IF NOT EXISTS `department` (
  `departmetid` int NOT NULL AUTO_INCREMENT,
  `departmentName` varchar(50) DEFAULT NULL,
  `hod_id` int DEFAULT NULL,
  PRIMARY KEY (`departmetid`),
  KEY `hod_id` (`hod_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`departmetid`, `departmentName`, `hod_id`) VALUES
(1, 'Computer Sciences and Information Systems', 1);

-- --------------------------------------------------------

--
-- Table structure for table `finalgrades`
--

DROP TABLE IF EXISTS `finalgrades`;
CREATE TABLE IF NOT EXISTS `finalgrades` (
  `studentID` int NOT NULL,
  `moduleID` int NOT NULL,
  `final_score` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`studentID`,`moduleID`),
  KEY `moduleID` (`moduleID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `finalgrades`
--

INSERT INTO `finalgrades` (`studentID`, `moduleID`, `final_score`) VALUES
(11, 15, 60.10),
(12, 15, 51.60),
(13, 15, 52.20),
(14, 15, 53.60),
(15, 15, 57.90),
(16, 15, 55.30),
(17, 15, 56.90),
(18, 15, 52.90),
(19, 15, 58.30),
(20, 15, 56.50),
(11, 13, 82.20),
(12, 13, 53.00),
(13, 13, 61.60),
(14, 13, 49.40),
(15, 13, 59.80),
(16, 13, 52.40),
(17, 13, 50.20),
(18, 13, 34.40),
(19, 13, 48.40),
(20, 13, 52.40),
(11, 14, 72.00),
(12, 14, 58.00),
(13, 14, 0.00),
(14, 14, 54.00),
(15, 14, 71.00),
(16, 14, 60.00),
(17, 14, 76.00),
(18, 14, 0.00),
(19, 14, 60.00),
(20, 14, 50.00),
(11, 16, 75.00),
(12, 16, 47.00),
(13, 16, 71.00),
(14, 16, 49.00),
(15, 16, 65.00),
(16, 16, 62.00),
(17, 16, 52.00),
(18, 16, 22.00),
(19, 16, 57.00),
(20, 16, 47.00),
(11, 17, 0.00),
(12, 17, 64.00),
(13, 17, 58.00),
(14, 17, 0.00),
(15, 17, 60.00),
(16, 17, 52.00),
(17, 17, 46.00),
(18, 17, 15.00),
(19, 17, 52.00),
(20, 17, 40.00),
(11, 18, 67.00),
(12, 18, 58.00),
(13, 18, 73.00),
(14, 18, 51.00),
(15, 18, 63.00),
(16, 18, 60.00),
(17, 18, 50.00),
(18, 18, 90.00),
(19, 18, 68.00),
(20, 18, 49.00),
(11, 19, 64.00),
(12, 19, 50.00),
(13, 19, 58.00),
(14, 19, 48.00),
(15, 19, 57.00),
(16, 19, 44.00),
(17, 19, 47.00),
(18, 19, 44.00),
(19, 19, 51.00),
(20, 19, 0.00),
(11, 20, 67.00),
(12, 20, 54.00),
(13, 20, 61.00),
(14, 20, 58.00),
(15, 20, 61.00),
(16, 20, 56.00),
(17, 20, 62.00),
(18, 20, 0.00),
(19, 20, 57.00),
(20, 20, 46.00),
(11, 21, 66.50),
(12, 21, 22.50),
(13, 21, 46.00),
(14, 21, 26.00),
(15, 21, 51.00),
(16, 21, 44.50),
(17, 21, 57.50),
(18, 21, 17.50),
(19, 21, 26.00),
(20, 21, 57.00),
(11, 22, 66.00),
(12, 22, 57.00),
(13, 22, 66.00),
(14, 22, 54.00),
(15, 22, 64.00),
(16, 22, 65.00),
(17, 22, 65.00),
(18, 22, 55.00),
(19, 22, 52.00),
(20, 22, 62.00),
(11, 23, 71.80),
(12, 23, 80.40),
(13, 23, 69.40),
(14, 23, 46.60),
(15, 23, 43.00),
(16, 23, 33.80),
(17, 23, 49.40),
(18, 23, 52.20),
(19, 23, 37.40),
(20, 23, 21.40),
(20, 24, 7.20),
(19, 24, 31.20),
(18, 24, 71.00),
(17, 24, 39.00),
(16, 24, 17.00),
(15, 24, 28.40),
(14, 24, 43.40),
(13, 24, 19.60),
(12, 24, 84.20),
(11, 24, 60.60),
(10, 4, 50.00),
(9, 4, 17.00),
(8, 4, 39.00),
(7, 4, 51.00),
(6, 4, 58.00),
(5, 4, 99.00),
(4, 4, 55.00),
(3, 4, 0.00),
(2, 4, 22.00),
(1, 4, 52.00),
(10, 1, 66.20),
(9, 1, 30.00),
(8, 1, 56.60),
(7, 1, 59.60),
(6, 1, 61.80),
(5, 1, 50.40),
(4, 1, 26.00),
(3, 1, 63.80),
(2, 1, 66.40),
(1, 1, 45.60),
(1, 2, 52.00),
(2, 2, 60.00),
(3, 2, 51.00),
(4, 2, 72.00),
(5, 2, 51.00),
(6, 2, 65.00),
(7, 2, 59.00),
(8, 2, 55.00),
(9, 2, 29.00),
(10, 2, 62.00),
(1, 3, 60.40),
(2, 3, 58.20),
(3, 3, 56.20),
(4, 3, 52.00),
(5, 3, 56.00),
(6, 3, 59.80),
(7, 3, 51.40),
(8, 3, 56.10),
(9, 3, 54.00),
(10, 3, 53.30),
(10, 5, 61.00),
(9, 5, 27.00),
(8, 5, 50.00),
(7, 5, 59.00),
(6, 5, 68.00),
(5, 5, 0.00),
(4, 5, 69.00),
(3, 5, 68.00),
(2, 5, 33.00),
(1, 5, 61.00),
(1, 6, 58.00),
(2, 6, 29.00),
(3, 6, 61.00),
(4, 6, 61.00),
(5, 6, 40.00),
(6, 6, 60.00),
(7, 6, 54.00),
(8, 6, 41.00),
(9, 6, 21.00),
(10, 6, 52.00),
(1, 7, 0.00),
(2, 7, 31.00),
(3, 7, 64.00),
(4, 7, 64.00),
(5, 7, 80.00),
(6, 7, 65.00),
(7, 7, 51.00),
(8, 7, 59.00),
(9, 7, 21.00),
(10, 7, 55.00),
(1, 8, 59.00),
(2, 8, 27.00),
(3, 8, 60.00),
(4, 8, 64.00),
(5, 8, 67.00),
(6, 8, 64.00),
(7, 8, 58.00),
(8, 8, 40.00),
(9, 8, 24.00),
(10, 8, 55.00),
(1, 9, 45.80),
(2, 9, 66.80),
(3, 9, 64.40),
(4, 9, 21.60),
(5, 9, 51.80),
(6, 9, 62.40),
(7, 9, 61.60),
(8, 9, 56.80),
(9, 9, 4.80),
(10, 9, 23.20),
(1, 10, 52.00),
(2, 10, 86.00),
(3, 10, 98.00),
(4, 10, 90.00),
(5, 10, 53.00),
(6, 10, 51.00),
(7, 10, 42.00),
(8, 10, 64.00),
(9, 10, 45.00),
(10, 10, 41.00),
(1, 11, 66.20),
(2, 11, 29.00),
(3, 11, 70.20),
(4, 11, 66.60),
(5, 11, 36.40),
(6, 11, 51.40),
(7, 11, 44.60),
(8, 11, 40.80),
(9, 11, 39.60),
(10, 11, 43.60),
(1, 12, 21.60),
(2, 12, 63.40),
(3, 12, 22.40),
(4, 12, 77.00),
(5, 12, 55.00),
(6, 12, 59.60),
(7, 12, 51.60),
(8, 12, 52.60),
(9, 12, 61.00),
(10, 12, 52.80);

-- --------------------------------------------------------

--
-- Table structure for table `grade`
--

DROP TABLE IF EXISTS `grade`;
CREATE TABLE IF NOT EXISTS `grade` (
  `gradeID` int NOT NULL AUTO_INCREMENT,
  `studentID` int NOT NULL,
  `moduleID` int NOT NULL,
  `assessmentID` int NOT NULL,
  `score` int DEFAULT NULL,
  PRIMARY KEY (`gradeID`)
) ENGINE=MyISAM AUTO_INCREMENT=421 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `grade`
--

INSERT INTO `grade` (`gradeID`, `studentID`, `moduleID`, `assessmentID`, `score`) VALUES
(1, 1, 3, 1, 87),
(2, 2, 3, 1, 67),
(3, 3, 3, 1, 29),
(4, 4, 3, 1, 43),
(5, 5, 3, 1, 26),
(6, 6, 3, 1, 50),
(7, 7, 3, 1, 26),
(8, 8, 3, 1, 27),
(9, 9, 3, 1, 24),
(10, 10, 3, 1, 31),
(11, 1, 3, 2, 73),
(12, 2, 3, 2, 92),
(13, 3, 3, 2, 68),
(14, 4, 3, 2, 92),
(15, 5, 3, 2, 65),
(16, 6, 3, 2, 84),
(17, 7, 3, 2, 80),
(18, 8, 3, 2, 75),
(19, 9, 3, 2, 42),
(20, 10, 3, 2, 78),
(21, 1, 3, 3, 48),
(22, 2, 3, 3, 69),
(23, 3, 3, 3, 25),
(24, 4, 3, 3, NULL),
(25, 5, 3, 3, 39),
(26, 6, 3, 3, 48),
(27, 7, 3, 3, 28),
(28, 8, 3, 3, 35),
(29, 9, 3, 3, 0),
(30, 10, 3, 3, 20),
(31, 1, 3, 4, 58),
(32, 2, 3, 4, 52),
(33, 3, 3, 4, 60),
(34, 4, 3, 4, 55),
(35, 5, 3, 4, 65),
(36, 6, 3, 4, 58),
(37, 7, 3, 4, 60),
(38, 8, 3, 4, 67),
(39, 9, 3, 4, 62),
(40, 10, 3, 4, 62),
(41, 1, 3, 5, 56),
(42, 2, 3, 5, 50),
(43, 3, 3, 5, 64),
(44, 4, 3, 5, 55),
(45, 5, 3, 5, 60),
(46, 6, 3, 5, 60),
(47, 7, 3, 5, 52),
(48, 8, 3, 5, 58),
(49, 9, 3, 5, 70),
(50, 10, 3, 5, 56),
(51, 1, 1, 6, 48),
(52, 2, 1, 6, 64),
(53, 3, 1, 6, 59),
(54, 4, 1, 6, 20),
(55, 5, 1, 6, 51),
(56, 6, 1, 6, 63),
(57, 7, 1, 6, 59),
(58, 8, 1, 6, 56),
(59, 9, 1, 6, 18),
(60, 10, 1, 6, 65),
(61, 1, 1, 7, 44),
(62, 2, 1, 7, 68),
(63, 3, 1, 7, 67),
(64, 4, 1, 7, 30),
(65, 5, 1, 7, 50),
(66, 6, 1, 7, 61),
(67, 7, 1, 7, 60),
(68, 8, 1, 7, 57),
(69, 9, 1, 7, 38),
(70, 10, 1, 7, 67),
(71, 1, 2, 8, 52),
(72, 2, 2, 8, 60),
(73, 3, 2, 8, 51),
(74, 4, 2, 8, 72),
(75, 5, 2, 8, 51),
(76, 6, 2, 8, 65),
(77, 7, 2, 8, 59),
(78, 8, 2, 8, 55),
(79, 9, 2, 8, 29),
(80, 10, 2, 8, 62),
(81, 1, 4, 9, 52),
(82, 2, 4, 9, 22),
(83, 3, 4, 9, 0),
(84, 4, 4, 9, 55),
(85, 5, 4, 9, 99),
(86, 6, 4, 9, 58),
(87, 7, 4, 9, 51),
(88, 8, 4, 9, 39),
(89, 9, 4, 9, 17),
(90, 10, 4, 9, 50),
(91, 1, 6, 10, 58),
(92, 2, 6, 10, 29),
(93, 3, 6, 10, 61),
(94, 4, 6, 10, 61),
(95, 5, 6, 10, 40),
(96, 6, 6, 10, 60),
(97, 7, 6, 10, 54),
(98, 8, 6, 10, 41),
(99, 9, 6, 10, 21),
(100, 10, 6, 10, 52),
(101, 1, 5, 11, 61),
(102, 2, 5, 11, 33),
(103, 3, 5, 11, 68),
(104, 4, 5, 11, 69),
(105, 5, 5, 11, NULL),
(106, 6, 5, 11, 68),
(107, 7, 5, 11, 59),
(108, 8, 5, 11, 50),
(109, 9, 5, 11, 27),
(110, 10, 5, 11, 61),
(111, 1, 7, 12, NULL),
(112, 2, 7, 12, 31),
(113, 3, 7, 12, 64),
(114, 4, 7, 12, 64),
(115, 5, 7, 12, 80),
(116, 6, 7, 12, 65),
(117, 7, 7, 12, 51),
(118, 8, 7, 12, 59),
(119, 9, 7, 12, 21),
(120, 10, 7, 12, 55),
(121, 1, 8, 13, 59),
(122, 2, 8, 13, 27),
(123, 3, 8, 13, 60),
(124, 4, 8, 13, 64),
(125, 5, 8, 13, 67),
(126, 6, 8, 13, 64),
(127, 7, 8, 13, 58),
(128, 8, 8, 13, 40),
(129, 9, 8, 13, 24),
(130, 10, 8, 13, 55),
(131, 1, 9, 14, 47),
(132, 2, 9, 14, 62),
(133, 3, 9, 14, 56),
(134, 4, 9, 14, 0),
(135, 5, 9, 14, 44),
(136, 6, 9, 14, 60),
(137, 7, 9, 14, 52),
(138, 8, 9, 14, 55),
(139, 9, 9, 14, 12),
(140, 10, 9, 14, 58),
(141, 1, 9, 15, 45),
(142, 2, 9, 15, 70),
(143, 3, 9, 15, 70),
(144, 4, 9, 15, 36),
(145, 5, 9, 15, 57),
(146, 6, 9, 15, 64),
(147, 7, 9, 15, 68),
(148, 8, 9, 15, 58),
(149, 9, 9, 15, 0),
(150, 10, 9, 15, 0),
(151, 1, 10, 16, 52),
(152, 2, 10, 16, 86),
(153, 3, 10, 16, 98),
(154, 4, 10, 16, 90),
(155, 5, 10, 16, 53),
(156, 6, 10, 16, 51),
(157, 7, 10, 16, 42),
(158, 8, 10, 16, 64),
(159, 9, 10, 16, 45),
(160, 10, 10, 16, 41),
(161, 1, 11, 17, 87),
(162, 2, 11, 17, 72),
(163, 3, 11, 17, 93),
(164, 4, 11, 17, 74),
(165, 5, 11, 17, 47),
(166, 6, 11, 17, 41),
(167, 7, 11, 17, 32),
(168, 8, 11, 17, 52),
(169, 9, 11, 17, 68),
(170, 10, 11, 17, 39),
(171, 1, 11, 18, 97),
(172, 2, 11, 18, 73),
(173, 3, 11, 18, 99),
(174, 4, 11, 18, 76),
(175, 5, 11, 18, NULL),
(176, 6, 11, 18, 51),
(177, 7, 11, 18, 41),
(178, 8, 11, 18, 62),
(179, 9, 11, 18, 73),
(180, 10, 11, 18, 47),
(181, 1, 11, 19, 49),
(182, 2, 11, 19, 0),
(183, 3, 11, 19, 53),
(184, 4, 11, 19, 61),
(185, 5, 11, 19, 45),
(186, 6, 11, 19, 55),
(187, 7, 11, 19, 50),
(188, 8, 11, 19, 30),
(189, 9, 11, 19, 19),
(190, 10, 11, 19, 44),
(191, 1, 12, 20, 54),
(192, 2, 12, 20, 34),
(193, 3, 12, 20, 56),
(194, 4, 12, 20, 68),
(195, 5, 12, 20, 49),
(196, 6, 12, 20, 62),
(197, 7, 12, 20, 57),
(198, 8, 12, 20, 34),
(199, 9, 12, 20, 28),
(200, 10, 12, 20, 51),
(201, 1, 12, 21, 0),
(202, 2, 12, 21, 83),
(203, 3, 12, 21, 0),
(204, 4, 12, 21, 83),
(205, 5, 12, 21, 59),
(206, 6, 12, 21, 58),
(207, 7, 12, 21, 48),
(208, 8, 12, 21, 65),
(209, 9, 12, 21, 83),
(210, 10, 12, 21, 54),
(211, 11, 15, 22, 67),
(212, 11, 15, 23, 95),
(213, 11, 15, 24, 72),
(214, 11, 15, 25, 56),
(215, 11, 15, 26, 51),
(216, 11, 13, 27, 75),
(217, 11, 13, 28, 87),
(218, 11, 15, 29, 72),
(219, 11, 16, 30, 75),
(220, 11, 17, 31, 0),
(221, 11, 18, 32, 67),
(222, 11, 19, 33, 64),
(223, 11, 20, 34, 67),
(224, 11, 21, 35, 67),
(225, 11, 21, 36, 66),
(226, 11, 22, 37, 66),
(227, 11, 23, 38, 75),
(228, 11, 23, 39, 83),
(229, 11, 23, 40, 67),
(230, 11, 24, 41, 51),
(231, 11, 24, 42, 67),
(232, 12, 15, 22, 29),
(233, 12, 15, 23, 67),
(234, 12, 15, 24, 31),
(235, 12, 15, 25, 57),
(236, 12, 15, 26, 55),
(237, 12, 13, 27, 59),
(238, 12, 13, 28, 49),
(239, 12, 14, 29, 58),
(240, 12, 16, 30, 47),
(241, 12, 17, 31, 64),
(242, 12, 18, 32, 58),
(243, 12, 19, 33, 50),
(244, 12, 20, 34, 54),
(245, 12, 21, 35, 45),
(246, 12, 21, 36, NULL),
(247, 12, 22, 37, 57),
(248, 12, 23, 38, 47),
(249, 12, 23, 39, 94),
(250, 12, 23, 40, 87),
(251, 12, 24, 41, 80),
(252, 12, 24, 42, 87),
(253, 13, 15, 22, 40),
(254, 13, 15, 23, 91),
(255, 13, 15, 24, NULL),
(256, 13, 15, 25, 58),
(257, 13, 15, 26, 55),
(258, 13, 13, 27, 64),
(259, 13, 13, 28, 60),
(260, 13, 14, 29, NULL),
(261, 13, 16, 30, 71),
(262, 13, 17, 31, 58),
(263, 13, 18, 32, 73),
(264, 13, 19, 33, 58),
(265, 13, 20, 34, 61),
(266, 13, 21, 35, 38),
(267, 13, 21, 36, 54),
(268, 13, 22, 37, 66),
(269, 13, 23, 38, 71),
(270, 13, 23, 39, 81),
(271, 13, 23, 40, 65),
(272, 13, 24, 41, 49),
(273, 13, 24, 42, 0),
(274, 14, 14, 29, 54),
(275, 14, 13, 27, 44),
(276, 14, 13, 28, 53),
(277, 14, 15, 22, 33),
(278, 14, 15, 23, 69),
(279, 14, 15, 24, 36),
(280, 14, 15, 25, 59),
(281, 14, 15, 26, 56),
(282, 14, 16, 30, 49),
(283, 14, 17, 31, 0),
(284, 14, 18, 32, 51),
(285, 14, 19, 33, 48),
(286, 14, 20, 34, 58),
(287, 14, 21, 35, 24),
(288, 14, 21, 36, 28),
(289, 14, 22, 37, 54),
(290, 14, 23, 38, 49),
(291, 14, 23, 39, 49),
(292, 14, 23, 40, 45),
(293, 14, 24, 41, 41),
(294, 14, 24, 42, 45),
(295, 15, 15, 22, 45),
(296, 15, 15, 23, 85),
(297, 15, 15, 24, 49),
(298, 15, 15, 25, 60),
(299, 15, 15, 26, 56),
(300, 15, 13, 27, 52),
(301, 15, 13, 28, 65),
(302, 15, 14, 29, 71),
(303, 15, 16, 30, 65),
(304, 15, 17, 31, 60),
(305, 15, 18, 32, 63),
(306, 15, 19, 33, 57),
(307, 15, 20, 34, 61),
(308, 15, 21, 35, 44),
(309, 15, 21, 36, 58),
(310, 15, 22, 37, 64),
(311, 15, 23, 38, 65),
(312, 15, 23, 39, 48),
(313, 15, 23, 40, 34),
(314, 15, 24, 41, 20),
(315, 15, 24, 42, 34),
(316, 16, 15, 22, 28),
(317, 16, 15, 23, 82),
(318, 16, 15, 24, 31),
(319, 16, 15, 25, 61),
(320, 16, 15, 26, 58),
(321, 16, 13, 27, 59),
(322, 16, 13, 28, 48),
(323, 16, 14, 29, 60),
(324, 16, 16, 30, 62),
(325, 16, 17, 31, 52),
(326, 16, 18, 32, 60),
(327, 16, 19, 33, 44),
(328, 16, 20, 34, 56),
(329, 16, 21, 35, 37),
(330, 16, 21, 36, 52),
(331, 16, 22, 37, 65),
(332, 16, 23, 38, 62),
(333, 16, 23, 39, 38),
(334, 16, 23, 40, 23),
(335, 16, 24, 41, 8),
(336, 16, 24, 42, 23),
(337, 17, 15, 22, 31),
(338, 17, 15, 23, 72),
(339, 17, 15, 24, 29),
(340, 17, 15, 25, 61),
(341, 17, 15, 26, 63),
(342, 17, 13, 27, 49),
(343, 17, 13, 28, 51),
(344, 17, 14, 29, 76),
(345, 17, 16, 30, 52),
(346, 17, 17, 31, 46),
(347, 17, 18, 32, 50),
(348, 17, 19, 33, 47),
(349, 17, 20, 34, 62),
(350, 17, 21, 35, 50),
(351, 17, 21, 36, 65),
(352, 17, 22, 37, 65),
(353, 17, 23, 38, 52),
(354, 17, 23, 39, 60),
(355, 17, 23, 40, 45),
(356, 17, 24, 41, 30),
(357, 17, 24, 42, 45),
(358, 18, 15, 22, 24),
(359, 18, 15, 23, 42),
(360, 18, 15, 24, 21),
(361, 18, 15, 25, 61),
(362, 18, 15, 26, 64),
(363, 18, 13, 27, 20),
(364, 18, 13, 28, 44),
(365, 18, 14, 29, NULL),
(366, 18, 16, 30, 22),
(367, 18, 17, 31, 15),
(368, 18, 18, 32, 90),
(369, 18, 19, 33, 44),
(370, 18, 20, 34, NULL),
(371, 18, 21, 35, 15),
(372, 18, 21, 36, 20),
(373, 18, 22, 37, 55),
(374, 18, 23, 38, 22),
(375, 18, 23, 39, 44),
(376, 18, 23, 40, 65),
(377, 18, 24, 41, 80),
(378, 18, 24, 42, 65),
(379, 19, 15, 22, 30),
(380, 19, 15, 23, 77),
(381, 19, 15, 24, 27),
(382, 19, 15, 25, 62),
(383, 19, 15, 26, 65),
(384, 19, 13, 27, 46),
(385, 19, 13, 28, 50),
(386, 19, 14, 29, 60),
(387, 19, 16, 30, 57),
(388, 19, 17, 31, 52),
(389, 19, 18, 32, 68),
(390, 19, 19, 33, 51),
(391, 19, 20, 34, 57),
(392, 19, 21, 35, 25),
(393, 19, 21, 36, 27),
(394, 19, 22, 37, 52),
(395, 19, 23, 38, 57),
(396, 19, 23, 39, 34),
(397, 19, 23, 40, 32),
(398, 19, 24, 41, 30),
(399, 19, 24, 42, 32),
(400, 20, 15, 22, 38),
(401, 20, 15, 23, 67),
(402, 20, 15, 24, NULL),
(403, 20, 15, 25, 65),
(404, 20, 15, 26, 66),
(405, 20, 13, 27, 44),
(406, 20, 13, 28, 58),
(407, 20, 14, 29, 50),
(408, 20, 16, 30, 47),
(409, 20, 17, 31, 40),
(410, 20, 18, 32, 49),
(411, 20, 19, 33, 0),
(412, 20, 20, 34, 46),
(413, 20, 21, 35, 51),
(414, 20, 21, 36, 63),
(415, 20, 22, 37, 62),
(416, 20, 23, 38, 47),
(417, 20, 23, 39, 24),
(418, 20, 23, 40, 12),
(419, 20, 24, 41, 0),
(420, 20, 24, 42, 12);

-- --------------------------------------------------------

--
-- Table structure for table `hod`
--

DROP TABLE IF EXISTS `hod`;
CREATE TABLE IF NOT EXISTS `hod` (
  `HOD_ID` int NOT NULL AUTO_INCREMENT,
  `staffinfoID` int DEFAULT NULL,
  `startDate` date DEFAULT NULL,
  PRIMARY KEY (`HOD_ID`),
  KEY `staffinfoID` (`staffinfoID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lecturer`
--

DROP TABLE IF EXISTS `lecturer`;
CREATE TABLE IF NOT EXISTS `lecturer` (
  `lecturerID` int NOT NULL AUTO_INCREMENT,
  `staffID` int DEFAULT NULL,
  PRIMARY KEY (`lecturerID`),
  KEY `staffID` (`staffID`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `lecturer`
--

INSERT INTO `lecturer` (`lecturerID`, `staffID`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11);

-- --------------------------------------------------------

--
-- Table structure for table `module`
--

DROP TABLE IF EXISTS `module`;
CREATE TABLE IF NOT EXISTS `module` (
  `moduleID` int NOT NULL AUTO_INCREMENT,
  `moduleCode` varchar(10) DEFAULT NULL,
  `modulename` varchar(100) DEFAULT NULL,
  `Semester` varchar(10) DEFAULT NULL,
  `programid` int DEFAULT NULL,
  `lecturerID` int DEFAULT NULL,
  PRIMARY KEY (`moduleID`),
  KEY `programid` (`programid`),
  KEY `fk_lecturerID` (`lecturerID`)
) ENGINE=MyISAM AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `module`
--

INSERT INTO `module` (`moduleID`, `moduleCode`, `modulename`, `Semester`, `programid`, `lecturerID`) VALUES
(1, 'OPS-301', 'Operating Systems I', 'BIS3 SEM 1', 1, 7),
(2, 'WEB-301', 'Web Technologies', 'BIS3 SEM 1', 1, 1),
(3, 'DMS-301', 'Database Management Systems', 'BIS3 SEM 1', 1, 2),
(4, 'DSA-301', 'Data Structures and Algorithms', 'BIS3 SEM 1', 1, 9),
(5, 'COA-301', 'Cost Accounting I', 'BIS3 SEM 1', 1, 6),
(6, 'FIN-301', 'Computerized Accounting', 'BIS3 SEM 1', 1, 5),
(7, 'OPS-302', 'Operating Systems II', 'BIS3 SEM 2', 1, 7),
(8, 'PRG-306', 'Script Programming', 'BIS3 SEM 2', 1, 4),
(9, 'SYS-301', 'Information Systems Audits', 'BIS3 SEM 2', 1, 2),
(10, 'RES-301', 'Research Methods', 'BIS3 SEM 2', 1, 8),
(11, 'FIN-302', 'Financial Accounting III', 'BIS3 SEM 2', 1, 11),
(12, 'COA-302', 'Cost Accounting II', 'BIS3 SEM 2', 1, 7),
(13, 'OPS-301', 'Operating Systems I', 'BIT3 SEM 1', 2, 6),
(14, 'WEB-301', 'Web Technologies', 'BIT3 SEM 1', 2, 1),
(15, 'DMS-301', 'Database Management Systems', 'BIT3 SEM 1', 2, 2),
(16, 'DSA-301', 'Data Structures and Algorithms', 'BIT3 SEM 1', 2, 9),
(17, 'HWS-302', 'Computer Hardware II', 'BIT3 SEM 1', 2, 3),
(18, 'TEL-301', 'Telecommunications I', 'BIT3 SEM 1', 2, 7),
(19, 'OPS-302', 'Operating Systems II', 'BIT3 SEM 2', 2, 6),
(20, 'PRG-306', 'Script Programming', 'BIT3 SEM 2', 2, 4),
(21, 'HWS-303', 'Computer Hardware III', 'BIT3 SEM 2', 2, 3),
(22, 'RES-301', 'Research Methods', 'BIT3 SEM 2', 2, 8),
(23, 'ELE-303', 'Micro-Electronics Systems', 'BIT3 SEM 2', 2, 10),
(24, 'TEL-302', 'Telecommunications II', 'BIT3 SEM 2', 2, 7);

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

DROP TABLE IF EXISTS `programs`;
CREATE TABLE IF NOT EXISTS `programs` (
  `programid` int NOT NULL AUTO_INCREMENT,
  `departmentid` int DEFAULT NULL,
  `pcode` varchar(10) DEFAULT NULL,
  `pname` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`programid`),
  KEY `departmentid` (`departmentid`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `programs`
--

INSERT INTO `programs` (`programid`, `departmentid`, `pcode`, `pname`) VALUES
(1, 1, 'BIS', 'Management Information Systems'),
(2, 1, 'BIT', 'Information Technology');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
CREATE TABLE IF NOT EXISTS `staff` (
  `staffID` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(50) DEFAULT NULL,
  `surname` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`staffID`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staffID`, `firstname`, `surname`) VALUES
(1, 'MATTIAS', 'NKONJO'),
(2, 'GOODAL', 'NYIRENDA'),
(3, 'HOP', 'CHILUNGA'),
(4, 'DAVIE', 'MUNTHALI'),
(5, 'MICHAEL', 'CHINGUWO'),
(6, 'TADALA', 'NAMAWONA'),
(7, 'DON', 'MKAVEA'),
(8, 'MARTIN', 'MSENDEMA'),
(9, 'AMELIA', 'TAYLOR'),
(10, 'McDONALD', 'CHATEWA'),
(11, 'E', 'KAMWENDO');

-- --------------------------------------------------------

--
-- Table structure for table `staffcontact`
--

DROP TABLE IF EXISTS `staffcontact`;
CREATE TABLE IF NOT EXISTS `staffcontact` (
  `sContactID` int NOT NULL AUTO_INCREMENT,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `staffID` int DEFAULT NULL,
  PRIMARY KEY (`sContactID`),
  KEY `staffID` (`staffID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staffqualification`
--

DROP TABLE IF EXISTS `staffqualification`;
CREATE TABLE IF NOT EXISTS `staffqualification` (
  `qualiID` int NOT NULL AUTO_INCREMENT,
  `staffinfoid` int DEFAULT NULL,
  `qualification` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`qualiID`),
  KEY `staffinfoid` (`staffinfoid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `studentcontact`
--

DROP TABLE IF EXISTS `studentcontact`;
CREATE TABLE IF NOT EXISTS `studentcontact` (
  `stCo` int NOT NULL AUTO_INCREMENT,
  `Email` varchar(50) DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `studentID` int DEFAULT NULL,
  PRIMARY KEY (`stCo`),
  KEY `studentID` (`studentID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
CREATE TABLE IF NOT EXISTS `students` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `regnumber` varchar(20) NOT NULL,
  `firstname` varchar(50) DEFAULT NULL,
  `surname` varchar(50) DEFAULT NULL,
  `gender` char(1) DEFAULT NULL,
  `ProgramID` int DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  KEY `ProgramID` (`ProgramID`)
) ;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `regnumber`, `firstname`, `surname`, `gender`, `ProgramID`) VALUES
(1, 'BIS/18/SS/035', 'Wisdom', 'Gregory', 'M', 1),
(2, 'BIS/20/SS/004', 'Martin', 'Kabvalo', 'M', 1),
(3, 'BIS/20/ME/003', 'Misheck', 'Kaipa', 'M', 1),
(4, 'BIS/20/SS/005', 'Hope', 'Kalitera', 'F', 1),
(5, 'BIS/20/SS/006', 'Princess', 'Kansilanga', 'M', 1),
(6, 'BIS/20/SS/007', 'ANGELA', 'Katantha', 'F', 1),
(7, 'BIS/19/SS/013', 'PATRICK', 'Kulinji', 'M', 1),
(8, 'BIS/16/SS/010', 'Mungo', 'Kumulonde', 'M', 1),
(9, 'BIS/19/SS/014', 'SHAKIRA', 'LUNDU', 'F', 1),
(10, 'BIS/20/SS/014', 'INNOCENT', 'Makuwira', 'M', 1),
(11, 'BIT/20/SS/002', 'SILVESTER', 'CHUNGA', 'M', 2),
(12, 'BIT/20/SS/003', 'JOHN', 'DAKA', 'M', 2),
(13, 'BIT/20/SS/004', 'FAHAD', 'DAUD', 'M', 2),
(14, 'BIT/20/SS/005', 'VICTORIA', 'GONDWE', 'F', 2),
(15, 'BIT/20/SS/006', 'COMFORT', 'HOWAH', 'F', 2),
(16, 'BIT/20/SS/OO7', 'ISAAC', 'BLESINGS', 'M', 2),
(17, 'BIT/20/SS/020', 'MICHAEL', 'LUMANGA', 'M', 2),
(18, 'BIT/20/SS/009', 'ESME', 'LUPHANDE', 'F', 2),
(19, 'BIT/20/SS/021', 'ANDREW', 'LUWE', 'M', 2),
(20, 'BIT/20/SS/037', 'DANIEL', 'MMAMBO', 'M', 2),
(28, 'BIT/21/SS/020', 'George', 'Dambo', 'M', 0),
(27, 'BIT/21/SS/008', 'George', 'Dambo', 'M', 0);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
