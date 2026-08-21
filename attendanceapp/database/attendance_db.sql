-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 09, 2024 at 09:36 AM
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
-- Database: `attendance_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `username` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `password`, `username`) VALUES
(1, 'Admin', '482004', 'adminteacher');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_details`
--

CREATE TABLE `attendance_details` (
  `faculty_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `on_date` date NOT NULL,
  `status` varchar(10) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance_details`
--

INSERT INTO `attendance_details` (`faculty_id`, `course_id`, `session_id`, `student_id`, `on_date`, `status`, `year`, `month`) VALUES
(1, 6, 9, 47, '2024-09-08', 'NO', 2024, 9),
(1, 6, 9, 47, '2024-09-09', 'YES', 2024, 9),
(1, 6, 9, 47, '2024-09-10', 'YES', 2024, 9),
(1, 6, 9, 84, '2024-09-08', 'NO', 2024, 9),
(1, 6, 9, 85, '2024-09-09', 'YES', 2024, 9),
(1, 6, 9, 85, '2024-09-10', 'YES', 2024, 9),
(1, 6, 10, 1, '2024-09-08', 'YES', 2024, 9),
(1, 6, 10, 1, '2024-09-09', 'YES', 2024, 9),
(1, 6, 10, 1, '2024-09-10', 'NO', 2024, 9),
(1, 6, 10, 1, '2024-09-19', 'NO', 2024, 9),
(1, 6, 10, 2, '2024-09-08', 'YES', 2024, 9),
(1, 6, 10, 2, '2024-09-09', 'NO', 2024, 9),
(1, 6, 10, 2, '2024-09-10', 'NO', 2024, 9),
(1, 6, 10, 2, '2024-09-18', 'NO', 2024, 9),
(1, 6, 10, 2, '2024-09-19', 'NO', 2024, 9),
(1, 6, 10, 2, '2024-09-20', 'NO', 2024, 9),
(1, 6, 10, 3, '2024-09-08', 'YES', 2024, 9),
(1, 6, 10, 3, '2024-09-09', 'YES', 2024, 9),
(1, 6, 10, 3, '2024-09-10', 'NO', 2024, 9),
(1, 6, 10, 3, '2024-09-19', 'NO', 2024, 9),
(1, 6, 10, 3, '2024-09-20', 'NO', 2024, 9),
(1, 6, 10, 4, '2024-09-08', 'NO', 2024, 9),
(1, 6, 10, 4, '2024-09-09', 'NO', 2024, 9),
(1, 6, 10, 4, '2024-09-10', 'NO', 2024, 9),
(6, 4, 9, 47, '2024-09-09', 'YES', 2024, 9),
(6, 4, 9, 47, '2024-09-10', 'YES', 2024, 9),
(6, 4, 9, 83, '2024-09-09', 'YES', 2024, 9),
(6, 4, 9, 84, '2024-09-10', 'YES', 2024, 9),
(6, 4, 9, 85, '2024-09-09', 'YES', 2024, 9),
(6, 4, 9, 87, '2024-09-09', 'YES', 2024, 9),
(6, 4, 9, 91, '2024-09-09', 'YES', 2024, 9),
(6, 4, 9, 93, '2024-09-09', 'YES', 2024, 9),
(6, 4, 9, 99, '2024-09-09', 'YES', 2024, 9),
(6, 4, 10, 1, '2024-09-09', 'YES', 2024, 9),
(6, 4, 10, 2, '2024-09-09', 'YES', 2024, 9),
(6, 4, 10, 4, '2024-09-09', 'YES', 2024, 9),
(6, 4, 10, 6, '2024-09-09', 'YES', 2024, 9),
(6, 4, 10, 11, '2024-09-09', 'YES', 2024, 9),
(9, 5, 9, 47, '2024-08-30', 'YES', 2024, 8),
(9, 5, 9, 47, '2024-10-02', 'YES', 2024, 10),
(9, 5, 9, 83, '2024-08-30', 'YES', 2024, 8),
(9, 5, 9, 83, '2024-09-09', 'NO', 2024, 9),
(9, 5, 9, 84, '2024-06-05', 'YES', 2024, 6),
(9, 5, 9, 84, '2024-08-30', 'YES', 2024, 8),
(9, 5, 9, 84, '2024-10-02', 'YES', 2024, 10),
(9, 5, 9, 85, '2024-09-09', 'YES', 2024, 9),
(9, 5, 9, 87, '2024-09-09', 'YES', 2024, 9),
(9, 5, 9, 88, '2024-05-16', 'YES', 2024, 5),
(9, 5, 9, 104, '2024-04-11', 'YES', 2024, 4);

-- --------------------------------------------------------

--
-- Table structure for table `coursed_registration`
--

CREATE TABLE `coursed_registration` (
  `student_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coursed_registration`
--

INSERT INTO `coursed_registration` (`student_id`, `course_id`, `session_id`) VALUES
(1, 1, 10),
(1, 2, 10),
(1, 3, 10),
(1, 4, 10),
(1, 5, 10),
(1, 6, 10),
(1, 7, 10),
(2, 1, 10),
(2, 2, 10),
(2, 3, 10),
(2, 4, 10),
(2, 5, 10),
(2, 6, 10),
(2, 7, 10),
(3, 1, 10),
(3, 2, 10),
(3, 3, 10),
(3, 4, 10),
(3, 5, 10),
(3, 6, 10),
(3, 7, 10),
(4, 1, 10),
(4, 2, 10),
(4, 3, 10),
(4, 4, 10),
(4, 5, 10),
(4, 6, 10),
(4, 7, 10),
(5, 1, 10),
(5, 2, 10),
(5, 3, 10),
(5, 4, 10),
(5, 5, 10),
(5, 6, 10),
(5, 7, 10),
(6, 1, 10),
(6, 2, 10),
(6, 3, 10),
(6, 4, 10),
(6, 5, 10),
(6, 6, 10),
(6, 7, 10),
(7, 1, 10),
(7, 2, 10),
(7, 3, 10),
(7, 4, 10),
(7, 5, 10),
(7, 6, 10),
(7, 7, 10),
(8, 1, 10),
(8, 2, 10),
(8, 3, 10),
(8, 4, 10),
(8, 5, 10),
(8, 6, 10),
(8, 7, 10),
(9, 1, 10),
(9, 2, 10),
(9, 3, 10),
(9, 4, 10),
(9, 5, 10),
(9, 6, 10),
(9, 7, 10),
(10, 1, 10),
(10, 2, 10),
(10, 3, 10),
(10, 4, 10),
(10, 5, 10),
(10, 6, 10),
(10, 7, 10),
(11, 1, 10),
(11, 2, 10),
(11, 3, 10),
(11, 4, 10),
(11, 5, 10),
(11, 6, 10),
(11, 7, 10),
(12, 1, 10),
(12, 2, 10),
(12, 3, 10),
(12, 4, 10),
(12, 5, 10),
(12, 6, 10),
(12, 7, 10),
(13, 1, 10),
(13, 2, 10),
(13, 3, 10),
(13, 4, 10),
(13, 5, 10),
(13, 6, 10),
(13, 7, 10),
(14, 1, 10),
(14, 2, 10),
(14, 3, 10),
(14, 4, 10),
(14, 5, 10),
(14, 6, 10),
(14, 7, 10),
(15, 1, 10),
(15, 2, 10),
(15, 3, 10),
(15, 4, 10),
(15, 5, 10),
(15, 6, 10),
(15, 7, 10),
(16, 1, 10),
(16, 2, 10),
(16, 3, 10),
(16, 4, 10),
(16, 5, 10),
(16, 6, 10),
(16, 7, 10),
(17, 1, 10),
(17, 2, 10),
(17, 3, 10),
(17, 4, 10),
(17, 5, 10),
(17, 6, 10),
(17, 7, 10),
(18, 1, 10),
(18, 2, 10),
(18, 3, 10),
(18, 4, 10),
(18, 5, 10),
(18, 6, 10),
(18, 7, 10),
(19, 1, 10),
(19, 2, 10),
(19, 3, 10),
(19, 4, 10),
(19, 5, 10),
(19, 6, 10),
(19, 7, 10),
(20, 1, 10),
(20, 2, 10),
(20, 3, 10),
(20, 4, 10),
(20, 5, 10),
(20, 6, 10),
(20, 7, 10),
(21, 1, 10),
(21, 2, 10),
(21, 3, 10),
(21, 4, 10),
(21, 5, 10),
(21, 6, 10),
(21, 7, 10),
(22, 1, 10),
(22, 2, 10),
(22, 3, 10),
(22, 4, 10),
(22, 5, 10),
(22, 6, 10),
(22, 7, 10),
(23, 1, 10),
(23, 2, 10),
(23, 3, 10),
(23, 4, 10),
(23, 5, 10),
(23, 6, 10),
(23, 7, 10),
(24, 1, 10),
(24, 2, 10),
(24, 3, 10),
(24, 4, 10),
(24, 5, 10),
(24, 6, 10),
(24, 7, 10),
(25, 1, 10),
(25, 2, 10),
(25, 3, 10),
(25, 4, 10),
(25, 5, 10),
(25, 6, 10),
(25, 7, 10),
(26, 1, 10),
(26, 2, 10),
(26, 3, 10),
(26, 4, 10),
(26, 5, 10),
(26, 6, 10),
(26, 7, 10),
(27, 1, 10),
(27, 2, 10),
(27, 3, 10),
(27, 4, 10),
(27, 5, 10),
(27, 6, 10),
(27, 7, 10),
(28, 1, 10),
(28, 2, 10),
(28, 3, 10),
(28, 4, 10),
(28, 5, 10),
(28, 6, 10),
(28, 7, 10),
(29, 1, 10),
(29, 2, 10),
(29, 3, 10),
(29, 4, 10),
(29, 5, 10),
(29, 6, 10),
(29, 7, 10),
(30, 1, 10),
(30, 2, 10),
(30, 3, 10),
(30, 4, 10),
(30, 5, 10),
(30, 6, 10),
(30, 7, 10),
(31, 1, 10),
(31, 2, 10),
(31, 3, 10),
(31, 4, 10),
(31, 5, 10),
(31, 6, 10),
(31, 7, 10),
(32, 1, 10),
(32, 2, 10),
(32, 3, 10),
(32, 4, 10),
(32, 5, 10),
(32, 6, 10),
(32, 7, 10),
(33, 1, 10),
(33, 2, 10),
(33, 3, 10),
(33, 4, 10),
(33, 5, 10),
(33, 6, 10),
(33, 7, 10),
(34, 1, 10),
(34, 2, 10),
(34, 3, 10),
(34, 4, 10),
(34, 5, 10),
(34, 6, 10),
(34, 7, 10),
(35, 1, 10),
(35, 2, 10),
(35, 3, 10),
(35, 4, 10),
(35, 5, 10),
(35, 6, 10),
(35, 7, 10),
(36, 1, 10),
(36, 2, 10),
(36, 3, 10),
(36, 4, 10),
(36, 5, 10),
(36, 6, 10),
(36, 7, 10),
(37, 1, 10),
(37, 2, 10),
(37, 3, 10),
(37, 4, 10),
(37, 5, 10),
(37, 6, 10),
(37, 7, 10),
(38, 1, 10),
(38, 2, 10),
(38, 3, 10),
(38, 4, 10),
(38, 5, 10),
(38, 6, 10),
(38, 7, 10),
(39, 1, 10),
(39, 2, 10),
(39, 3, 10),
(39, 4, 10),
(39, 5, 10),
(39, 6, 10),
(39, 7, 10),
(40, 1, 10),
(40, 2, 10),
(40, 3, 10),
(40, 4, 10),
(40, 5, 10),
(40, 6, 10),
(40, 7, 10),
(41, 1, 10),
(41, 2, 10),
(41, 3, 10),
(41, 4, 10),
(41, 5, 10),
(41, 6, 10),
(41, 7, 10),
(42, 1, 10),
(42, 2, 10),
(42, 3, 10),
(42, 4, 10),
(42, 5, 10),
(42, 6, 10),
(42, 7, 10),
(43, 1, 10),
(43, 2, 10),
(43, 3, 10),
(43, 4, 10),
(43, 5, 10),
(43, 6, 10),
(43, 7, 10),
(44, 1, 10),
(44, 2, 10),
(44, 3, 10),
(44, 4, 10),
(44, 5, 10),
(44, 6, 10),
(44, 7, 10),
(45, 1, 10),
(45, 2, 10),
(45, 3, 10),
(45, 4, 10),
(45, 5, 10),
(45, 6, 10),
(45, 7, 10),
(46, 1, 10),
(46, 2, 10),
(46, 3, 10),
(46, 4, 10),
(46, 5, 10),
(46, 6, 10),
(46, 7, 10),
(47, 1, 9),
(47, 2, 9),
(47, 3, 9),
(47, 4, 9),
(47, 5, 9),
(47, 6, 9),
(47, 7, 9),
(83, 1, 9),
(83, 2, 9),
(83, 3, 9),
(83, 4, 9),
(83, 5, 9),
(83, 6, 9),
(83, 7, 9),
(84, 1, 9),
(84, 2, 9),
(84, 3, 9),
(84, 4, 9),
(84, 5, 9),
(84, 6, 9),
(84, 7, 9),
(85, 1, 9),
(85, 2, 9),
(85, 3, 9),
(85, 4, 9),
(85, 5, 9),
(85, 6, 9),
(85, 7, 9),
(86, 1, 9),
(86, 2, 9),
(86, 3, 9),
(86, 4, 9),
(86, 5, 9),
(86, 6, 9),
(86, 7, 9),
(87, 1, 9),
(87, 2, 9),
(87, 3, 9),
(87, 4, 9),
(87, 5, 9),
(87, 6, 9),
(87, 7, 9),
(88, 1, 9),
(88, 2, 9),
(88, 3, 9),
(88, 4, 9),
(88, 5, 9),
(88, 6, 9),
(88, 7, 9),
(89, 1, 9),
(89, 2, 9),
(89, 3, 9),
(89, 4, 9),
(89, 5, 9),
(89, 6, 9),
(89, 7, 9),
(90, 1, 9),
(90, 2, 9),
(90, 3, 9),
(90, 4, 9),
(90, 5, 9),
(90, 6, 9),
(90, 7, 9),
(91, 1, 9),
(91, 2, 9),
(91, 3, 9),
(91, 4, 9),
(91, 5, 9),
(91, 6, 9),
(91, 7, 9),
(92, 1, 9),
(92, 2, 9),
(92, 3, 9),
(92, 4, 9),
(92, 5, 9),
(92, 6, 9),
(92, 7, 9),
(93, 1, 9),
(93, 2, 9),
(93, 3, 9),
(93, 4, 9),
(93, 5, 9),
(93, 6, 9),
(93, 7, 9),
(94, 1, 9),
(94, 2, 9),
(94, 3, 9),
(94, 4, 9),
(94, 5, 9),
(94, 6, 9),
(94, 7, 9),
(95, 1, 9),
(95, 2, 9),
(95, 3, 9),
(95, 4, 9),
(95, 5, 9),
(95, 6, 9),
(95, 7, 9),
(96, 1, 9),
(96, 2, 9),
(96, 3, 9),
(96, 4, 9),
(96, 5, 9),
(96, 6, 9),
(96, 7, 9),
(97, 1, 9),
(97, 2, 9),
(97, 3, 9),
(97, 4, 9),
(97, 5, 9),
(97, 6, 9),
(97, 7, 9),
(98, 1, 9),
(98, 2, 9),
(98, 3, 9),
(98, 4, 9),
(98, 5, 9),
(98, 6, 9),
(98, 7, 9),
(99, 1, 9),
(99, 2, 9),
(99, 3, 9),
(99, 4, 9),
(99, 5, 9),
(99, 6, 9),
(99, 7, 9),
(100, 1, 9),
(100, 2, 9),
(100, 3, 9),
(100, 4, 9),
(100, 5, 9),
(100, 6, 9),
(100, 7, 9),
(101, 1, 9),
(101, 2, 9),
(101, 3, 9),
(101, 4, 9),
(101, 5, 9),
(101, 6, 9),
(101, 7, 9),
(102, 1, 9),
(102, 2, 9),
(102, 3, 9),
(102, 4, 9),
(102, 5, 9),
(102, 6, 9),
(102, 7, 9),
(103, 1, 9),
(103, 2, 9),
(103, 3, 9),
(103, 4, 9),
(103, 5, 9),
(103, 6, 9),
(103, 7, 9),
(104, 1, 9),
(104, 2, 9),
(104, 3, 9),
(104, 4, 9),
(104, 5, 9),
(104, 6, 9),
(104, 7, 9),
(105, 1, 9),
(105, 2, 9),
(105, 3, 9),
(105, 4, 9),
(105, 5, 9),
(105, 6, 9),
(105, 7, 9),
(106, 1, 9),
(106, 2, 9),
(106, 3, 9),
(106, 4, 9),
(106, 5, 9),
(106, 6, 9),
(106, 7, 9),
(107, 1, 9),
(107, 2, 9),
(107, 3, 9),
(107, 4, 9),
(107, 5, 9),
(107, 6, 9),
(107, 7, 9),
(108, 1, 9),
(108, 2, 9),
(108, 3, 9),
(108, 4, 9),
(108, 5, 9),
(108, 6, 9),
(108, 7, 9),
(109, 1, 9),
(109, 2, 9),
(109, 3, 9),
(109, 4, 9),
(109, 5, 9),
(109, 6, 9),
(109, 7, 9),
(110, 1, 9),
(110, 2, 9),
(110, 3, 9),
(110, 4, 9),
(110, 5, 9),
(110, 6, 9),
(110, 7, 9),
(111, 1, 9),
(111, 2, 9),
(111, 3, 9),
(111, 4, 9),
(111, 5, 9),
(111, 6, 9),
(111, 7, 9),
(112, 1, 9),
(112, 2, 9),
(112, 3, 9),
(112, 4, 9),
(112, 5, 9),
(112, 6, 9),
(112, 7, 9),
(113, 1, 9),
(113, 2, 9),
(113, 3, 9),
(113, 4, 9),
(113, 5, 9),
(113, 6, 9),
(113, 7, 9),
(114, 1, 9),
(114, 2, 9),
(114, 3, 9),
(114, 4, 9),
(114, 5, 9),
(114, 6, 9),
(114, 7, 9),
(115, 1, 9),
(115, 2, 9),
(115, 3, 9),
(115, 4, 9),
(115, 5, 9),
(115, 6, 9),
(115, 7, 9),
(116, 1, 9),
(116, 2, 9),
(116, 3, 9),
(116, 4, 9),
(116, 5, 9),
(116, 6, 9),
(116, 7, 9),
(117, 1, 9),
(117, 2, 9),
(117, 3, 9),
(117, 4, 9),
(117, 5, 9),
(117, 6, 9),
(117, 7, 9),
(118, 1, 9),
(118, 2, 9),
(118, 3, 9),
(118, 4, 9),
(118, 5, 9),
(118, 6, 9),
(118, 7, 9),
(119, 1, 9),
(119, 2, 9),
(119, 3, 9),
(119, 4, 9),
(119, 5, 9),
(119, 6, 9),
(119, 7, 9),
(120, 1, 9),
(120, 2, 9),
(120, 3, 9),
(120, 4, 9),
(120, 5, 9),
(120, 6, 9),
(120, 7, 9),
(121, 1, 9),
(121, 2, 9),
(121, 3, 9),
(121, 4, 9),
(121, 5, 9),
(121, 6, 9),
(121, 7, 9),
(122, 1, 9),
(122, 2, 9),
(122, 3, 9),
(122, 4, 9),
(122, 5, 9),
(122, 6, 9),
(122, 7, 9),
(123, 1, 9),
(123, 2, 9),
(123, 3, 9),
(123, 4, 9),
(123, 5, 9),
(123, 6, 9),
(123, 7, 9),
(124, 1, 9),
(124, 2, 9),
(124, 3, 9),
(124, 4, 9),
(124, 5, 9),
(124, 6, 9),
(124, 7, 9),
(125, 1, 9),
(125, 2, 9),
(125, 3, 9),
(125, 4, 9),
(125, 5, 9),
(125, 6, 9),
(125, 7, 9),
(126, 1, 9),
(126, 2, 9),
(126, 3, 9),
(126, 4, 9),
(126, 5, 9),
(126, 6, 9),
(126, 7, 9),
(127, 1, 9),
(127, 2, 9),
(127, 3, 9),
(127, 4, 9),
(127, 5, 9),
(127, 6, 9),
(127, 7, 9),
(128, 1, 9),
(128, 2, 9),
(128, 3, 9),
(128, 4, 9),
(128, 5, 9),
(128, 6, 9),
(128, 7, 9);

-- --------------------------------------------------------

--
-- Table structure for table `course_allotment`
--

CREATE TABLE `course_allotment` (
  `faculty_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_allotment`
--

INSERT INTO `course_allotment` (`faculty_id`, `course_id`, `session_id`) VALUES
(1, 6, 9),
(1, 6, 10),
(3, 2, 9),
(3, 2, 10),
(5, 3, 9),
(5, 3, 10),
(6, 4, 9),
(6, 4, 10),
(7, 1, 9),
(7, 1, 10),
(9, 5, 9),
(9, 5, 10),
(10, 7, 9),
(10, 7, 10);

-- --------------------------------------------------------

--
-- Table structure for table `course_details`
--

CREATE TABLE `course_details` (
  `id` int(11) NOT NULL,
  `code` varchar(50) DEFAULT NULL,
  `tilte` varchar(20) DEFAULT NULL,
  `credit` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_details`
--

INSERT INTO `course_details` (`id`, `code`, `tilte`, `credit`) VALUES
(1, 'database system structure', 'CST-3125', 2),
(2, 'Computer Architecture and Organization', 'CST-3131', 3),
(3, 'Artificial intelligence+prolog', 'CST-3113', 4),
(4, 'Software Analysis and Design', 'CS-3124', 4),
(5, 'Web Development PHP', 'CS-3156', 3),
(6, 'Marketing and Accounting Management', 'CS-3157', 1),
(7, 'Differential Equation and Numerical Analysis', 'CST-3142', 2);

-- --------------------------------------------------------

--
-- Table structure for table `faculty_details`
--

CREATE TABLE `faculty_details` (
  `id` int(11) NOT NULL,
  `username` varchar(20) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faculty_details`
--

INSERT INTO `faculty_details` (`id`, `username`, `name`, `password`) VALUES
(1, 'tartarkhin', 'Daw Tar Tar Khin', '123'),
(3, 'susuhlaing', 'Daw Su Su Hlaing', '123'),
(5, 'nwenwezin', 'Daw Nwe Nwe Zin', '123'),
(6, 'kaykay', 'Daw Kay Kay', '123'),
(7, 'susuyee', 'Daw Su Su Yee', '123'),
(9, 'hlahlahtwe', 'Daw Hla Hla Htwe', '123'),
(10, 'sansanswe', 'Daw San San Swe', '123');

-- --------------------------------------------------------

--
-- Table structure for table `monthly_attendance`
--

CREATE TABLE `monthly_attendance` (
  `id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL,
  `total_days` int(11) DEFAULT NULL,
  `present_days` int(11) DEFAULT NULL,
  `percentage` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `monthly_attendance`
--

INSERT INTO `monthly_attendance` (`id`, `student_id`, `course_id`, `year`, `month`, `total_days`, `present_days`, `percentage`) VALUES
(354, 1, 6, 2024, 9, 12, 2, 16.6667),
(356, 2, 6, 2024, 9, 12, 1, 8.33333),
(357, 3, 6, 2024, 9, 12, 2, 16.6667),
(367, 4, 6, 2024, 9, 12, 0, 0),
(393, 47, 6, 2024, 9, 12, 2, 16.6667),
(394, 84, 6, 2024, 9, 12, 0, 0),
(398, 47, 5, 2024, 8, 12, 1, 8.33333),
(399, 83, 5, 2024, 8, 12, 1, 8.33333),
(400, 84, 5, 2024, 8, 12, 1, 8.33333),
(401, 47, 5, 2024, 10, 12, 1, 8.33333),
(402, 84, 5, 2024, 10, 12, 1, 8.33333),
(403, 84, 5, 2024, 6, 12, 1, 8.33333),
(404, 88, 5, 2024, 5, 12, 1, 8.33333),
(405, 104, 5, 2024, 4, 12, 1, 8.33333),
(406, 2, 4, 2024, 9, 12, 1, 8.33333),
(407, 1, 4, 2024, 9, 12, 1, 8.33333),
(408, 4, 4, 2024, 9, 12, 1, 8.33333),
(409, 83, 4, 2024, 9, 12, 1, 8.33333),
(410, 85, 4, 2024, 9, 12, 1, 8.33333),
(411, 87, 4, 2024, 9, 12, 1, 8.33333),
(417, 91, 4, 2024, 9, 12, 1, 8.33333),
(418, 93, 4, 2024, 9, 12, 1, 8.33333),
(419, 99, 4, 2024, 9, 12, 1, 8.33333),
(421, 85, 6, 2024, 9, 12, 2, 16.6667),
(424, 47, 4, 2024, 9, 12, 2, 16.6667),
(427, 84, 4, 2024, 9, 12, 1, 8.33333),
(428, 6, 4, 2024, 9, 12, 1, 8.33333),
(429, 11, 4, 2024, 9, 12, 1, 8.33333),
(430, 83, 5, 2024, 9, 12, 0, 0),
(431, 85, 5, 2024, 9, 12, 1, 8.33333),
(432, 87, 5, 2024, 9, 12, 1, 8.33333);

-- --------------------------------------------------------

--
-- Table structure for table `session_details`
--

CREATE TABLE `session_details` (
  `id` int(11) NOT NULL,
  `year` varchar(40) DEFAULT NULL,
  `term` varchar(50) DEFAULT NULL,
  `section` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `session_details`
--

INSERT INTO `session_details` (`id`, `year`, `term`, `section`) VALUES
(17, 'Fifth Year', 'First Semester', 'Section(A)'),
(18, 'Fifth Year', 'First Semester', 'Section(B)'),
(19, 'Fifth Year', 'Second Semester', 'Section(A)'),
(20, 'Fifth Year', 'Second Semester', 'Section(B)'),
(1, 'First Year', 'First Semester', 'Section(A)'),
(2, 'First Year', 'First Semester', 'Section(B)'),
(3, 'First Year ', 'Second Semester', 'Section(A)'),
(4, 'First Year', 'Second Semester', 'Section(B)'),
(13, 'Fourth Year', 'First Semester', 'Section(A)'),
(14, 'Fourth Year', 'First Semester', 'Section(B)'),
(15, 'Fourth Year', 'Second Semester', 'Section(A)'),
(16, 'Fourth Year', 'Second Semester', 'Section(B)'),
(5, 'Second Year', 'First Semester', 'Section(A)'),
(6, 'Second Year', 'First Semester', 'Section(B)'),
(7, 'Second Year', 'Second Semester', 'Section(A)'),
(8, 'Second Year', 'Second Semester', 'Section(B)'),
(9, 'Third Year ', 'First Semester', 'Section(A)'),
(10, 'Third Year', 'First Semester', 'Section(B)'),
(11, 'Third Year ', 'Second Semester', 'Section(A)'),
(12, 'Third Year', 'Second Semester', 'Section(B)');

-- --------------------------------------------------------

--
-- Table structure for table `student_details`
--

CREATE TABLE `student_details` (
  `id` int(11) NOT NULL,
  `roll_no` varchar(20) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_details`
--

INSERT INTO `student_details` (`id`, `roll_no`, `name`) VALUES
(1, '002284', 'Mg Kaung Myat Naing'),
(2, '002285', 'Mg Lu Myint Myat'),
(3, '002286', 'Mg Min Kyaw Zawe'),
(4, '002287', 'Ma Thet Htet Su Mon'),
(5, '002289', 'Mg Sit Paing Phyo'),
(6, '002290', 'Ma Hlaing Myat Thu'),
(7, '002291', 'Mg Thet Htoo San'),
(8, '002292', 'Mg Pyae Sone Aung'),
(9, '002294', 'Mg Pyae Sone Phyoe'),
(10, '002296', 'Mg Zaw Win Khant'),
(11, '002299', 'Ma Nan NayChi Oo'),
(12, '002300', 'Mg Thae Lin Oo'),
(13, '002301', 'Ma Khaing Thazin Oo'),
(14, '002305', 'Ma Phyu Phyu Thin'),
(15, '002307', 'Ma Shin Thant ThawTar Aung'),
(16, '002308', 'Ma Chue Kalayar Soe'),
(17, '002309', 'Mg Phyae Phyoe Maung'),
(18, '002310', 'Ma Thiri Shon Lae'),
(19, '002311', 'Mg San Linn Aung'),
(20, '002314', 'Ma Saung Hnin Wai'),
(21, '002316', 'Ma Htet Htet Naing Kyaw'),
(22, '002317', 'Mg Theithti Zin'),
(23, '002318', 'Ma Zin Zin Zaw Myint'),
(24, '002320', 'Mg Myo Min Aung'),
(25, '002321', 'Ma Phue Myat Htet'),
(26, '002322', 'Mg San Yee Htut(2)'),
(27, '002324', 'Mg Thu Ya Hein'),
(28, '002325', 'Ma Phyu Thiri Myat Thwe'),
(29, '002326', 'Mg Thiha Aung'),
(30, '002327', 'Ma Mai Shwe Yee Win'),
(31, '002328', 'Mg Htin Lin Htet'),
(32, '002329', 'Ma Lamin Cho'),
(33, '002330', 'Mg Min Thant'),
(34, '002332', 'Ma Su Su Htun'),
(35, '002333', 'Ma Theingi Win'),
(36, '002334', 'Mg Pyae Sone Kyaw'),
(37, '002336', 'Ma Aae Mon Phue'),
(38, '002337', 'Mg Kyaw Zin Oo'),
(39, '002338', 'Mg Tin Moe Hein'),
(40, '002339', 'Mg Myoe Min Thu'),
(41, '002340', 'Ma Hnin Wint Yee'),
(42, '002348', 'Ma Pyae Myat Phyoe'),
(43, '001978', 'Mg Sue Yan Shin'),
(44, '002018', 'Ma Poe Ei San'),
(45, '002514', 'Ma Myu Thin Chae'),
(46, '002515', 'Mg Myoe Aung'),
(47, '002222', 'Ma Shin Phone Wai Thu'),
(83, '002223', 'Ma Hnin Wai Htet'),
(84, '002225', 'Ma Hnin Yu Hlaing'),
(85, '002226', 'Mg Paing Zin Phyoe Zaw'),
(86, '002227', 'Mg Zwe Pyae Phyoe'),
(87, '002228', 'Ma Htet Htet Hlaing'),
(88, '002229', 'Ma Myoe Sandar Aung'),
(89, '002231', 'Ma Myat Shwe Sin Phoe'),
(90, '002232', 'Mg Wai Min Khant'),
(91, '002233', 'Ma Pyone Thiri Thwe'),
(92, '002235', 'Mg La Pyae Htun'),
(93, '002236', 'Ma Naw Yoon Nadi'),
(94, '002238', 'Mg Yee Htet Aung'),
(95, '002239', 'Ma Myoe Sandar Win'),
(96, '002240', 'Ma Su Myat Noe'),
(97, '002244', 'Ma Htet Wint Pan Eain'),
(98, '002245', 'Mg Si Thu Pyoe'),
(99, '002246', 'Ma La Pyae Won'),
(100, '002247', 'Ma Hay Man Myoe'),
(101, '002248', 'Mg Aung Myoe Myat'),
(102, '002250', 'Mg Htet Aezali Lin '),
(103, '002251', 'Ma Nyein Chan Aung'),
(104, '002252', 'Mg Phoe Pyae Son'),
(105, '002253', 'Ma Lin Latt Shwe Yee'),
(106, '002255', 'Ma Thantar Win'),
(107, '002256', 'Ma Thuzar Win'),
(108, '002257', 'Ma Su Hnin Wai'),
(109, '002258', 'Ma Myat Pwint Phyu Thin'),
(110, '002259', 'Ma Myoe Thiri'),
(111, '002260', 'Ma Lin Htet Htet Win'),
(112, '002261', 'Ma Thaw Zin Myoe'),
(113, '002262', 'Ma Zin Mi Mi Htet'),
(114, '002263', 'Ma Myat Sandi Kyaw'),
(115, '002264', 'Mg Swan Yee Htut(1)'),
(116, '002265', 'Mg Khant Myoe Kyaw'),
(117, '002266', 'Mg Kaung Myat Htut'),
(118, '002267', 'Mg Min Khant Kyaw'),
(119, '002269', 'Ma Chit Myat Noe Oo'),
(120, '002270', 'Ma Zin Phoe Wai'),
(121, '002271', 'Ma Myat Pwint Phyu'),
(122, '002273', 'Ma Khaing Khaing Wai'),
(123, '002275', 'Ma Thaint Hani Zaw'),
(124, '002276', 'Ma Win Thiri Thaw'),
(125, '002279', 'Ma Khin Su Wai'),
(126, '002281', 'Mg Khant Min Thu'),
(127, '002282', 'Mg Yae Win Thant'),
(128, '002283', 'Mg Chan Min Khant');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attendance_details`
--
ALTER TABLE `attendance_details`
  ADD PRIMARY KEY (`faculty_id`,`course_id`,`session_id`,`student_id`,`on_date`),
  ADD KEY `idx_attendance_composite` (`student_id`,`course_id`,`year`,`month`);

--
-- Indexes for table `coursed_registration`
--
ALTER TABLE `coursed_registration`
  ADD PRIMARY KEY (`student_id`,`course_id`,`session_id`);

--
-- Indexes for table `course_allotment`
--
ALTER TABLE `course_allotment`
  ADD PRIMARY KEY (`faculty_id`,`course_id`,`session_id`);

--
-- Indexes for table `course_details`
--
ALTER TABLE `course_details`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `faculty_details`
--
ALTER TABLE `faculty_details`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `monthly_attendance`
--
ALTER TABLE `monthly_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_attendance` (`student_id`,`course_id`,`year`,`month`),
  ADD KEY `fk_course` (`course_id`);

--
-- Indexes for table `session_details`
--
ALTER TABLE `session_details`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `year` (`year`,`term`,`section`);

--
-- Indexes for table `student_details`
--
ALTER TABLE `student_details`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roll_no` (`roll_no`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `course_details`
--
ALTER TABLE `course_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `faculty_details`
--
ALTER TABLE `faculty_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `monthly_attendance`
--
ALTER TABLE `monthly_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=433;

--
-- AUTO_INCREMENT for table `session_details`
--
ALTER TABLE `session_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `student_details`
--
ALTER TABLE `student_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=129;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `monthly_attendance`
--
ALTER TABLE `monthly_attendance`
  ADD CONSTRAINT `fk_attendance_details` FOREIGN KEY (`student_id`,`course_id`,`year`,`month`) REFERENCES `attendance_details` (`student_id`, `course_id`, `year`, `month`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
