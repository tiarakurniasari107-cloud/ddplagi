-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 20, 2024 at 03:29 PM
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
-- Database: `football_competition`
--

-- --------------------------------------------------------

--
-- Table structure for table `coach`
--

CREATE TABLE `coach` (
  `id` int(11) NOT NULL,
  `name` varchar(64) NOT NULL,
  `birth_date` date NOT NULL,
  `city` varchar(64) NOT NULL,
  `country` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coach`
--

INSERT INTO `coach` (`id`, `name`, `birth_date`, `city`, `country`) VALUES
(1, 'yayan sunarya', '1973-03-22', 'bandung', 'indonesia'),
(2, 'bojan hodak', '1971-05-04', 'zagreb', 'kroasia'),
(3, 'bernardo tavares', '1980-05-02', 'proenca a nova', 'portugal'),
(4, 'leonardo medina arellano', '1970-10-30', 'mexico city', 'meksiko'),
(5, 'pieter egge huistra', '1967-01-18', 'goenga', 'belanda'),
(6, 'thomas doll', '1966-04-09', 'malchin', 'jerman'),
(7, 'aji santoso', '1970-04-06', 'malang', 'indonesia'),
(8, 'paul munster', '1982-02-09', 'belfast', 'swedia'),
(9, 'gilbert agius', '1974-02-21', 'pieta', 'malta'),
(10, 'marcelo rospide', '1971-03-20', 'porto alegre', 'brasil'),
(11, 'marlan cucchiaroni mihall', '1958-05-07', 'brasov', 'rumania'),
(12, 'endro bawono', '1984-12-11', 'banjarnegara', 'indonesia');

-- --------------------------------------------------------

--
-- Table structure for table `goal`
--

CREATE TABLE `goal` (
  `id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `match_id` int(11) NOT NULL,
  `minute` int(10) UNSIGNED NOT NULL,
  `assist_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `league`
--

CREATE TABLE `league` (
  `id` int(11) NOT NULL,
  `name` varchar(64) NOT NULL,
  `season` year(4) NOT NULL,
  `country` varchar(64) NOT NULL,
  `is_complete` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `league`
--

INSERT INTO `league` (`id`, `name`, `season`, `country`, `is_complete`) VALUES
(1, 'liga 1 23/24', '2023', 'indonesia', 0),
(2, 'liga 1 24/25', '2024', 'indonesia', 0),
(3, 'liga 2 24/25', '2024', 'indonesia', 0),
(4, 'liga 2 23/24', '2023', 'indonesia', 0);

-- --------------------------------------------------------

--
-- Table structure for table `manages`
--

CREATE TABLE `manages` (
  `id` int(11) NOT NULL,
  `coach_id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manages`
--

INSERT INTO `manages` (`id`, `coach_id`, `team_id`, `start_date`, `end_date`) VALUES
(1, 1, 1, '2023-07-15', '2023-08-02'),
(2, 2, 1, '2023-07-26', NULL),
(3, 3, 2, '2022-04-10', NULL),
(4, 4, 3, '2023-02-03', '2023-12-12'),
(5, 5, 4, '2023-02-21', NULL),
(6, 6, 5, '2022-04-23', '2024-06-11'),
(7, 7, 6, '2019-10-31', '2023-08-13'),
(8, 8, 6, '2024-01-01', NULL),
(9, 9, 7, '2023-02-15', NULL),
(10, 11, 9, '2023-04-27', '2023-10-09'),
(11, 10, 8, '2023-05-01', NULL),
(12, 12, 10, '2022-07-01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `match_fixture`
--

CREATE TABLE `match_fixture` (
  `id` int(11) NOT NULL,
  `league_id` int(11) NOT NULL,
  `home_team_id` int(11) NOT NULL,
  `away_team_id` int(11) NOT NULL,
  `stadium_id` int(11) NOT NULL,
  `fixture_date` datetime NOT NULL,
  `home_team_score` int(10) UNSIGNED DEFAULT NULL,
  `away_team_score` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `match_fixture`
--

INSERT INTO `match_fixture` (`id`, `league_id`, `home_team_id`, `away_team_id`, `stadium_id`, `fixture_date`, `home_team_score`, `away_team_score`) VALUES
(1, 1, 1, 2, 1, '2023-09-23 15:30:00', 3, 0),
(2, 1, 1, 3, 1, '2023-10-07 15:30:00', 1, 0),
(3, 1, 1, 4, 1, '2023-07-22 15:30:00', 2, 0),
(4, 1, 1, 5, 1, '2023-09-02 15:30:00', 1, 0),
(5, 1, 1, 6, 1, '2023-09-30 15:30:00', 0, 4),
(6, 1, 1, 7, 1, '2023-07-29 15:30:00', 0, 1),
(7, 1, 1, 8, 1, '2023-11-04 15:30:00', 0, 2),
(8, 1, 1, 9, 1, '2023-08-05 15:30:00', 4, 4),
(9, 1, 1, 10, 1, '2023-07-01 15:30:00', 0, 0),
(10, 1, 2, 1, 2, '2023-07-08 15:30:00', 0, 0),
(11, 1, 2, 3, 2, '2023-08-12 15:30:00', 0, 2),
(12, 1, 2, 4, 2, '2023-09-02 15:30:00', 0, 0),
(13, 1, 2, 5, 2, '2023-08-05 15:30:00', 0, 0),
(14, 1, 2, 6, 2, '2023-07-15 15:30:00', 0, 0),
(15, 1, 2, 7, 2, '2023-11-04 15:30:00', 1, 0),
(16, 1, 2, 8, 2, '2023-09-02 15:30:00', 0, 2),
(17, 1, 2, 9, 2, '2023-07-22 15:30:00', 0, 0),
(18, 1, 2, 10, 2, '2023-10-28 15:30:00', 0, 1),
(19, 1, 3, 1, 3, '2023-07-15 15:30:00', 1, 0),
(20, 1, 3, 2, 3, '2023-07-29 15:30:00', 1, 2),
(21, 1, 3, 4, 3, '2023-07-01 15:30:00', 2, 2),
(22, 1, 3, 5, 3, '2023-09-23 15:30:00', 0, 1),
(23, 1, 3, 6, 3, '2023-09-02 15:30:00', 2, 0),
(24, 1, 3, 7, 3, '2023-10-14 15:30:00', 0, 0),
(25, 1, 3, 8, 3, '2023-08-05 15:30:00', 4, 3),
(26, 1, 3, 9, 3, '2023-09-02 15:30:00', 2, 0),
(27, 1, 3, 10, 3, '2023-09-02 15:30:00', 0, 5),
(28, 1, 4, 1, 2, '2023-08-26 15:30:00', 2, 3),
(29, 1, 4, 2, 2, '2023-10-14 15:30:00', 2, 2),
(30, 1, 4, 3, 2, '2023-09-30 15:30:00', 2, 0),
(31, 1, 4, 5, 2, '2023-08-19 15:30:00', 2, 2),
(32, 1, 4, 6, 2, '2023-08-05 15:30:00', 1, 0),
(33, 1, 4, 7, 2, '2023-07-15 15:30:00', 0, 1),
(34, 1, 4, 8, 2, '2023-08-12 15:30:00', 3, 0),
(35, 1, 4, 9, 2, '2023-10-07 15:30:00', 1, 0),
(36, 1, 4, 10, 2, '2023-07-08 15:30:00', 1, 1),
(37, 1, 5, 1, 4, '2023-09-02 15:30:00', 0, 1),
(38, 1, 5, 2, 4, '2023-08-26 15:30:00', 0, 0),
(39, 1, 5, 3, 4, '2023-10-28 15:30:00', 4, 0),
(40, 1, 5, 4, 4, '2023-10-21 15:30:00', 4, 1),
(41, 1, 5, 6, 4, '2023-11-04 15:30:00', 2, 1),
(42, 1, 5, 7, 4, '2023-07-01 15:30:00', 0, 1),
(43, 1, 5, 8, 4, '2023-10-14 15:30:00', 0, 1),
(44, 1, 5, 9, 4, '2023-07-29 15:30:00', 0, 1),
(45, 1, 5, 10, 4, '2023-07-22 15:30:00', 0, 1),
(46, 1, 6, 1, 5, '2023-08-19 15:30:00', 2, 1),
(47, 1, 6, 2, 5, '2023-07-01 15:30:00', 0, 2),
(48, 1, 6, 3, 5, '2023-07-22 15:30:00', 0, 0),
(49, 1, 6, 4, 5, '2023-07-29 15:30:00', 3, 0),
(50, 1, 6, 5, 5, '2023-08-12 15:30:00', 0, 1),
(51, 1, 6, 7, 5, '2023-08-26 15:30:00', 4, 5),
(52, 1, 6, 8, 5, '2023-09-02 15:30:00', 1, 2),
(53, 1, 6, 9, 5, '2023-09-02 15:30:00', 0, 0),
(54, 1, 6, 10, 5, '2023-10-21 15:30:00', 3, 2),
(55, 1, 7, 1, 6, '2023-10-28 15:30:00', 0, 2),
(56, 1, 7, 2, 6, '2023-08-19 15:30:00', 2, 1),
(57, 1, 7, 3, 6, '2023-07-08 15:30:00', 1, 0),
(58, 1, 7, 4, 6, '2023-09-02 15:30:00', 4, 0),
(59, 1, 7, 5, 6, '2023-09-02 15:30:00', 1, 3),
(60, 1, 7, 6, 6, '2023-11-13 15:30:00', 0, 0),
(61, 1, 7, 8, 6, '2023-07-22 15:30:00', 4, 0),
(62, 1, 7, 9, 6, '2023-08-12 15:30:00', 0, 0),
(63, 1, 7, 10, 6, '2023-09-23 15:30:00', 0, 3),
(64, 1, 8, 1, 7, '2023-09-02 15:30:00', 3, 0),
(65, 1, 8, 2, 7, '2023-10-21 15:30:00', 3, 0),
(66, 1, 8, 3, 7, '2023-08-26 15:30:00', 1, 2),
(67, 1, 8, 4, 7, '2023-09-23 15:30:00', 3, 3),
(68, 1, 8, 5, 7, '2023-09-30 15:30:00', 3, 1),
(69, 1, 8, 6, 7, '2023-07-08 15:30:00', 0, 1),
(70, 1, 8, 7, 7, '2023-10-07 15:30:00', 0, 1),
(71, 1, 8, 9, 7, '2023-07-01 15:30:00', 0, 0),
(72, 1, 8, 10, 7, '2023-08-19 15:30:00', 1, 1),
(73, 1, 9, 1, 3, '2023-10-21 15:30:00', 3, 0),
(74, 1, 9, 2, 3, '2023-09-30 15:30:00', 0, 0),
(75, 1, 9, 3, 3, '2023-08-19 15:30:00', 4, 1),
(76, 1, 9, 4, 3, '2023-10-28 15:30:00', 0, 2),
(77, 1, 9, 5, 3, '2023-07-08 15:30:00', 0, 1),
(78, 1, 9, 6, 3, '2023-09-23 15:30:00', 0, 2),
(79, 1, 9, 7, 3, '2023-09-02 15:30:00', 1, 1),
(80, 1, 9, 8, 3, '2023-07-15 15:30:00', 4, 0),
(81, 1, 9, 10, 3, '2023-10-14 15:30:00', 2, 5),
(82, 1, 10, 1, 8, '2023-08-12 15:30:00', 2, 0),
(83, 1, 10, 2, 8, '2023-09-02 15:30:00', 4, 3),
(84, 1, 10, 3, 8, '2023-11-04 15:30:00', 4, 0),
(85, 1, 10, 4, 8, '2023-09-02 15:30:00', 0, 0),
(86, 1, 10, 5, 8, '2023-07-15 15:30:00', 1, 0),
(87, 1, 10, 6, 8, '2023-10-07 15:30:00', 0, 0),
(88, 1, 10, 7, 8, '2023-08-05 15:30:00', 4, 0),
(89, 1, 10, 8, 8, '2023-07-29 15:30:00', 3, 0),
(90, 1, 10, 9, 8, '2023-08-26 15:30:00', 4, 0);

-- --------------------------------------------------------

--
-- Table structure for table `participation`
--

CREATE TABLE `participation` (
  `id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `league_id` int(11) NOT NULL,
  `total_match_played` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `wins` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `draws` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `losses` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `goal_scored` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `goal_conceded` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `points` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `participation`
--

INSERT INTO `participation` (`id`, `team_id`, `league_id`, `total_match_played`, `wins`, `draws`, `losses`, `goal_scored`, `goal_conceded`, `points`) VALUES
(1, 1, 1, 18, 7, 3, 8, 18, 24, 24),
(2, 2, 1, 18, 3, 8, 7, 11, 20, 17),
(3, 3, 1, 18, 6, 3, 9, 17, 30, 21),
(4, 4, 1, 18, 5, 7, 6, 22, 27, 22),
(5, 5, 1, 18, 7, 3, 8, 19, 15, 24),
(6, 6, 1, 18, 6, 5, 7, 21, 18, 23),
(7, 7, 1, 18, 9, 4, 5, 22, 19, 31),
(8, 8, 1, 18, 7, 3, 8, 24, 28, 24),
(9, 9, 1, 18, 4, 7, 7, 19, 23, 19),
(10, 10, 1, 18, 12, 5, 1, 41, 10, 41),
(11, 11, 4, 0, 0, 0, 0, 0, 0, 0),
(12, 12, 4, 0, 0, 0, 0, 0, 0, 0),
(13, 13, 4, 0, 0, 0, 0, 0, 0, 0),
(14, 14, 4, 0, 0, 0, 0, 0, 0, 0),
(15, 15, 4, 0, 0, 0, 0, 0, 0, 0),
(16, 16, 4, 0, 0, 0, 0, 0, 0, 0),
(17, 17, 4, 0, 0, 0, 0, 0, 0, 0),
(18, 18, 4, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `id` int(11) NOT NULL,
  `name` varchar(64) NOT NULL,
  `city` varchar(64) NOT NULL,
  `birth_date` date NOT NULL,
  `country` varchar(64) NOT NULL,
  `position` varchar(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `player`
--

INSERT INTO `player` (`id`, `name`, `city`, `birth_date`, `country`, `position`) VALUES
(1, 'kevin ray mendoza', 'bandung', '1994-09-29', 'filipina', 'gk'),
(2, 'teja paku alam', 'bandung', '1994-03-14', 'indonesia', 'gk'),
(3, 'sheva sanggasi', 'bandung', '2004-05-01', 'indonesia', 'gk'),
(4, 'fitrah maulana', 'bandung', '2006-05-24', 'indonesia', 'gk'),
(5, 'nick kuipers', 'bandung', '1992-10-08', 'belanda', 'df'),
(6, 'gustavo frança', 'bandung', '1996-07-20', 'brasil', 'df'),
(7, 'kakang rudianto', 'bandung', '2003-02-02', 'indonesia', 'df'),
(8, 'mateo kocijan', 'bandung', '1995-03-27', 'kroasia', 'df'),
(9, 'achmad jufriyanto', 'bandung', '1987-02-07', 'indonesia', 'df'),
(10, 'victor igbonefo', 'bandung', '1985-10-10', 'indonesia', 'df'),
(11, 'faris abdul', 'bandung', '2003-07-21', 'indonesia', 'df'),
(12, 'edo febriansyah', 'bandung', '1997-07-25', 'indonesia', 'df'),
(13, 'rezaldi hehanussa', 'bandung', '1995-11-07', 'indonesia', 'df'),
(14, 'henhen herdiana', 'bandung', '1995-09-10', 'indonesia', 'df'),
(15, 'rachmat irianto', 'bandung', '1999-09-03', 'indonesia', 'mf'),
(16, 'dedi kusnandar', 'bandung', '1991-07-23', 'indonesia', 'mf'),
(17, 'robi darwis', 'bandung', '2003-08-02', 'indonesia', 'mf'),
(18, 'marc klok', 'bandung', '1993-04-20', 'indonesia', 'mf'),
(19, 'adam alis', 'bandung', '1993-12-19', 'indonesia', 'mf'),
(20, 'beckham putra', 'bandung', '2001-10-29', 'indonesia', 'mf'),
(21, 'tyronne', 'bandung', '1991-01-27', 'spanyol', 'mf'),
(22, 'adzikry fadlillah', 'bandung', '2003-02-26', 'indonesia', 'mf'),
(23, 'mailson lima', 'bandung', '1994-05-29', 'tanjung verde', 'f'),
(24, 'ciro alves', 'bandung', '1989-04-18', 'brasil', 'f'),
(25, 'febri hariyadi', 'bandung', '1996-02-19', 'indonesia', 'f'),
(26, 'ryan kurnia', 'bandung', '1996-06-28', 'indonesia', 'f'),
(27, 'ferdiansyah', 'bandung', '2003-07-15', 'indonesia', 'f'),
(28, 'dimas drajad', 'bandung', '1997-03-30', 'indonesia', 'f'),
(29, 'david da silva', 'bandung', '1989-11-12', 'brasil', 'f'),
(30, 'muhamad riyandi', 'bandung', '2000-01-03', 'indonesia', 'gk'),
(31, 'gianluca pandeynuwu', 'bandung', '1997-11-09', 'indonesia', 'gk'),
(32, 'pancar', 'bandung', '2000-04-05', 'indonesia', 'gk'),
(33, 'gede aditya', 'bandung', '2004-07-04', 'indonesia', 'gk'),
(34, 'jaime', 'bandung', '1990-02-26', 'brasil', 'df'),
(35, 'mochammad zaenuri', 'bandung', '1995-06-10', 'indonesia', 'df'),
(36, 'diego bardanca', 'bandung', '1993-03-20', 'filipina', 'df'),
(37, 'eduardo kunde', 'bandung', '1997-09-17', 'brasil', 'df'),
(38, 'arif budiyono', 'bandung', '1993-02-26', 'indonesia', 'df'),
(39, 'rian miziar', 'bandung', '1990-10-13', 'indonesia', 'df'),
(40, 'marcell januar', 'bandung', '2004-01-20', 'indonesia', 'df'),
(41, 'ilham akbar', 'bandung', '2003-07-20', 'indonesia', 'df'),
(42, 'ricardo lima', 'bandung', '1994-02-20', 'brasil', 'df'),
(43, 'giovani numberi', 'bandung', '2000-04-22', 'indonesia', 'df'),
(44, 'faqih maulana', 'bandung', '2004-09-11', 'indonesia', 'df'),
(45, 'samuel simanjuntak', 'bandung', '1999-07-31', 'indonesia', 'df'),
(46, 'rizky dwi', 'bandung', '1997-02-22', 'indonesia', 'df'),
(47, 'gavin kwan', 'bandung', '1996-04-05', 'indonesia', 'df'),
(48, 'eky taufik', 'bandung', '1991-02-15', 'indonesia', 'df'),
(49, 'gonzalo andrada', 'bandung', '1997-07-04', 'uruguay', 'mf'),
(50, 'sutanto tan', 'bandung', '1994-05-04', 'indonesia', 'mf'),
(51, 'mohammad kanu', 'bandung', '2001-04-27', 'indonesia', 'mf'),
(52, 'ripal wahyudi', 'bandung', '2000-10-10', 'indonesia', 'mf'),
(53, 'taufiq febriyanto', 'bandung', '1997-02-12', 'indonesia', 'mf'),
(54, 'shulton fajar', 'bandung', '1994-02-04', 'indonesia', 'mf'),
(55, 'alexis messidoro', 'bandung', '1997-05-13', 'argentina', 'mf'),
(56, 'sho yamamoto', 'bandung', '1996-11-12', 'jepang', 'mf'),
(57, 'chrystna bhagascara', 'bandung', '1998-06-22', 'indonesia', 'mf'),
(58, 'zanadin fariz', 'bandung', '2004-05-31', 'indonesia', 'mf'),
(59, 'rifqi ray', 'bandung', '2004-06-22', 'indonesia', 'mf'),
(60, 'arapenta poerba', 'bandung', '1998-11-01', 'indonesia', 'mf'),
(61, 'braif fatari', 'bandung', '2002-04-09', 'indonesia', 'mf'),
(62, 'irfan jauhari', 'bandung', '2001-01-31', 'indonesia', 'f'),
(63, 'romadona', 'bandung', '2003-03-05', 'indonesia', 'f'),
(64, 'fransiskus alesandro', 'bandung', '2002-07-12', 'indonesia', 'f'),
(65, 'rendy sanjaya', 'bandung', '2004-04-11', 'indonesia', 'f'),
(66, 'moussa sidibé', 'bandung', '1994-11-21', 'mali', 'f'),
(67, 'facundo aranda', 'bandung', '2000-03-18', 'argentina', 'f'),
(68, 'althaf alrizky', 'bandung', '2003-01-06', 'indonesia', 'f'),
(69, 'alfath faathier', 'bandung', '1995-10-06', 'indonesia', 'f'),
(70, 'karim rossi', 'bandung', '1994-05-01', 'swiss', 'f'),
(71, 'roni', 'bandung', '1993-08-02', 'spanyol', 'f'),
(72, 'ramadhan sananta', 'bandung', '2002-11-27', 'indonesia', 'f'),
(73, 'arkhan kaka', 'bandung', '2007-09-02', 'indonesia', 'f'),
(74, 'fernando rodríguez', 'bandung', '1987-05-11', 'spanyol', 'f'),
(75, 'wahyu agung', 'bandung', '2004-04-29', 'indonesia', 'f'),
(76, 'reza arya', 'bandung', '2000-05-18', 'indonesia', 'gk'),
(77, 'hilmansyah', 'bandung', '1997-05-25', 'indonesia', 'gk'),
(78, 'harlan suardi', 'bandung', '1999-01-26', 'indonesia', 'gk'),
(79, 'ardiansyah', 'bandung', '2003-03-28', 'indonesia', 'gk'),
(80, 'raka okta', 'bandung', '2004-10-01', 'indonesia', 'gk'),
(81, 'syamil bahij', 'bandung', '2005-05-26', 'indonesia', 'gk'),
(82, 'yuran fernandes', 'bandung', '1994-10-19', 'tanjung verde', 'df'),
(83, 'safrudin tahar', 'bandung', '1993-12-13', 'indonesia', 'df'),
(84, 'syahrul lasinari', 'bandung', '1999-12-24', 'indonesia', 'df'),
(85, 'erwin gutawa', 'bandung', '1992-07-06', 'indonesia', 'df'),
(86, 'daffa salman', 'bandung', '2002-04-30', 'indonesia', 'df'),
(87, 'kike linares', 'bandung', '1999-07-12', 'filipina', 'df'),
(88, 'dimas sukarno', 'bandung', '2000-07-20', 'indonesia', 'df'),
(89, 'sulthan zaky', 'bandung', '2006-03-23', 'indonesia', 'df'),
(90, 'ifan nanda', 'bandung', '2001-03-29', 'indonesia', 'df'),
(91, 'aloísio neto', 'bandung', '1997-08-16', 'brasil', 'df'),
(92, 'yance sayuri', 'bandung', '1997-09-22', 'indonesia', 'df'),
(93, 'victor luiz', 'bandung', '1997-12-05', 'brasil', 'df'),
(94, 'edgard amping', 'bandung', '2003-06-09', 'indonesia', 'df'),
(95, 'sandy ferizal', 'bandung', '1999-05-17', 'indonesia', 'df'),
(96, 'muhammad arfan', 'bandung', '1998-01-22', 'indonesia', 'mf'),
(97, 'akbar tanjung', 'bandung', '1993-05-16', 'indonesia', 'mf'),
(98, 'ananda raehan', 'bandung', '2003-12-17', 'indonesia', 'mf'),
(99, 'adil nur', 'bandung', '2004-05-10', 'indonesia', 'mf'),
(100, 'latyr fall', 'bandung', '1994-06-19', 'senegal', 'mf'),
(101, 'rizky pellu', 'bandung', '1992-06-26', 'indonesia', 'mf'),
(102, 'rasyid bakri', 'bandung', '1991-01-17', 'indonesia', 'mf'),
(103, 'zé paulo', 'bandung', '1994-03-26', 'brasil', 'mf'),
(104, 'kenzo nambu', 'bandung', '1992-08-22', 'jepang', 'mf'),
(105, 'wiljan pluim', 'bandung', '1989-01-04', 'belanda', 'mf'),
(106, 'joão pedro', 'bandung', '1998-06-24', 'timor-leste', 'f'),
(107, 'arham darmawan', 'bandung', '2006-06-20', 'indonesia', 'f'),
(108, 'yakob sayuri', 'bandung', '1997-09-22', 'indonesia', 'f'),
(109, 'rizky eka pratama', 'bandung', '1999-12-24', 'indonesia', 'f'),
(110, 'dzaky asraf', 'bandung', '2003-02-06', 'indonesia', 'f'),
(111, 'victor dethan', 'bandung', '2004-07-11', 'indonesia', 'f'),
(112, 'rizal', 'bandung', '2001-07-02', 'indonesia', 'f'),
(113, 'nermin haljeta', 'bandung', '1997-06-07', 'slovenia', 'f'),
(114, 'adilson silva', 'bandung', '1997-07-30', 'portugal', 'f'),
(115, 'everton', 'bandung', '1993-07-03', 'brasil', 'f'),
(116, 'victor mansaray', 'bandung', '1997-02-22', 'amerika serikat', 'f'),
(117, 'tito okello', 'bandung', '1996-01-07', 'sudan selatan', 'f'),
(118, 'donald bissa', 'bandung', '1991-12-13', 'indonesia', 'f'),
(119, 'ricky pratama', 'bandung', '2003-05-06', 'indonesia', 'f'),
(120, 'andy harjito', 'bandung', '2001-09-27', 'indonesia', 'f'),
(121, 'mufli hidayat', 'bandung', '2005-08-07', 'indonesia', 'f'),
(122, 'amir hamzah', 'bandung', '1999-07-06', 'indonesia', 'f'),
(123, 'fahrul aditia', 'bandung', '2003-06-26', 'indonesia', 'f'),
(124, 'nadeo argawinata', 'bandung', '1997-03-09', 'indonesia', 'gk'),
(125, 'angga saputro', 'bandung', '1993-11-30', 'indonesia', 'gk'),
(126, 'daffa fasya', 'bandung', '2004-05-07', 'indonesia', 'gk'),
(127, 'yogi hermawan', 'bandung', '2003-01-16', 'indonesia', 'gk'),
(128, 'léo lelis', 'bandung', '1993-11-15', 'brasil', 'df'),
(129, 'silvério', 'bandung', '1995-12-26', 'portugal', 'df'),
(130, 'agung prasetyo', 'bandung', '1992-12-22', 'indonesia', 'df'),
(131, 'gabriel furtado', 'bandung', '1999-12-09', 'brasil', 'df'),
(132, 'ronaldo rodrigues', 'bandung', '1998-01-12', 'brasil', 'df'),
(133, 'leo guntara', 'bandung', '1994-08-17', 'indonesia', 'df'),
(134, 'abdul rachman', 'bandung', '1988-01-30', 'indonesia', 'df'),
(135, 'fajar fathurrahman', 'bandung', '2002-05-29', 'indonesia', 'df'),
(136, 'rizky dwi', 'bandung', '1997-02-22', 'indonesia', 'df'),
(137, 'diego michiels', 'bandung', '1990-08-08', 'indonesia', 'df'),
(138, 'gavin kwan', 'bandung', '1996-04-05', 'indonesia', 'df'),
(139, 'rizdjar nurviat', 'bandung', '2006-01-02', 'indonesia', 'df'),
(140, 'alfharezzi buffon', 'bandung', '2006-04-28', 'indonesia', 'df'),
(141, 'dika kuswardani', 'bandung', '2003-03-05', 'indonesia', 'df'),
(142, 'christophe nduwarugira', 'bandung', '1994-06-22', 'burundi', 'mf'),
(143, 'hendro siswanto', 'bandung', '1990-03-12', 'indonesia', 'mf'),
(144, 'komang teguh', 'bandung', '2002-04-28', 'indonesia', 'mf'),
(145, 'rivaldo enero', 'bandung', '2003-01-20', 'indonesia', 'mf'),
(146, 'kei hirose', 'bandung', '1995-11-20', 'jepang', 'mf'),
(147, 'adam alis', 'bandung', '1993-12-19', 'indonesia', 'mf'),
(148, 'wiljan pluim', 'bandung', '1989-01-04', 'belanda', 'mf'),
(149, 'taufany muslihuddin', 'bandung', '2002-03-24', 'indonesia', 'mf'),
(150, 'ikhsanul zikrak', 'bandung', '2002-11-08', 'indonesia', 'mf'),
(151, 'berguinho', 'bandung', '1997-02-18', 'brasil', 'mf'),
(152, 'tegar islami', 'bandung', '2006-02-06', 'indonesia', 'mf'),
(153, 'dwiky hardiansyah', 'bandung', '2004-04-19', 'indonesia', 'mf'),
(154, 'stefano lilipaly', 'bandung', '1990-01-10', 'indonesia', 'f'),
(155, 'muhammad sihran', 'bandung', '1999-03-08', 'indonesia', 'f'),
(156, 'asgal habib', 'bandung', '2004-07-08', 'indonesia', 'f'),
(157, 'dandy sonriza', 'bandung', '2002-11-12', 'indonesia', 'f'),
(158, 'terens puhiri', 'bandung', '1996-10-13', 'indonesia', 'f'),
(159, 'ari maring', 'bandung', '1998-06-15', 'indonesia', 'f'),
(160, 'arya gerryan', 'bandung', '2001-10-24', 'indonesia', 'f'),
(161, 'matheus pato', 'bandung', '1995-06-08', 'brasil', 'f'),
(162, 'léo gaúcho', 'bandung', '2001-08-03', 'brasil', 'f'),
(163, 'felipe cadenazzi', 'bandung', '1991-10-12', 'argentina', 'f'),
(164, 'ahmad nur hardianto', 'bandung', '1995-03-06', 'indonesia', 'f'),
(165, 'jelle goselink', 'bandung', '1999-07-31', 'belanda', 'f'),
(166, 'win naing tun', 'bandung', '2000-05-03', 'myanmar', 'f'),
(167, 'andy harjito', 'bandung', '2001-09-27', 'indonesia', 'f'),
(168, 'habibi jusuf', 'bandung', '1998-08-05', 'indonesia', 'f'),
(169, 'andritany', 'bandung', '1991-12-26', 'indonesia', 'gk'),
(170, 'cahya supriadi', 'bandung', '2003-02-11', 'indonesia', 'gk'),
(171, 'adre arido', 'bandung', '2004-08-13', 'indonesia', 'gk'),
(172, 'rizky ridho', 'bandung', '2001-11-21', 'indonesia', 'df'),
(173, 'ondrej kudela', 'bandung', '1987-03-26', 'republik ceko', 'df'),
(174, 'hansamu yama', 'bandung', '1995-01-16', 'indonesia', 'df'),
(175, 'muhammad ferarri', 'bandung', '2003-06-21', 'indonesia', 'df'),
(176, 'dandi maulana', 'bandung', '1998-06-17', 'indonesia', 'df'),
(177, 'akbar arjunsyah', 'bandung', '2001-07-21', 'indonesia', 'df'),
(178, 'dia syayid', 'bandung', '2004-12-12', 'indonesia', 'df'),
(179, 'maman abdurahman', 'bandung', '1982-05-12', 'indonesia', 'df'),
(180, 'firza andika', 'bandung', '1999-05-11', 'indonesia', 'df'),
(181, 'alwi fadilah', 'bandung', '2004-05-10', 'indonesia', 'df'),
(182, 'rio fahmi', 'bandung', '2001-10-06', 'indonesia', 'df'),
(183, 'raka cahyana', 'bandung', '2004-02-24', 'indonesia', 'df'),
(184, 'hanif sjahbandi', 'bandung', '1997-04-07', 'indonesia', 'mf'),
(185, 'resky fandi', 'bandung', '1999-09-06', 'indonesia', 'mf'),
(186, 'tony sucipto', 'bandung', '1986-02-12', 'indonesia', 'mf'),
(187, 'aditya warman', 'bandung', '2005-02-02', 'indonesia', 'mf'),
(188, 'syahrian abimanyu', 'bandung', '1999-04-25', 'indonesia', 'mf'),
(189, 'ramón bueno', 'bandung', '1995-02-07', 'spanyol', 'mf'),
(190, 'amar fadzillah', 'bandung', '2002-02-08', 'indonesia', 'mf'),
(191, 'ryo matsumura', 'bandung', '1994-06-15', 'jepang', 'mf'),
(192, 'maciej gajos', 'bandung', '1991-03-19', 'polandia', 'mf'),
(193, 'rayhan hannan', 'bandung', '2004-04-02', 'indonesia', 'mf'),
(194, 'witan', 'bandung', '2001-10-08', 'indonesia', 'f'),
(195, 'dony tri pamungkas', 'bandung', '2005-01-11', 'indonesia', 'f'),
(196, 'riko simanjuntak', 'bandung', '1992-01-26', 'indonesia', 'f'),
(197, 'alfriyanto nico', 'bandung', '2003-04-03', 'indonesia', 'f'),
(198, 'oliver bias', 'bandung', '2001-06-15', 'filipina', 'f'),
(199, 'zahaby gholy', 'bandung', '2008-12-05', 'indonesia', 'f'),
(200, 'gustavo', 'bandung', '1996-07-25', 'brasil', 'f'),
(201, 'aji kusuma', 'bandung', '1999-01-30', 'indonesia', 'f'),
(202, 'marko simic', 'bandung', '1988-01-23', 'kroasia', 'f'),
(203, 'sandi samosir', 'bandung', '2002-01-08', 'indonesia', 'f'),
(204, 'ernando ari', 'bandung', '2002-02-27', 'indonesia', 'gk'),
(205, 'andhika ramadhani', 'bandung', '1999-01-05', 'indonesia', 'gk'),
(206, 'aditya arya', 'bandung', '2004-01-01', 'indonesia', 'gk'),
(207, 'lalu rizki', 'bandung', '2004-02-05', 'indonesia', 'gk'),
(208, 'miftakhul yunan', 'bandung', '2003-06-17', 'indonesia', 'gk'),
(209, 'dusan stevanovic', 'bandung', '1996-06-22', 'serbia', 'df'),
(210, 'kadek raditya', 'bandung', '1999-06-13', 'indonesia', 'df'),
(211, 'yan victor', 'bandung', '1995-09-18', 'brasil', 'df'),
(212, 'yohanes kandaimu', 'bandung', '1995-08-12', 'indonesia', 'df'),
(213, 'riswan lauhin', 'bandung', '1998-08-08', 'indonesia', 'df'),
(214, 'roy ivansyah', 'bandung', '2001-03-18', 'indonesia', 'df'),
(215, 'reva adi', 'bandung', '1996-09-01', 'indonesia', 'df'),
(216, 'mikael tata', 'bandung', '2004-05-10', 'indonesia', 'df'),
(217, 'salman alfarid', 'bandung', '2002-04-16', 'indonesia', 'df'),
(218, 'rifqi arya', 'bandung', '2000-05-30', 'indonesia', 'df'),
(219, 'arief catur', 'bandung', '1999-07-25', 'indonesia', 'df'),
(220, 'nuri fasya', 'bandung', '1999-01-23', 'indonesia', 'df'),
(221, 'george brown', 'bandung', '1999-06-04', 'indonesia', 'df'),
(222, 'alfan suaib', 'bandung', '2004-03-24', 'indonesia', 'df'),
(223, 'alwi slamat', 'bandung', '1998-12-16', 'indonesia', 'mf'),
(224, 'andre oktaviansyah', 'bandung', '2002-10-23', 'indonesia', 'mf'),
(225, 'ripal wahyudi', 'bandung', '2000-10-10', 'indonesia', 'mf'),
(226, 'muhammad hidayat', 'bandung', '1996-04-26', 'indonesia', 'mf'),
(227, 'risky dwiyan', 'bandung', '1999-04-01', 'indonesia', 'mf'),
(228, 'sho yamamoto', 'bandung', '1996-11-12', 'jepang', 'mf'),
(229, 'brylian aldama', 'bandung', '2002-02-23', 'indonesia', 'mf'),
(230, 'zé valente', 'bandung', '1994-05-14', 'portugal', 'mf'),
(231, 'ui-young song', 'bandung', '1993-11-08', 'singapura', 'mf'),
(232, 'toni firmansyah', 'bandung', '2005-01-14', 'indonesia', 'mf'),
(233, 'saiful', 'bandung', '2002-09-09', 'indonesia', 'mf'),
(234, 'bruno', 'bandung', '1999-04-08', 'brasil', 'f'),
(235, 'róbson duarte', 'bandung', '1993-06-20', 'brasil', 'f'),
(236, 'kasim botan', 'bandung', '1997-04-14', 'indonesia', 'f'),
(237, 'oktafianus fernando', 'bandung', '1993-10-04', 'indonesia', 'f'),
(238, 'muhammad iqbal', 'bandung', '2000-10-27', 'indonesia', 'f'),
(239, 'denny agus', 'bandung', '2000-08-11', 'indonesia', 'f'),
(240, 'paulo victor', 'bandung', '1994-09-13', 'brasil', 'f'),
(241, 'wildan ramdhani', 'bandung', '1998-12-24', 'indonesia', 'f'),
(242, 'paulo henrique', 'bandung', '1991-03-30', 'brasil', 'f'),
(243, 'kito chandra', 'bandung', '1994-08-19', 'indonesia', 'f'),
(244, 'ferdinan sinaga', 'bandung', '1988-09-18', 'indonesia', 'f'),
(286, 'adi satryo', 'bandung', '2001-07-07', 'indonesia', 'gk'),
(287, 'rizky darmawan', 'bandung', '1994-02-05', 'indonesia', 'gk'),
(288, 'syaiful', 'bandung', '1993-06-11', 'indonesia', 'gk'),
(289, 'lucão', 'bandung', '1993-07-10', 'brasil', 'df'),
(290, 'wahyu prasetyo', 'bandung', '1998-03-21', 'indonesia', 'df'),
(291, 'sabillah', 'bandung', '1994-05-10', 'indonesia', 'df'),
(292, 'syiha buddin', 'bandung', '2001-04-05', 'indonesia', 'df'),
(293, 'brandon scheunemann', 'bandung', '2005-03-09', 'indonesia', 'df'),
(294, 'giovani numberi', 'bandung', '2000-04-22', 'indonesia', 'df'),
(295, 'haykal alhafiz', 'bandung', '2001-03-24', 'indonesia', 'df'),
(296, 'barnabas sobor', 'bandung', '2003-04-13', 'indonesia', 'df'),
(297, 'habil akbar', 'bandung', '2006-05-25', 'indonesia', 'df'),
(298, 'bahril fahreza', 'bandung', '2001-02-16', 'indonesia', 'df'),
(299, 'fredyan wahyu', 'bandung', '1998-04-11', 'indonesia', 'df'),
(300, 'bayu fiqri', 'bandung', '2001-08-10', 'indonesia', 'df'),
(301, 'boubakary diarra', 'bandung', '1993-08-30', 'prancis', 'mf'),
(302, 'alfeandra dewangga', 'bandung', '2001-06-28', 'indonesia', 'mf'),
(303, 'luthfi kamal', 'bandung', '1999-01-20', 'indonesia', 'mf'),
(304, 'ridho syuhada', 'bandung', '2004-06-18', 'indonesia', 'mf'),
(305, 'tri setiawan', 'bandung', '2004-05-20', 'indonesia', 'mf'),
(306, 'evan dimas', 'bandung', '1995-03-13', 'indonesia', 'mf'),
(307, 'delvin rumbino', 'bandung', '1995-06-03', 'indonesia', 'mf'),
(308, 'azyah madilesa', 'bandung', '2005-11-25', 'indonesia', 'mf'),
(309, 'fariq aqmal', 'bandung', '2004-05-01', 'indonesia', 'mf'),
(310, 'david maulana', 'bandung', '1996-09-02', 'indonesia', 'mf'),
(311, 'gian zola', 'bandung', '1998-08-05', 'indonesia', 'mf'),
(312, 'taisei marukawa', 'bandung', '1997-01-30', 'jepang', 'f'),
(313, 'wawan febrianto', 'bandung', '1994-02-23', 'indonesia', 'f'),
(314, 'vitinho', 'bandung', '1993-05-10', 'brasil', 'f'),
(315, 'riyan ardiansyah', 'bandung', '1996-05-14', 'indonesia', 'f'),
(316, 'rizky dwi', 'bandung', '1999-04-09', 'indonesia', 'f'),
(317, 'mohammad akrom', 'bandung', '2003-02-28', 'indonesia', 'f'),
(318, 'debby liana', 'bandung', '2005-12-21', 'indonesia', 'f'),
(319, 'jorry guruh', 'bandung', '2001-03-18', 'indonesia', 'f'),
(320, 'carlos fortes', 'bandung', '1994-11-09', 'tanjung verde', 'f'),
(321, 'basajum latuconsina', 'bandung', '2005-05-17', 'indonesia', 'f'),
(322, 'dikri yusron', 'bandung', '1995-01-08', 'indonesia', 'gk'),
(323, 'kartika ajie', 'bandung', '1996-06-20', 'indonesia', 'gk'),
(324, 'miswar saputra', 'bandung', '1996-04-19', 'indonesia', 'gk'),
(325, 'eko saputro', 'bandung', '1999-03-27', 'indonesia', 'gk'),
(326, 'anderson', 'bandung', '1993-03-04', 'brasil', 'df'),
(327, 'hamra hehanussa', 'bandung', '1999-07-01', 'indonesia', 'df'),
(328, 'mario yagalo', 'bandung', '1993-04-21', 'indonesia', 'df'),
(329, 'gunawan dwi cahyo', 'bandung', '1989-04-20', 'indonesia', 'df'),
(330, 'hary nasution', 'bandung', '2000-02-16', 'indonesia', 'df'),
(331, 'yusuf meilana', 'bandung', '1998-05-04', 'indonesia', 'df'),
(332, 'rangga widiansyah', 'bandung', '2002-04-24', 'indonesia', 'df'),
(333, 'simen lyngbø', 'bandung', '1998-02-18', 'filipina', 'df'),
(334, 'agil munawar', 'bandung', '1996-06-10', 'indonesia', 'df'),
(335, 'nuri fasya', 'bandung', '1999-01-23', 'indonesia', 'df'),
(336, 'rohit chand', 'bandung', '1992-03-01', 'nepal', 'mf'),
(337, 'arthur irawan', 'bandung', '1993-03-03', 'indonesia', 'mf'),
(338, 'ahmad agung', 'bandung', '1996-03-09', 'indonesia', 'mf'),
(339, 'muhammad taufiq', 'bandung', '1986-11-29', 'indonesia', 'mf'),
(340, 'bayu otto', 'bandung', '1999-10-15', 'indonesia', 'mf'),
(341, 'adi eko', 'bandung', '1994-01-18', 'indonesia', 'mf'),
(342, 'fitra ridwan', 'bandung', '1994-03-16', 'indonesia', 'mf'),
(343, 'zé valente', 'bandung', '1994-05-14', 'portugal', 'mf'),
(344, 'renan silva', 'bandung', '1989-01-02', 'brasil', 'mf'),
(345, 'rendy juliansyah', 'bandung', '2002-07-27', 'indonesia', 'mf'),
(346, 'riyatno abiyoso', 'bandung', '1999-01-18', 'indonesia', 'f'),
(347, 'yohanes pahabol', 'bandung', '1992-01-16', 'indonesia', 'f'),
(348, 'faris aditama', 'bandung', '1988-02-19', 'indonesia', 'f'),
(349, 'miftahul hamdi', 'bandung', '1995-12-13', 'indonesia', 'f'),
(350, 'jeam kelly sroyer', 'bandung', '2002-12-11', 'indonesia', 'f'),
(351, 'supriadi', 'bandung', '2002-05-23', 'indonesia', 'f'),
(352, 'irfan bachdim', 'bandung', '1988-08-11', 'indonesia', 'f'),
(353, 'flávio silva', 'bandung', '1996-04-03', 'portugal', 'f'),
(354, 'mohammad khanafi', 'bandung', '1997-11-30', 'indonesia', 'f'),
(355, 'jefinho', 'bandung', '1994-05-25', 'brasil', 'f'),
(356, 'anthony pinthus', 'bandung', '1998-04-04', 'filipina', 'gk'),
(357, 'muhammad ridwan', 'bandung', '1991-03-26', 'indonesia', 'gk'),
(358, 'dimas fani', 'bandung', '2000-05-18', 'indonesia', 'gk'),
(359, 'safaat romadhona', 'bandung', '2002-11-18', 'indonesia', 'gk'),
(360, 'thales', 'bandung', '1993-04-06', 'brasil', 'df'),
(361, 'nurdiansyah', 'bandung', '1998-12-18', 'indonesia', 'df'),
(362, 'ifan nanda', 'bandung', '2001-03-29', 'indonesia', 'df'),
(363, 'leonard tupamahu', 'bandung', '1983-07-09', 'indonesia', 'df'),
(364, 'abduh lestaluhu', 'bandung', '1993-10-16', 'indonesia', 'df'),
(365, 'kevin gomes', 'bandung', '1998-06-24', 'indonesia', 'df'),
(366, 'derry rachman', 'bandung', '1994-12-15', 'indonesia', 'df'),
(367, 'ibrahim sanjaya', 'bandung', '1997-08-26', 'indonesia', 'df'),
(368, 'nyoman ansanay', 'bandung', '2001-07-08', 'indonesia', 'df'),
(369, 'bayu setiawan', 'bandung', '1998-12-27', 'indonesia', 'df'),
(370, 'jihad ayoub', 'bandung', '1995-03-30', 'lebanon', 'mf'),
(371, 'wahyudi hamisi', 'bandung', '1997-07-28', 'indonesia', 'mf'),
(372, 'kim kurniawan', 'bandung', '1990-03-23', 'indonesia', 'mf'),
(373, 'diop wamu', 'bandung', '2002-06-20', 'indonesia', 'mf'),
(374, 'jonathan bustos', 'bandung', '1994-06-29', 'argentina', 'mf'),
(375, 'todd ferre', 'bandung', '1999-03-15', 'indonesia', 'mf'),
(376, 'arlan', 'bandung', '2002-08-18', 'indonesia', 'mf'),
(377, 'zidan arrosyid', 'bandung', '2006-10-22', 'indonesia', 'mf'),
(378, 'kei sano', 'bandung', '1992-04-03', 'jepang', 'f'),
(379, 'ricky cawor', 'bandung', '1998-01-26', 'indonesia', 'f'),
(380, 'haris tuharea', 'bandung', '1994-11-22', 'indonesia', 'f'),
(381, 'esteban vizcarra', 'bandung', '1986-04-11', 'indonesia', 'f'),
(382, 'dominikus dion', 'bandung', '2004-10-14', 'indonesia', 'f'),
(383, 'elvis kamsoba', 'bandung', '1996-07-21', 'burundi', 'f'),
(384, 'irkham mila', 'bandung', '1998-05-02', 'indonesia', 'f'),
(385, 'hokky caraka', 'bandung', '2004-08-21', 'indonesia', 'f'),
(386, 'yevgen bokhashvili', 'bandung', '1993-01-05', 'ukraina', 'f'),
(387, 'saddam gaffar', 'bandung', '2001-09-24', 'indonesia', 'f'),
(388, 'riki dwi saputro', 'bandung', '1995-02-20', 'indonesia', 'f'),
(389, 'ajak riak', 'bandung', '2000-12-12', 'sudan selatan', 'f');

-- --------------------------------------------------------

--
-- Table structure for table `plays_for`
--

CREATE TABLE `plays_for` (
  `id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `jersey_number` int(10) UNSIGNED NOT NULL,
  `join_date` date NOT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plays_for`
--

INSERT INTO `plays_for` (`id`, `player_id`, `team_id`, `jersey_number`, `join_date`, `end_date`) VALUES
(30, 1, 1, 1, '2023-11-27', NULL),
(31, 2, 1, 14, '2020-01-16', NULL),
(32, 3, 1, 99, '2023-07-01', NULL),
(33, 4, 1, 50, '2024-07-01', NULL),
(34, 5, 1, 2, '2019-08-15', NULL),
(35, 6, 1, 4, '2024-07-10', NULL),
(36, 7, 1, 5, '2020-09-15', NULL),
(37, 8, 1, 17, '2024-07-03', NULL),
(38, 9, 1, 16, '2019-04-18', NULL),
(39, 10, 1, 32, '2020-01-01', NULL),
(40, 11, 1, 30, '2024-07-01', NULL),
(41, 12, 1, 97, '2023-07-01', NULL),
(42, 13, 1, 56, '2023-01-26', NULL),
(43, 14, 1, 12, '2017-01-01', NULL),
(44, 15, 1, 53, '2022-04-05', NULL),
(45, 16, 1, 11, '2016-12-26', NULL),
(46, 17, 1, 6, '2022-05-01', NULL),
(47, 18, 1, 23, '2021-06-30', NULL),
(48, 19, 1, 18, '2024-07-18', NULL),
(49, 20, 1, 7, '2019-01-01', NULL),
(50, 21, 1, 10, '2023-07-01', NULL),
(51, 22, 1, 71, '2024-07-01', NULL),
(52, 23, 1, 94, '2024-07-27', NULL),
(53, 24, 1, 77, '2022-04-13', NULL),
(54, 25, 1, 13, '2016-01-01', NULL),
(55, 26, 1, 96, '2023-07-01', NULL),
(56, 27, 1, 37, '2021-08-29', NULL),
(57, 28, 1, 9, '2024-07-14', NULL),
(58, 29, 1, 19, '2021-12-15', NULL),
(61, 30, 2, 1, '2022-05-19', NULL),
(62, 31, 2, 31, '2022-05-12', NULL),
(63, 32, 2, 77, '2021-08-27', NULL),
(64, 33, 2, 47, '2023-10-31', NULL),
(65, 34, 2, 5, '2022-06-13', NULL),
(66, 35, 2, 76, '2024-07-01', NULL),
(67, 36, 2, 44, '2023-07-01', NULL),
(68, 37, 2, 43, '2024-07-19', NULL),
(69, 38, 2, 3, '2023-01-30', NULL),
(70, 39, 2, 26, '2021-04-17', NULL),
(71, 40, 2, 13, '2023-07-01', NULL),
(72, 41, 2, 34, '2023-07-01', NULL),
(73, 42, 2, 36, '2024-07-17', NULL),
(74, 43, 2, 68, '2024-07-02', NULL),
(75, 44, 2, 37, '2022-06-25', NULL),
(76, 45, 2, 47, '2023-07-01', NULL),
(77, 46, 2, 69, '2024-07-01', NULL),
(78, 47, 2, 11, '2022-05-19', NULL),
(79, 48, 2, 30, '2021-04-29', NULL),
(80, 49, 2, 87, '2024-07-24', NULL),
(81, 50, 2, 22, '2022-05-12', NULL),
(82, 51, 2, 27, '2021-05-01', NULL),
(83, 52, 2, 36, '2024-07-01', NULL),
(84, 53, 2, 8, '2022-05-12', NULL),
(85, 54, 2, 87, '2019-01-01', NULL),
(86, 55, 2, 10, '2022-06-13', NULL),
(87, 56, 2, 14, '2023-11-28', NULL),
(88, 57, 2, 16, '2022-05-20', NULL),
(89, 58, 2, 78, '2022-06-01', NULL),
(90, 59, 2, 29, '2023-07-01', NULL),
(91, 60, 2, 18, '2021-04-24', NULL),
(92, 61, 2, 64, '2024-07-19', NULL),
(93, 62, 2, 7, '2021-04-17', NULL),
(94, 63, 2, 77, '2023-07-01', NULL),
(95, 64, 2, 67, '2024-07-18', NULL),
(96, 65, 2, 91, '2023-07-01', NULL),
(97, 66, 2, 25, '2023-07-01', NULL),
(98, 67, 2, 78, '2024-07-22', NULL),
(99, 68, 2, 36, '2022-06-25', NULL),
(100, 69, 2, 6, '2021-07-01', NULL),
(101, 70, 2, 54, '2024-07-07', NULL),
(102, 71, 2, 19, '2023-07-01', NULL),
(103, 72, 2, 99, '2023-07-01', NULL),
(104, 73, 2, 80, '2023-01-01', NULL),
(105, 74, 2, 92, '2022-08-01', NULL),
(106, 75, 2, 46, '2023-11-27', NULL),
(107, 76, 3, 30, '2019-01-01', NULL),
(108, 77, 3, 84, '2024-07-01', NULL),
(109, 78, 3, 66, '2022-06-15', NULL),
(110, 79, 3, 1, '2021-06-09', NULL),
(111, 80, 3, 21, '2023-01-01', NULL),
(112, 81, 3, 77, '2023-07-14', NULL),
(113, 82, 3, 4, '2022-06-04', NULL),
(114, 83, 3, 27, '2022-05-14', NULL),
(115, 84, 3, 39, '2024-07-01', NULL),
(116, 85, 3, 5, '2021-03-01', NULL),
(117, 86, 3, 68, '2023-07-20', NULL),
(118, 87, 3, 89, '2023-07-01', NULL),
(119, 88, 3, 80, '2024-07-01', NULL),
(120, 89, 3, 14, '2023-01-01', NULL),
(121, 90, 3, 77, '2023-11-01', NULL),
(122, 91, 3, 61, '2024-07-04', NULL),
(123, 92, 3, 23, '2021-03-20', NULL),
(124, 93, 3, 45, '2024-07-05', NULL),
(125, 94, 3, 74, '2022-01-01', NULL),
(126, 95, 3, 16, '2023-07-01', NULL),
(127, 96, 3, 48, '2017-12-01', NULL),
(128, 97, 3, 45, '2022-05-31', NULL),
(129, 98, 3, 8, '2022-06-01', NULL),
(130, 99, 3, 41, '2022-12-07', NULL),
(131, 100, 3, 36, '2024-07-06', NULL),
(132, 101, 3, 81, '2023-05-24', NULL),
(133, 102, 3, 17, '2011-07-01', NULL),
(134, 103, 3, 94, '2023-11-11', NULL),
(135, 104, 3, 39, '2022-06-06', NULL),
(136, 105, 3, 92, '2016-08-01', NULL),
(137, 106, 3, 33, '2023-09-21', NULL),
(138, 107, 3, 87, '2024-07-01', NULL),
(139, 108, 3, 22, '2020-02-01', NULL),
(140, 109, 3, 24, '2019-03-01', NULL),
(141, 110, 3, 11, '2022-06-01', NULL),
(142, 111, 3, 7, '2023-01-01', NULL),
(143, 112, 3, 38, '2024-07-01', NULL),
(144, 113, 3, 37, '2024-07-05', NULL),
(145, 114, 3, 20, '2023-07-01', NULL),
(146, 115, 3, 94, '2022-05-18', NULL),
(147, 116, 3, 88, '2023-11-01', NULL),
(148, 117, 3, 51, '2024-07-22', NULL),
(149, 118, 3, 9, '2022-08-01', NULL),
(150, 119, 3, 15, '2022-07-01', NULL),
(151, 120, 3, 18, '2024-07-01', NULL),
(152, 121, 3, 71, '2022-12-01', NULL),
(153, 122, 3, 99, '2023-11-21', NULL),
(154, 123, 3, 63, '2024-07-01', NULL),
(155, 124, 3, 25, '2023-07-01', NULL),
(156, 125, 3, 1, '2021-03-01', NULL),
(157, 126, 3, 63, '2023-01-01', NULL),
(158, 127, 3, 81, '2023-01-31', NULL),
(159, 128, 3, 4, '2023-07-01', NULL),
(160, 129, 3, 6, '2023-07-01', NULL),
(161, 130, 3, 13, '2022-05-01', NULL),
(162, 131, 3, 67, '2024-07-31', NULL),
(163, 132, 3, 74, '2024-07-01', NULL),
(164, 133, 3, 15, '2021-02-23', NULL),
(165, 134, 3, 44, '2023-01-16', NULL),
(166, 135, 3, 56, '2020-09-10', NULL),
(167, 136, 3, 22, '2023-07-01', NULL),
(168, 137, 3, 24, '2022-05-01', NULL),
(169, 138, 3, 76, '2024-07-01', NULL),
(170, 139, 3, 26, '2023-07-01', NULL),
(171, 140, 3, 54, '2023-01-21', NULL),
(172, 141, 3, 85, '2024-07-08', NULL),
(173, 142, 3, 52, '2024-07-01', NULL),
(174, 143, 3, 12, '2021-03-01', NULL),
(175, 144, 3, 16, '2020-10-03', NULL),
(176, 145, 3, 50, '2023-07-01', NULL),
(177, 146, 3, 8, '2021-12-15', NULL),
(178, 147, 3, 19, '2023-01-26', NULL),
(179, 148, 3, 80, '2023-10-10', NULL),
(180, 149, 3, 18, '2022-05-01', NULL),
(181, 150, 3, 17, '2023-07-01', NULL),
(182, 151, 3, 93, '2024-07-01', NULL),
(183, 152, 3, 46, '2024-07-01', NULL),
(184, 153, 3, 45, '2024-07-01', NULL),
(185, 154, 3, 14, '2022-05-01', NULL),
(186, 155, 3, 90, '2017-07-01', NULL),
(187, 156, 3, 75, '2024-07-01', NULL),
(188, 157, 3, 5, '2023-11-01', NULL),
(189, 158, 3, 28, '2015-01-01', NULL),
(190, 159, 3, 90, '2024-07-01', NULL),
(191, 160, 3, 30, '2020-02-06', NULL),
(192, 161, 3, 48, '2022-05-01', NULL),
(193, 162, 3, 80, '2024-07-01', NULL),
(194, 163, 3, 91, '2023-07-20', NULL),
(195, 164, 3, 9, '2022-05-01', NULL),
(196, 165, 3, 80, '2023-07-01', NULL),
(197, 166, 3, 99, '2023-07-01', NULL),
(198, 167, 3, 77, '2022-06-01', NULL),
(199, 168, 3, 94, '2023-11-21', NULL),
(200, 169, 5, 26, '2010-07-01', NULL),
(201, 170, 5, 50, '2021-03-18', NULL),
(202, 171, 5, 13, '2022-06-23', NULL),
(203, 172, 5, 74, '2023-07-01', NULL),
(204, 173, 5, 17, '2022-07-01', NULL),
(205, 174, 5, 23, '2022-04-06', NULL),
(206, 175, 5, 41, '2020-08-20', NULL),
(207, 176, 5, 65, '2023-01-04', NULL),
(208, 177, 5, 33, '2023-07-01', NULL),
(209, 178, 5, 55, '2024-07-01', NULL),
(210, 179, 5, 56, '2015-07-01', NULL),
(211, 180, 5, 11, '2022-04-03', NULL),
(212, 181, 5, 54, '2024-07-01', NULL),
(213, 182, 5, 2, '2021-08-01', NULL),
(214, 183, 5, 78, '2021-03-18', NULL),
(215, 184, 5, 19, '2022-04-03', NULL),
(216, 185, 5, 24, '2019-11-01', NULL),
(217, 186, 5, 6, '2019-01-18', NULL),
(218, 187, 5, 52, '2024-07-01', NULL),
(219, 188, 5, 8, '2022-01-12', NULL),
(220, 189, 5, 89, '2024-07-16', NULL),
(221, 190, 5, 49, '2023-07-01', NULL),
(222, 191, 5, 7, '2023-07-01', NULL),
(223, 192, 5, 10, '2023-07-14', NULL),
(224, 193, 5, 58, '2023-07-01', NULL),
(225, 194, 5, 42, '2023-01-30', NULL),
(226, 195, 5, 77, '2021-09-01', NULL),
(227, 196, 5, 25, '2018-02-01', NULL),
(228, 197, 5, 69, '2020-08-20', NULL),
(229, 198, 5, 22, '2023-07-20', NULL),
(230, 199, 5, 49, '2024-07-01', NULL),
(231, 200, 5, 70, '2024-07-01', NULL),
(232, 201, 5, 99, '2023-01-12', NULL),
(233, 202, 5, 9, '2023-07-01', NULL),
(234, 203, 5, 73, '2023-01-30', NULL),
(235, 204, 6, 21, '2020-01-05', NULL),
(236, 205, 6, 52, '2020-09-26', NULL),
(237, 206, 6, 64, '2022-07-10', NULL),
(238, 207, 6, 1, '2023-07-01', NULL),
(239, 208, 6, 15, '2023-07-01', NULL),
(240, 209, 6, 5, '2023-07-01', NULL),
(241, 210, 6, 23, '2023-07-01', NULL),
(242, 211, 6, 26, '2023-11-06', NULL),
(243, 212, 6, 64, '2023-07-01', NULL),
(244, 213, 6, 32, '2022-06-11', NULL),
(245, 214, 6, 17, '2023-11-16', NULL),
(246, 215, 6, 3, '2023-07-01', NULL),
(247, 216, 6, 25, '2023-11-08', NULL),
(248, 217, 6, 58, '2022-04-21', NULL),
(249, 218, 6, 73, '2023-07-01', NULL),
(250, 219, 6, 2, '2022-04-20', NULL),
(251, 220, 6, 79, '2023-07-01', NULL),
(252, 221, 6, 71, '2023-01-02', NULL),
(253, 222, 6, 28, '2023-11-15', NULL),
(254, 223, 6, 80, '2019-01-25', NULL),
(255, 224, 6, 8, '2022-04-06', NULL),
(256, 225, 6, 36, '2023-07-01', NULL),
(257, 226, 6, 96, '2017-03-22', NULL),
(258, 227, 6, 88, '2022-04-20', NULL),
(259, 228, 6, 35, '2022-06-01', NULL),
(260, 229, 6, 96, '2022-04-27', NULL),
(261, 230, 6, 38, '2023-01-06', NULL),
(262, 231, 6, 7, '2023-07-01', NULL),
(263, 232, 6, 68, '2023-07-01', NULL),
(264, 233, 6, 45, '2022-05-26', NULL),
(265, 234, 6, 99, '2023-07-01', NULL),
(266, 235, 6, 30, '2023-11-18', NULL),
(267, 236, 6, 77, '2023-07-01', NULL),
(268, 237, 6, 27, '2023-11-27', NULL),
(269, 238, 6, 6, '2023-01-03', NULL),
(270, 239, 6, 46, '2022-04-20', NULL),
(271, 240, 6, 88, '2023-01-11', NULL),
(272, 241, 6, 20, '2023-07-01', NULL),
(273, 242, 6, 9, '2023-11-15', NULL),
(274, 243, 6, 11, '2023-11-08', NULL),
(275, 244, 6, 89, '2023-07-01', NULL),
(276, 286, 7, 30, '2023-01-02', NULL),
(277, 287, 7, 52, '2023-07-01', NULL),
(278, 288, 7, 73, '2023-07-01', NULL),
(279, 289, 7, 93, '2023-07-01', NULL),
(280, 290, 7, 5, '2020-01-16', NULL),
(281, 291, 7, 81, '2023-07-01', NULL),
(282, 292, 7, 67, '2021-06-29', NULL),
(283, 293, 7, 58, '2023-01-15', NULL),
(284, 294, 7, 15, '2023-07-01', NULL),
(285, 295, 7, 3, '2023-07-01', NULL),
(286, 296, 7, 80, '2023-11-11', NULL),
(287, 297, 7, 91, '2024-01-24', NULL),
(288, 298, 7, 46, '2021-06-14', NULL),
(289, 299, 7, 46, '2019-05-09', NULL),
(290, 300, 7, 13, '2023-07-01', NULL),
(291, 301, 7, 21, '2023-07-01', NULL),
(292, 302, 7, 19, '2020-01-10', NULL),
(293, 303, 7, 32, '2023-01-03', NULL),
(294, 304, 7, 68, '2023-01-01', NULL),
(295, 305, 7, 68, '2023-07-01', NULL),
(296, 306, 7, 82, '2023-11-14', NULL),
(297, 307, 7, 69, '2022-05-10', NULL),
(298, 308, 7, 57, '2024-07-01', NULL),
(299, 309, 7, 47, '2024-07-01', NULL),
(300, 310, 7, 29, '2019-01-21', NULL),
(301, 311, 7, 11, '2023-07-01', NULL),
(302, 312, 7, 10, '2022-04-01', NULL),
(303, 313, 7, 74, '2022-05-11', NULL),
(304, 314, 7, 7, '2023-01-29', NULL),
(305, 315, 7, 14, '2019-01-01', NULL),
(306, 316, 7, 96, '2023-07-01', NULL),
(307, 317, 7, 28, '2023-07-01', NULL),
(308, 318, 7, 18, '2024-07-01', NULL),
(309, 319, 7, 99, '2020-01-01', NULL),
(310, 320, 7, 90, '2022-04-01', NULL),
(311, 321, 7, 92, '2024-07-01', NULL),
(312, 322, 8, 31, '2021-03-08', NULL),
(313, 323, 8, 81, '2022-04-14', NULL),
(314, 324, 8, 33, '2023-10-01', NULL),
(315, 325, 8, 66, '2023-07-01', NULL),
(316, 326, 8, 2, '2023-01-26', NULL),
(317, 327, 8, 16, '2023-01-09', NULL),
(318, 328, 8, 78, '2020-01-17', NULL),
(319, 329, 8, 91, '2023-07-01', NULL),
(320, 330, 8, 88, '2023-07-01', NULL),
(321, 331, 8, 7, '2017-01-01', NULL),
(322, 332, 8, 69, '2023-01-07', NULL),
(323, 333, 8, 20, '2023-06-01', NULL),
(324, 334, 8, 37, '2021-04-29', NULL),
(325, 335, 8, 57, '2023-11-15', NULL),
(326, 336, 8, 32, '2022-05-22', NULL),
(327, 337, 8, 8, '2021-12-15', NULL),
(328, 338, 8, 24, '2023-07-01', NULL),
(329, 339, 8, 86, '2022-04-20', NULL),
(330, 340, 8, 6, '2017-01-01', NULL),
(331, 341, 8, 11, '2018-01-01', NULL),
(332, 342, 8, 27, '2022-01-01', NULL),
(333, 343, 8, 28, '2023-11-14', NULL),
(334, 344, 8, 10, '2022-04-12', NULL),
(335, 345, 8, 94, '2022-05-25', NULL),
(336, 346, 8, 42, '2022-04-11', NULL),
(337, 347, 8, 17, '2022-05-20', NULL),
(338, 348, 8, 13, '2019-04-01', NULL),
(339, 349, 8, 14, '2023-01-12', NULL),
(340, 350, 8, 39, '2022-01-05', NULL),
(341, 351, 8, 54, '2023-07-01', NULL),
(342, 352, 8, 5, '2023-11-20', NULL),
(343, 353, 8, 77, '2023-01-11', NULL),
(344, 354, 8, 97, '2023-01-30', NULL),
(345, 355, 8, 9, '2023-07-11', NULL),
(346, 356, 9, 1, '2023-07-01', NULL),
(347, 357, 9, 12, '2022-04-23', NULL),
(348, 358, 9, 21, '2020-08-20', NULL),
(349, 359, 9, 31, '2023-07-01', NULL),
(350, 360, 9, 5, '2023-07-01', NULL),
(351, 361, 9, 4, '2023-07-01', NULL),
(352, 362, 9, 70, '2020-08-29', NULL),
(353, 363, 9, 88, '2023-07-01', NULL),
(354, 364, 9, 96, '2023-07-01', NULL),
(355, 365, 9, 30, '2023-01-20', NULL),
(356, 366, 9, 42, '2019-01-27', NULL),
(357, 367, 9, 22, '2022-04-23', NULL),
(358, 368, 9, 38, '2023-07-01', NULL),
(359, 369, 9, 72, '2023-07-01', NULL),
(360, 370, 9, 6, '2022-07-06', NULL),
(361, 371, 9, 33, '2023-07-01', NULL),
(362, 372, 9, 23, '2021-03-01', NULL),
(363, 373, 9, 88, '2023-07-01', NULL),
(364, 374, 9, 32, '2023-07-01', NULL),
(365, 375, 9, 46, '2022-05-11', NULL),
(366, 376, 9, 28, '2022-06-01', NULL),
(367, 377, 9, 97, '2024-07-01', NULL),
(368, 378, 9, 50, '2023-07-01', NULL),
(369, 379, 9, 11, '2023-01-19', NULL),
(370, 380, 9, 20, '2023-01-19', NULL),
(371, 381, 9, 8, '2023-07-01', NULL),
(372, 382, 9, 60, '2023-07-01', NULL),
(373, 383, 9, 7, '2023-11-21', NULL),
(374, 384, 9, 27, '2018-01-15', NULL),
(375, 385, 9, 80, '2022-05-10', NULL),
(376, 386, 9, 38, '2023-01-09', NULL),
(377, 387, 9, 9, '2019-08-29', NULL),
(378, 388, 9, 17, '2022-04-15', NULL),
(379, 389, 9, 10, '2023-11-24', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `stadium`
--

CREATE TABLE `stadium` (
  `id` int(11) NOT NULL,
  `name` varchar(64) NOT NULL,
  `city` varchar(64) NOT NULL,
  `capacity` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stadium`
--

INSERT INTO `stadium` (`id`, `name`, `city`, `capacity`) VALUES
(1, 'gelora bandung lautan api', 'bandung', 38000),
(2, 'batakan', 'balikpapan', 42000),
(3, 'manahan', 'solo', 20003),
(4, 'jakarta international stadium', 'jakarta', 82000),
(5, 'gelora bung tomo', 'surabaya', 46806),
(6, 'jatidiri', 'semarang', 18000),
(7, 'brawijaya', 'kediri', 10000),
(8, 'sultan agung', 'bantul', 35000),
(9, 'mandala krida international stadium', 'yogyakarta', 20000),
(10, 'tuban sport center', 'tuban', 25000),
(11, 'baharoeddin siregar', 'deli serdang', 15000),
(12, 'joyo kusumo', 'pati', 10000),
(13, 'wergu wetan', 'kudus', 15000),
(14, 'mandala', 'jayapura', 17407),
(15, 'letjen h.soedirman', 'bojonegoro', 20000),
(16, 'gelora bumi kartini', 'jepara', 25000);

-- --------------------------------------------------------

--
-- Table structure for table `team`
--

CREATE TABLE `team` (
  `id` int(11) NOT NULL,
  `name` varchar(64) NOT NULL,
  `founded_date` date NOT NULL,
  `city` varchar(64) DEFAULT NULL,
  `homebase` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `team`
--

INSERT INTO `team` (`id`, `name`, `founded_date`, `city`, `homebase`) VALUES
(1, 'persib', '1933-01-05', 'bandung', 1),
(2, 'psm', '1915-11-02', 'makasar', 2),
(3, 'persis', '1923-11-08', 'solo', 3),
(4, 'borneo fc', '2014-03-07', 'samarinda', 2),
(5, 'persija', '1928-11-28', 'jakarta', 4),
(6, 'persebaya', '1927-06-18', 'surabaya', 5),
(7, 'psis', '1932-05-18', 'semarang', 6),
(8, 'persik', '1950-05-09', 'kediri', 7),
(9, 'pss', '1976-05-20', 'sleman', 3),
(10, 'persiba', '1967-09-21', 'bantul', 8),
(11, 'psim', '1929-09-05', 'yogyakarta', 9),
(12, 'persela', '1967-04-18', 'lamongan', 10),
(13, 'psms', '1950-04-21', 'medan', 11),
(14, 'persipa', '1951-04-17', 'pati', 12),
(15, 'persiku', '1934-01-01', 'kudus', 13),
(16, 'persipura', '1963-05-01', 'jayapura', 14),
(17, 'persibo', '1949-03-12', 'bojonegoro', 15),
(18, 'persijap', '1954-04-11', 'jepara', 16);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `coach`
--
ALTER TABLE `coach`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `goal`
--
ALTER TABLE `goal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_goal_player` (`player_id`),
  ADD KEY `fk_goal_team` (`team_id`),
  ADD KEY `fk_goal_match` (`match_id`);

--
-- Indexes for table `league`
--
ALTER TABLE `league`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manages`
--
ALTER TABLE `manages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_manages_coach` (`coach_id`),
  ADD KEY `fk_manages_team` (`team_id`);

--
-- Indexes for table `match_fixture`
--
ALTER TABLE `match_fixture`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_match_fixture_league` (`league_id`),
  ADD KEY `fk_match_fixture_home_team` (`home_team_id`),
  ADD KEY `fk_match_fixture_away_team` (`away_team_id`),
  ADD KEY `fk_match_fixture_stadium` (`stadium_id`);

--
-- Indexes for table `participation`
--
ALTER TABLE `participation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_participation_team` (`team_id`),
  ADD KEY `fk_participation_league` (`league_id`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `plays_for`
--
ALTER TABLE `plays_for`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_plays_for_player` (`player_id`),
  ADD KEY `fk_plays_for_team` (`team_id`);

--
-- Indexes for table `stadium`
--
ALTER TABLE `stadium`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `team`
--
ALTER TABLE `team`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `coach`
--
ALTER TABLE `coach`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `goal`
--
ALTER TABLE `goal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `league`
--
ALTER TABLE `league`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `manages`
--
ALTER TABLE `manages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `match_fixture`
--
ALTER TABLE `match_fixture`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `participation`
--
ALTER TABLE `participation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `player`
--
ALTER TABLE `player`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=390;

--
-- AUTO_INCREMENT for table `plays_for`
--
ALTER TABLE `plays_for`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=380;

--
-- AUTO_INCREMENT for table `stadium`
--
ALTER TABLE `stadium`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `team`
--
ALTER TABLE `team`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `goal`
--
ALTER TABLE `goal`
  ADD CONSTRAINT `fk_goal_match` FOREIGN KEY (`match_id`) REFERENCES `match_fixture` (`id`),
  ADD CONSTRAINT `fk_goal_player` FOREIGN KEY (`player_id`) REFERENCES `player` (`id`),
  ADD CONSTRAINT `fk_goal_team` FOREIGN KEY (`team_id`) REFERENCES `team` (`id`);

--
-- Constraints for table `manages`
--
ALTER TABLE `manages`
  ADD CONSTRAINT `fk_manages_coach` FOREIGN KEY (`coach_id`) REFERENCES `coach` (`id`),
  ADD CONSTRAINT `fk_manages_team` FOREIGN KEY (`team_id`) REFERENCES `team` (`id`);

--
-- Constraints for table `match_fixture`
--
ALTER TABLE `match_fixture`
  ADD CONSTRAINT `fk_match_fixture_away_team` FOREIGN KEY (`away_team_id`) REFERENCES `team` (`id`),
  ADD CONSTRAINT `fk_match_fixture_home_team` FOREIGN KEY (`home_team_id`) REFERENCES `team` (`id`),
  ADD CONSTRAINT `fk_match_fixture_league` FOREIGN KEY (`league_id`) REFERENCES `league` (`id`),
  ADD CONSTRAINT `fk_match_fixture_stadium` FOREIGN KEY (`stadium_id`) REFERENCES `stadium` (`id`);

--
-- Constraints for table `participation`
--
ALTER TABLE `participation`
  ADD CONSTRAINT `fk_participation_league` FOREIGN KEY (`league_id`) REFERENCES `league` (`id`),
  ADD CONSTRAINT `fk_participation_team` FOREIGN KEY (`team_id`) REFERENCES `team` (`id`);

--
-- Constraints for table `plays_for`
--
ALTER TABLE `plays_for`
  ADD CONSTRAINT `fk_plays_for_player` FOREIGN KEY (`player_id`) REFERENCES `player` (`id`),
  ADD CONSTRAINT `fk_plays_for_team` FOREIGN KEY (`team_id`) REFERENCES `team` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
