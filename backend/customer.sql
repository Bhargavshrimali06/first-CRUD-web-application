-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 08:12 AM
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
-- Database: `customer_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` int(11) NOT NULL,
  `userName` varchar(100) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `date_of_birth` date NOT NULL,
  `password_hash` varchar(100) DEFAULT NULL,
  `Email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `userName`, `customer_name`, `date_of_birth`, `password_hash`, `Email`) VALUES
(7, 'shinshi02', 'shinron', '1987-01-30', '$2y$10$kRvk6IYK.kKAAL1Pq5hjVO8dIEGpDVxhPk6pYmdyQjydv351X0kdu', 'shinronshin@gmail.com'),
(8, 'tempest01', 'rimuru', '2003-06-27', '$2y$10$MpT.5FtNDXMsJ4lZFYHyj.wX56aWJNX/amWvRuP.x8nDxQrtDfxqK', 'tempestrimuru@gmail.com'),
(9, 'CrazyHeaven', 'bhargav', '2015-05-19', '$2y$10$V5dmJ8rClNuPoOo/BlI8n.RgMs4SisT9WY.//03Hj5AUZYhjOHoVq', 'bhargav11@gmail.com');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `userName` (`userName`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD UNIQUE KEY `Email_2` (`Email`),
  ADD UNIQUE KEY `userName_2` (`userName`,`Email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
