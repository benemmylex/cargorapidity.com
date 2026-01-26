-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 26, 2026 at 12:09 PM
-- Server version: 10.11.15-MariaDB
-- PHP Version: 8.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `qfsecure_Ship`
--

-- --------------------------------------------------------

--
-- Table structure for table `addtracking`
--

CREATE TABLE `addtracking` (
  `id` int(11) NOT NULL,
  `tracking_id` varchar(255) NOT NULL,
  `sender_name` varchar(255) NOT NULL,
  `sender_contact` varchar(255) NOT NULL,
  `sender_email` varchar(255) NOT NULL,
  `sender_address` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `dispatch_location` varchar(255) NOT NULL,
  `carrier` varchar(255) NOT NULL,
  `carrier_refrence_number` varchar(255) NOT NULL,
  `weight` varchar(255) NOT NULL,
  `payment_mode` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `receiver_name` varchar(255) NOT NULL,
  `receiver_contact` varchar(2555) NOT NULL,
  `receiver_email` varchar(255) NOT NULL,
  `receiver_address` varchar(255) NOT NULL,
  `destination` varchar(255) NOT NULL,
  `package_discription` varchar(255) NOT NULL,
  `dispach_date` date NOT NULL,
  `estimated_delivery_date` date NOT NULL,
  `shipment_mode` varchar(255) NOT NULL,
  `quantity` varchar(255) NOT NULL,
  `delivery_time` varchar(255) NOT NULL,
  `message` text DEFAULT NULL,
  `updated_time` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `current_location` varchar(255) DEFAULT NULL,
  `delivery_message` text DEFAULT NULL,
  `date_added` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `addtracking`
--

INSERT INTO `addtracking` (`id`, `tracking_id`, `sender_name`, `sender_contact`, `sender_email`, `sender_address`, `status`, `dispatch_location`, `carrier`, `carrier_refrence_number`, `weight`, `payment_mode`, `image`, `receiver_name`, `receiver_contact`, `receiver_email`, `receiver_address`, `destination`, `package_discription`, `dispach_date`, `estimated_delivery_date`, `shipment_mode`, `quantity`, `delivery_time`, `message`, `updated_time`, `current_location`, `delivery_message`, `date_added`) VALUES
(112, 'CR2509570869', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'Package about to leave Turkey, to USA.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2509570869.jpg', 'Karen M. Brown', '+1 540-322-7208', 'karenmb2023@gmail.com', '225 McKinney St. Fredericksburg,Va 22401', 'US', 'A Lock Box Containing Documents', '2025-10-12', '2025-10-15', 'Emirates Flights', '1', '10:30', NULL, '2025-10-14 12:34:58', NULL, NULL, '2025-10-14 12:34:58'),
(113, 'CR2541326968', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'Package about to leave Turkey, to USA.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2541326968.jpg', 'Pamela Nicole Watson', '+1 386-795-5958', 'vitalityoflife23@gmail.com', '818 Lewis Drive Daytona Beach Florida, 32117', 'US', 'A Lock Box Containing Documents', '2025-09-19', '2025-09-22', 'Emirates Flights', '1', '10:30', NULL, '2025-10-14 13:47:45', NULL, NULL, '2025-10-14 13:47:45'),
(114, 'CR2545091824', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'Package about to leave Turkey, to USA.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2545091824.jpg', 'Michele Johnson', '+1 601-621-1171', 'michelej008@gmail.com', '803 64th Avenue Meridian Mississippi 39307', 'US', 'A Lock Box Containing Documents', '2025-10-07', '2025-10-10', 'Emirates Flights', '1', '10:30', NULL, '2025-10-14 14:42:47', NULL, NULL, '2025-10-14 14:42:47'),
(115, 'CR2571607854', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'Package about to leave Dubai, to Turkey.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2571607854.jpg', 'Sheonna Fox', '+1 661-378-2519', 'sheonnafox@gmail.com', '1501 Ming Ave Apt 8 Bakersfield, CA 93304', 'US', 'A Lock Box Containing Documents', '2025-10-10', '2025-10-13', 'Emirates Flights', '1', '10:30', NULL, '2025-10-14 15:00:38', NULL, NULL, '2025-10-14 15:00:38'),
(116, 'CR2576134704', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'Package about to leave Turkey, to USA.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2576134704.jpg', 'Nilda Santiago', '+1 413-777-4267', 'nildaenidsantiago@gmail.com', 'Avenue Worcester, MA 01605', 'US', 'A Lock Box Containing Documents', '2025-09-22', '2025-09-25', 'Emirates Flights', '1', '10:30', NULL, '2025-10-14 15:08:09', NULL, NULL, '2025-10-14 15:08:09'),
(118, 'CR2551042935', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2551042935.jpg', 'Carla J Joseph', '+1 985-209-5879', 'josephcarlam@gmail.com', '526 St. Charles St.Thibodaux , La.70301', 'US', 'A Lock Box Containing Documents', '2025-10-18', '2025-10-21', 'Emirates Flights', '1', '10:30', NULL, '2025-10-20 11:05:31', 'USA', NULL, '2025-10-18 08:19:18'),
(119, 'CR2540809541', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2540809541.jpg', 'Ora A Downey', '+1 919-482-1101', 'ora467160@gmail.com', '409 W Front St, Oxford, NC 27565', 'US', 'A Lock Box Containing Documents', '2025-10-19', '2025-10-22', 'Emirates Flights', '1', '22:30', NULL, '2025-10-22 00:00:07', 'USA', NULL, '2025-10-19 02:11:21'),
(120, 'CR2583645728', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2583645728.jpg', 'LaKisha Wilson', '+1 317-654-9313', 'ldwilson899@yahoo.com', '9208 W 16th Street Indpls IN46234', 'US', 'A Lock Box Containing Documents', '2025-10-22', '2025-10-26', 'Emirates Flights', '1', '10:30', NULL, '2025-10-24 23:10:54', 'USA', NULL, '2025-10-22 00:28:08'),
(121, 'CR2528094026', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2528094026.jpg', 'Or Karen Gamble', '+1 346-341-4310', 'gamblekaren9@gmail.com', '10730 Glenora Drive, Houston Texas 77065 #1005', 'US', 'A Lock Box Containing Documents', '2025-11-02', '2025-11-05', 'Emirates Flights', '1', '10:30', NULL, '2025-11-04 10:40:20', 'USA', NULL, '2025-11-02 04:53:35'),
(122, 'CR2504164903', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2504164903.jpg', 'Taneshia Langford', '+1 205-401-5543', 'langford.taneshia120@gmail.com', '2903 Hunter Ridge Court Apt 302 Birmingham AL 35235', 'US', 'A Lock Box Containing Documents', '2025-11-12', '2025-11-15', 'Emirates Flights', '1', '10:30', NULL, '2025-11-14 12:44:41', 'USA', NULL, '2025-11-12 11:18:41'),
(123, 'CR2554572904', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2554572904.jpg', 'Tracy George', '+1 678-385-4543', 'tracy.george7277@yahoo.com', '980 Six Flags Rd Austell, GA 30168', 'US', 'A Lock Box Containing Documents', '2025-11-17', '2025-11-20', 'Emirates Flights', '1', '10:30', NULL, '2025-11-20 02:25:30', 'USA', NULL, '2025-11-17 00:21:54'),
(124, 'CR2517944562', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2517944562.jpg', 'Loresa D Lockett', '+1 917-292-9950', 'loresadlockettcovington@gmail.com', '1912 Mermaid Avenue 2floor, Brooklyn, NY 11224', 'US', 'A Lock Box Containing Documents', '2025-11-18', '2025-11-21', 'Emirates Flights', '1', '10:30', NULL, '2025-11-21 10:17:07', 'USA', NULL, '2025-11-18 10:05:42'),
(125, 'CR2533927708', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2533927708.jpg', 'Yolanda Belle', '+1 912-662-2697', 'queenhunt.41@gmail.com', '4126 3rd Street Garden City,GA 31408', 'US', 'A Lock Box Containing Documents', '2025-11-24', '2025-11-27', 'Emirates Flights', '1', '10:30', NULL, '2025-11-26 10:04:28', 'USA', NULL, '2025-11-24 15:01:22'),
(126, 'CR2566847071', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2566847071.jpg', 'Priscilia Benedicto', '+1 646-326-8772', 'prb9009@gmail.com', '140 Casals Place, apartment 25B, Bronx, NY 10475', 'US', 'A Lock Box Containing Documents', '2025-11-26', '2025-11-29', 'Emirates Flights', '1', '10:30', NULL, '2025-11-28 15:05:30', 'USA', NULL, '2025-11-26 02:20:44'),
(127, 'CR2557649470', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2557649470.jpg', 'Laroyce Renee Akers', '+1 334-314-3904', 'laroyceakers@gmail.com', '472 Rosedon Drive Montgomery, Alabama 36116', 'US', 'A Lock Box Containing Documents', '2025-11-27', '2025-11-30', 'Emirates Flights', '1', '20:30', NULL, '2025-11-29 13:03:39', 'USA', NULL, '2025-11-27 13:44:53'),
(128, 'CR2519709534', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2519709534.jpg', 'Paulette Brunt', '+1 616-206-8105', 'bruntpaulette@gmail.com', '12362 W State Ave Glendale AZ 85307', 'US', 'A Lock Box Containing Documents', '2025-11-27', '2025-12-01', 'Emirates Flights', '1', '10:30', NULL, '2025-11-30 16:20:10', 'USA', NULL, '2025-11-27 13:53:17'),
(129, 'CR2596041643', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2596041643.jpg', 'Roberta Brannon', '+1 301-466-0060', 'rbrannon1160@gmail.com', '200 Talbert Drive, Oxon Hill, MD 20745', 'US', 'A Lock Box Containing Documents', '2025-11-27', '2025-11-30', 'Emirates Flights', '1', '10:30', NULL, '2025-11-29 15:46:31', 'USA', NULL, '2025-11-27 13:58:48'),
(132, 'CR2535758471', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2535758471.jpg', 'Trina Walker', '+1 301-873-8563', 'angel2382000@gmail.com', '450 Warfield Dr. Apt 4056 Hyattsville, MD 20785', 'US', 'A Lock Box Containing Documents', '2025-12-15', '2025-12-18', 'Emirates Flights', '1', '10:30', NULL, '2026-01-01 13:30:46', 'Washington DC.', NULL, '2025-12-15 12:52:02'),
(133, 'CR2592871078', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2592871078.jpg', 'Megan Toney', '+1 803-215-3583', 'megstoney79@gmail.com', '7582 Stafford Rd, Unit 201 North Charleston, SCÂ 29406 USA', 'US', 'A Lock Box Containing Documents', '2025-12-15', '2025-12-19', 'Emirates Flights', '1', '10:30', NULL, '2025-12-19 13:04:14', 'USA', NULL, '2025-12-15 13:01:50'),
(134, 'CR2525360876', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2525360876.jpg', 'DEBORAH GRAVES-JONES', '+1 609-705-3876', 'jonesdeborah294@gmail.com', '705 RISLEY AVE PLEASANTVILLE, NEW JERSEY 08232', 'US', 'A Lock Box Containing Documents', '2025-12-20', '2025-12-23', 'Emirates Flights', '1', '10:30', NULL, '2026-01-22 07:41:16', 'Washington DC.', NULL, '2025-12-20 02:12:54'),
(135, 'CR2577819253', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2577819253.jpg', 'Talisa Young', '+1 904-438-0408', 'talisayoung.57.ty@gmail.com', '11100 Wingate Road Jacksonville florida 32218', 'US', 'A Lock Box Containing Documents', '2025-12-29', '2026-01-01', 'Emirates Flights', '1', '10:30', NULL, '2025-12-31 09:06:27', 'USA', NULL, '2025-12-29 00:35:17'),
(139, 'CR2607681736', 'Khalil Arham', '+9 22-4513-2683', 'khalilarham4555@gmail.com', 'BBMP EZ9X2C IND', 'On Hold', 'chhatrapati Shivaji Maharaj international Airport Mumbai, india to the United states.', 'COURIER', 'ASL/INT/456377', '14kg', '$3,500', 'CR2607681736.jpg', 'Cynthia Thomas', '+1  870-833-0444', 'msbossy1450@gmail.com', '225 John F Kennedy Dr. Camden Arkansas 71701', 'US', 'A Lock Box Containing Documents', '2026-01-13', '2026-01-17', 'Emirates Flights', '1', '10:30', NULL, '2026-01-16 09:26:22', 'USA', NULL, '2026-01-13 01:27:45'),
(140, 'CR2631281097', 'NATIONAL COURIER SEVICE', '+1 763-900-3269', 'nationalcourierservice89@gmail.cm', 'Unit 4, Tything Park, Tything Road East, Kinwarton, Alcester, Warwickshire, B49 6ES.', 'On Hold', 'Package about to leave Dubai, to Turkey.', 'COURIER', 'ASL/INT/456377', '14kg', '$1,500', 'CR2631281097.jpg', 'Pennirae Holloway', '+1 602-472-2759', 'phollowa@yahoo.com', '4841 n 111th In. Phoenix Arizona 85037', 'US', 'A Lock Box Containing Documents', '2026-01-22', '2026-01-26', 'Emirates Flights', '1', '10:30', NULL, '2026-01-26 09:58:42', '4841 n 111th In. Phoenix Arizona 85037', NULL, '2026-01-23 01:57:39');

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `email`, `password`) VALUES
(1, 'admin@gmail.com', '123456');

-- --------------------------------------------------------

--
-- Table structure for table `setting`
--

CREATE TABLE `setting` (
  `id` int(11) NOT NULL,
  `sitename` varchar(255) NOT NULL,
  `site_title` varchar(255) NOT NULL,
  `site_url` varchar(255) NOT NULL,
  `tracking_num` varchar(255) NOT NULL,
  `email_name` varchar(255) NOT NULL,
  `email_address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `setting`
--

INSERT INTO `setting` (`id`, `sitename`, `site_title`, `site_url`, `tracking_num`, `email_name`, `email_address`) VALUES
(1, 'Cargo Rapidity', 'Cargo Rapidity', 'cargorapidity.com', '0987654321', 'Cargo Rapidity', 'contact@cargorapidity.com');

-- --------------------------------------------------------

--
-- Table structure for table `track_update`
--

CREATE TABLE `track_update` (
  `id` int(11) NOT NULL,
  `track_num` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `date` varchar(255) NOT NULL,
  `time` varchar(255) NOT NULL,
  `note` varchar(255) NOT NULL,
  `current_location` varchar(255) NOT NULL,
  `invoice_sub_total` varchar(255) NOT NULL,
  `discount` varchar(255) NOT NULL,
  `tax` varchar(255) NOT NULL,
  `invoice_total` varchar(255) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `track_update`
--

INSERT INTO `track_update` (`id`, `track_num`, `status`, `date`, `time`, `note`, `current_location`, `invoice_sub_total`, `discount`, `tax`, `invoice_total`, `updated_at`) VALUES
(99, '1234567890', 'Active', '2024-03-21', '16:32', ' Your package is on the way', 'benin', '10', '6', '50', '66', '2024-03-28 14:47:22'),
(100, '1234567890', 'In Transit', '2024-03-28', '22:31', ' package on the way', 'lagos', '10', '12', '50', '72', '2024-03-28 14:47:20'),
(101, 'CL048134263', 'In Transit', '2024-04-05', '11:00', ' Packing delivery on his way', 'USA', '$25000', '$1000', '$200', '0', '2024-04-10 07:48:47'),
(102, 'CL048134263', 'On Hold', '2024-04-06', '11:00', ' Goods on his way', 'New Jersey', '$25000', '$1000', '$200', '0', '2024-04-10 07:53:41'),
(103, 'CL048134263', 'Awaiting Delivery', '2024-04-07', '12:00', ' Waiting to be packed', 'California', '$25000', '$1000', '$200', '0', '2024-04-10 07:55:49'),
(104, 'CL048134263', 'Delivered', '2024-04-09', '15:00', ' Delivered to clients', 'Bentley', '$25000', '$1000', '$200', '0', '2024-04-10 08:01:22'),
(105, 'CL041671498', 'Awaiting Delivery', '1999-01-06', '14:22', 'on hold', 'jos', '0', '0', '0', '0', '2025-09-15 23:27:03'),
(106, 'CR2551042935', 'Active', '2025-10-18', '14:25', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-10-18 08:55:37'),
(107, 'CR2551042935', 'In Transit', '2025-10-18', '14:50', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-10-18 09:20:27'),
(108, 'CR2551042935', 'Pending', '2025-10-19', '06:25', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-19 02:25:28'),
(109, 'CR2540809541', 'Active', '2025-10-19', '09:26', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-10-19 03:55:45'),
(110, 'CR2551042935', 'Active', '2025-10-19', '07:58', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-19 03:57:49'),
(111, 'CR2551042935', 'In Transit', '2025-10-19', '15:35', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-19 11:35:49'),
(112, 'CR2540809541', 'In Transit', '2025-10-19', '17:13', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-10-19 11:43:03'),
(113, 'CR2551042935', 'Pending', '2025-10-20', '12:07', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-20 09:07:27'),
(114, 'CR2551042935', 'Active', '2025-10-20', '12:12', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-20 09:11:37'),
(115, 'CR2540809541', 'Pending', '2025-10-20', '13:14', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-20 09:14:42'),
(116, 'CR2540809541', 'Active', '2025-10-20', '13:19', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-20 09:18:52'),
(117, 'CR2551042935', 'In Transit', '2025-10-20', '14:04', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-20 11:03:53'),
(118, 'CR2551042935', 'On Hold', '2025-10-20', '02:05', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-20 11:05:31'),
(119, 'CR2540809541', 'In Transit', '2025-10-20', '15:11', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-20 11:11:13'),
(120, 'CR2540809541', 'Pending', '2025-10-21', '07:18', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-21 04:17:46'),
(121, 'CR2540809541', 'Active', '2025-10-21', '07:20', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-21 04:19:53'),
(122, 'CR2540809541', 'On Hold', '2025-10-22', '03:00', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-22 00:00:07'),
(123, 'CR2583645728', 'Active', '2025-10-22', '06:02', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-10-22 00:32:20'),
(124, 'CR2583645728', 'In Transit', '2025-10-22', '19:14', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-10-22 11:44:53'),
(125, 'CR2583645728', 'Pending', '2025-10-23', '06:33', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-23 02:32:40'),
(126, 'CR2583645728', 'Active', '2025-10-23', '08:29', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-23 04:28:22'),
(127, 'CR2583645728', 'In Transit', '2025-10-23', '15:51', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-10-23 11:51:27'),
(128, 'CR2583645728', 'Pending', '2025-10-24', '18:20', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-24 03:19:35'),
(129, 'CR2583645728', 'Active', '2025-10-24', '06:32', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-24 03:31:50'),
(130, 'CR2583645728', 'On Hold', '2025-10-25', '14:11', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-10-24 23:10:54'),
(131, 'CR2528094026', 'Active', '2025-11-03', '08:15', 'Package about to leave Mumbai, Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-03 02:45:26'),
(132, 'CR2528094026', 'In Transit', '2025-11-03', '08:18', 'Package about to leave Mumbai, Indian, to Dubai.Â ', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-03 02:48:19'),
(133, 'CR2528094026', 'Pending', '2025-11-03', '10:33', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-03 06:33:37'),
(134, 'CR2528094026', 'Active', '2025-11-03', '10:39', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-03 06:38:44'),
(135, 'CR2528094026', 'In Transit', '2025-11-04', '04:23', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-04 00:22:38'),
(136, 'CR2528094026', 'Pending', '2025-11-04', '06:05', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-04 03:04:39'),
(137, 'CR2528094026', 'Active', '2025-11-04', '06:55', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-04 03:54:57'),
(138, 'CR2528094026', 'On Hold', '2025-11-04', '13:40', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-04 10:40:20'),
(139, 'CR2504164903', 'Active', '2025-11-13', '04:10', 'Package about to leave Mumbai, Indian, to Dubai.Â ', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-12 22:40:48'),
(140, 'CR2504164903', 'In Transit', '2025-11-13', '04:50', 'Package about to leave Mumbai, Indian, to Dubai.Â ', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-12 23:20:08'),
(141, 'CR2504164903', 'Pending', '2025-11-13', '15:03', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-13 11:03:54'),
(142, 'CR2504164903', 'Active', '2025-11-13', '15:31', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-13 11:30:18'),
(143, 'CR2504164903', 'In Transit', '2025-11-13', '04:48', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-14 00:47:55'),
(144, 'CR2504164903', 'In Transit', '2025-11-13', '04:48', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-14 00:48:36'),
(145, 'CR2504164903', 'Pending', '2025-11-14', '14:13', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-14 11:12:26'),
(146, 'CR2504164903', 'Active', '2025-11-14', '14:33', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-14 11:32:36'),
(147, 'CR2504164903', 'On Hold', '2025-11-14', '15:45', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-14 12:44:41'),
(148, 'CR2554572904', 'Active', '2025-11-17', '07:57', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-17 02:27:46'),
(149, 'CR2554572904', 'In Transit', '2025-11-17', '09:39', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-17 04:10:37'),
(150, 'CR2554572904', 'Pending', '2025-11-18', '13:57', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-18 09:56:40'),
(151, 'CR2554572904', 'Active', '2025-11-18', '02:00', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-18 10:00:27'),
(152, 'CR2554572904', 'In Transit', '2025-11-18', '22:09', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-18 18:09:09'),
(153, 'CR2517944562', 'Active', '2025-11-18', '23:44', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-18 18:13:57'),
(154, 'CR2517944562', 'In Transit', '2025-11-19', '17:58', 'Package about to leave Mumbai, India, to Dubai.Â ', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-19 12:28:25'),
(155, 'CR2554572904', 'Pending', '2025-11-19', '15:35', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-19 12:35:00'),
(156, 'CR2554572904', 'Active', '2025-11-19', '15:38', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-19 12:38:00'),
(157, 'CR2554572904', 'On Hold', '2025-11-20', '05:26', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-20 02:25:30'),
(158, 'CR2517944562', 'Pending', '2025-11-20', '06:28', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-20 02:28:20'),
(159, 'CR2517944562', 'Active', '2025-11-20', '06:33', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-20 02:33:24'),
(160, 'CR2517944562', 'In Transit', '2025-11-20', '07:00', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-20 03:00:08'),
(161, 'CR2517944562', 'Pending', '2025-11-20', '15:10', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-20 12:10:26'),
(162, 'CR2517944562', 'Active', '2025-11-21', '03:05', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-21 00:04:52'),
(163, 'CR2517944562', 'On Hold', '2025-11-21', '13:17', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-21 10:17:07'),
(164, 'CR2533927708', 'Active', '2025-11-24', '21:39', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-24 16:09:25'),
(165, 'CR2533927708', 'In Transit', '2025-11-25', '16:10', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-25 10:40:18'),
(166, 'CR2533927708', 'Pending', '2025-11-25', '17:14', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-25 13:14:07'),
(167, 'CR2533927708', 'Active', '2025-11-25', '19:39', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-25 15:39:10'),
(168, 'CR2533927708', 'In Transit', '2025-11-25', '20:48', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-25 16:48:16'),
(169, 'CR2533927708', 'Pending', '2025-11-26', '05:14', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-26 02:13:36'),
(170, 'CR2533927708', 'Active', '2025-11-26', '05:27', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-26 02:27:06'),
(171, 'CR2533927708', 'On Hold', '2025-11-26', '13:04', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-26 10:04:28'),
(172, 'CR2566847071', 'Active', '2025-11-26', '15:57', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-26 10:28:02'),
(173, 'CR2566847071', 'In Transit', '2025-11-26', '19:55', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-26 14:24:59'),
(174, 'CR2566847071', 'Pending', '2025-11-27', '08:12', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-27 04:11:32'),
(175, 'CR2566847071', 'Active', '2025-11-27', '17:25', 'Â Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-27 13:25:30'),
(176, 'CR2566847071', 'In Transit', '2025-11-27', '17:29', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-27 13:29:13'),
(177, 'CR2557649470', 'Active', '2025-11-27', '20:38', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-27 15:07:55'),
(178, 'CR2519709534', 'Active', '2025-11-27', '20:43', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-27 15:13:10'),
(179, 'CR2596041643', 'Active', '2025-11-27', '20:47', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-27 15:17:23'),
(180, 'CR2557649470', 'In Transit', '2025-11-27', '15:13', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-27 17:43:04'),
(181, 'CR2519709534', 'In Transit', '2025-11-27', '23:16', 'Â Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-27 17:45:53'),
(182, 'CR2596041643', 'In Transit', '2025-11-27', '23:18', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-11-27 17:48:20'),
(183, 'CR2566847071', 'Pending', '2025-11-28', '16:18', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-28 13:18:52'),
(184, 'CR2566847071', 'Active', '2025-11-28', '16:22', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-28 13:22:10'),
(185, 'CR2557649470', 'Pending', '2025-11-28', '17:27', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 13:27:09'),
(186, 'CR2519709534', 'Pending', '2025-11-28', '17:30', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 13:30:07'),
(187, 'CR2596041643', 'Pending', '2025-11-28', '17:36', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 13:36:11'),
(188, 'CR2566847071', 'On Hold', '2025-11-28', '18:05', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-28 15:05:30'),
(189, 'CR2557649470', 'Active', '2025-11-29', '03:38', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 23:38:28'),
(190, 'CR2557649470', 'In Transit', '2025-11-29', '03:43', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 23:42:40'),
(191, 'CR2519709534', 'Active', '2025-11-29', '03:46', 'Â Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 23:45:29'),
(192, 'CR2519709534', 'In Transit', '2025-11-29', '03:47', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 23:47:15'),
(193, 'CR2596041643', 'Active', '2025-11-29', '03:51', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 23:50:38'),
(194, 'CR2596041643', 'In Transit', '2025-11-29', '03:53', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-11-28 23:52:57'),
(195, 'CR2557649470', 'Pending', '2025-11-29', '13:53', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-29 10:52:29'),
(196, 'CR2557649470', 'Active', '2025-11-29', '14:00', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-29 10:59:43'),
(197, 'CR2557649470', 'On Hold', '2025-11-29', '16:04', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-29 13:03:39'),
(198, 'CR2596041643', 'Pending', '2025-11-29', '16:07', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-29 13:06:40'),
(199, 'CR2596041643', 'Active', '2025-11-29', '16:10', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-29 13:10:17'),
(200, 'CR2596041643', 'On Hold', '2025-11-29', '18:46', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-29 15:46:31'),
(201, 'CR2519709534', 'Pending', '2025-11-30', '14:40', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-11-30 11:39:44'),
(202, 'CR2519709534', 'Active', '2025-11-30', '19:18', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-30 16:17:48'),
(203, 'CR2519709534', 'On Hold', '2025-11-30', '19:20', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-11-30 16:20:10'),
(204, 'CR2535758471', 'Active', '2025-12-16', '04:36', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-12-15 23:05:54'),
(205, 'CR2535758471', 'In Transit', '2025-12-16', '04:51', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-12-15 23:21:25'),
(206, 'CR2592871078', 'Active', '2025-12-16', '04:58', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-12-15 23:27:26'),
(207, 'CR2592871078', 'In Transit', '2025-12-16', '05:00', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-12-15 23:29:32'),
(208, 'CR2535758471', 'Pending', '2025-12-16', '02:45', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-16 10:45:06'),
(209, 'CR2535758471', 'Pending', '2025-12-16', '02:45', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-16 10:46:42'),
(210, 'CR2592871078', 'Pending', '2025-12-16', '14:53', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-16 10:52:51'),
(211, 'CR2535758471', 'Active', '2025-12-17', '03:32', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-16 23:32:08'),
(212, 'CR2592871078', 'In Transit', '2025-12-17', '03:36', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-16 23:36:08'),
(213, 'CR2535758471', 'In Transit', '2025-12-17', '03:41', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-16 23:41:46'),
(214, 'CR2535758471', 'Pending', '2025-12-17', '17:46', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-12-17 14:45:32'),
(215, 'CR2535758471', 'Active', '2025-12-17', '17:50', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-12-17 14:49:29'),
(216, 'CR2535758471', 'On Hold', '2025-12-17', '17:52', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-12-17 14:51:54'),
(217, 'CR2592871078', 'Pending', '2025-12-18', '08:39', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-12-18 05:39:33'),
(218, 'CR2592871078', 'Active', '2025-12-19', '11:34', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-12-19 08:34:08'),
(219, 'CR2592871078', 'On Hold', '2025-12-19', '16:04', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-12-19 13:04:14'),
(220, 'CR2525360876', 'Active', '2025-12-20', '07:50', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-12-20 02:20:44'),
(221, 'CR2525360876', 'In Transit', '2025-12-20', '17:59', 'Package about to leave Mumbai, India, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-12-20 12:28:13'),
(222, 'CR2525360876', 'Pending', '2025-12-21', '15:43', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-21 11:42:53'),
(223, 'CR2525360876', 'Active', '2025-12-21', '16:05', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-21 12:04:32'),
(224, 'CR2525360876', 'In Transit', '2025-12-21', '16:08', 'Â Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-21 12:07:36'),
(225, 'CR2525360876', 'Pending', '2025-12-22', '08:46', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-12-22 05:46:11'),
(226, 'CR2525360876', 'Active', '2025-12-22', '16:56', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-12-22 13:55:43'),
(227, 'CR2525360876', 'On Hold', '2025-12-22', '16:58', 'Package about to leave Turkey, to USA.Â ', 'USA', '3500', '35', '14', '3479', '2025-12-22 13:57:30'),
(228, 'CR2577819253', 'Active', '2025-12-29', '09:03', 'Package about to leave Mumbai, Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-12-29 03:33:00'),
(229, 'CR2577819253', 'In Transit', '2025-12-29', '15:53', 'Package about to leave Mumbai, Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2025-12-29 10:24:00'),
(230, 'CR2577819253', 'Pending', '2025-12-30', '06:32', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-30 02:32:16'),
(231, 'CR2535758471', 'Pending', '2025-12-30', '06:29', 'Package about to leave Turkey, to Washington DC.', 'Washington DC.', '3500', '35', '14', '3479', '2025-12-30 03:30:04'),
(232, 'CR2577819253', 'Active', '2025-12-30', '07:36', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-30 03:36:12'),
(233, 'CR2535758471', 'Active', '2025-12-30', '06:40', 'Package about to leave Turkey, to Washington DC.', 'Washington DC.', '3500', '35', '14', '3479', '2025-12-30 03:40:08'),
(234, 'CR2535758471', 'In Transit', '2025-12-30', '12:58', 'Package about to leave Turkey, to Washington DC.', 'Washington DC.', '3500', '35', '14', '3479', '2025-12-30 09:57:52'),
(235, 'CR2577819253', 'In Transit', '2025-12-30', '14:01', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2025-12-30 10:01:02'),
(236, 'CR2577819253', 'Pending', '2025-12-31', '05:59', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-12-31 02:58:55'),
(237, 'CR2577819253', 'Active', '2025-12-31', '06:14', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-12-31 03:14:07'),
(238, 'CR2577819253', 'On Hold', '2025-12-31', '12:07', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2025-12-31 09:06:27'),
(239, 'CR2535758471', 'Pending', '2025-12-31', '21:15', 'Package about to leave Washington DC, to 450 Warfield Dr. Apt 4056 Hyattsville, MD 20785', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-01 02:14:43'),
(240, 'CR2535758471', 'Active', '2025-01-01', '02:11', 'Package about to leave Washington DC, toÂ 450 Warfield Dr. Apt 4056 Hyattsville, MD 20785', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-01 07:10:30'),
(241, 'CR2535758471', 'On Hold', '2026-01-01', '08:31', 'Package about to leave Washington DC, toÂ 450 Warfield Dr. Apt 4056 Hyattsville, MD 20785', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-01 13:30:46'),
(242, 'CR2607681736', 'Active', '2026-01-13', '10:01', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2026-01-13 04:31:31'),
(243, 'CR2607681736', 'In Transit', '2026-01-13', '22:30', 'Package about to leave Mumbai Indian, to Dubai.', 'ARAB EMIRATES DUBAi', '3500', '35', '14', '3479', '2026-01-13 17:00:22'),
(244, 'CR2607681736', 'Pending', '2026-01-14', '15:08', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2026-01-15 11:07:23'),
(245, 'CR2607681736', 'Active', '2026-01-15', '15:09', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2026-01-15 11:09:06'),
(246, 'CR2607681736', 'In Transit', '2026-01-15', '15:12', 'Package About to Leave Abu Dhahi international Airport (AUH) Dubai, to Turkey.', 'Turkey', '3500', '35', '14', '3479', '2026-01-15 11:11:24'),
(247, 'CR2607681736', 'Pending', '2026-01-16', '12:20', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2026-01-16 09:19:50'),
(248, 'CR2607681736', 'Active', '2026-01-16', '12:23', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2026-01-16 09:22:51'),
(249, 'CR2607681736', 'On Hold', '2026-01-16', '12:26', 'Package about to leave Turkey, to USA.', 'USA', '3500', '35', '14', '3479', '2026-01-16 09:26:22'),
(250, 'CR2525360876', 'Pending', '2026-01-19', '16:36', 'Package about to leave Turkey, to Washington DC.', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-19 13:35:59'),
(251, 'CR2525360876', 'Active', '2026-01-19', '17:38', 'Package about to leave Turkey, to Washington DC.', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-19 14:37:57'),
(252, 'CR2525360876', 'In Transit', '2026-01-19', '20:01', 'Package about to leave Turkey, to Washington DC.', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-19 17:00:49'),
(253, 'CR2525360876', 'Pending', '2026-01-21', '20:24', 'Package about to leave Washington DC, to 705 RISLEY AVE PLEASANTVILLE, NEW JERSEY 08232', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-22 01:23:40'),
(254, 'CR2525360876', 'Active', '2026-01-21', '20:30', 'Package about to leave Washington DC, toÂ 705 RISLEY AVE PLEASANTVILLE, NEW JERSEY 08232', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-22 01:29:54'),
(255, 'CR2525360876', 'On Hold', '2026-01-22', '02:41', 'Package about to leave Washington DC, toÂ 705 RISLEY AVE PLEASANTVILLE, NEW JERSEY 08232', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-22 07:41:16'),
(256, 'CR2631281097', 'Active', '2026-01-23', '06:50', 'Package about to leave Dubai, to Turkey.Â ', 'Turkey', '3500', '35', '14', '3479', '2026-01-23 02:50:01'),
(257, 'CR2631281097', 'In Transit', '2026-01-23', '07:19', 'Package about to leave Dubai, to Turkey.Â ', 'Turkey', '3500', '35', '14', '3479', '2026-01-23 03:19:38'),
(258, 'CR2631281097', 'Pending', '2026-01-24', '18:27', 'Package about to leave Turkey, to Washington DC', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-24 15:27:15'),
(259, 'CR2631281097', 'Active', '2026-01-24', '18:33', 'Package about to leave Turkey, to Washington DC', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-24 15:32:54'),
(260, 'CR2631281097', 'Pending', '2026-01-24', '18:40', 'Package about to leave Turkey, to Washington DC', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-24 15:39:38'),
(261, 'CR2631281097', 'Active', '2026-01-25', '04:15', 'Package about to leave Turkey, to Washington DC', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-25 01:15:17'),
(262, 'CR2631281097', 'In Transit', '2026-01-25', '04:18', 'Package about to leave Turkey, to Washington DC', 'Washington DC.', '3500', '35', '14', '3479', '2026-01-25 01:17:19'),
(263, 'CR2631281097', 'Pending', '2026-01-25', '13:02', 'Package about to leave Washington DC, to 4841 n 111th In. Phoenix Arizona 85037', '4841 n 111th In. Phoenix Arizona 85037', '3500', '35', '14', '3479', '2026-01-25 18:01:46'),
(264, 'CR2631281097', 'Active', '2026-01-26', '02:12', 'Package about to leave Washington DC, toÂ 4841 n 111th In. Phoenix Arizona 85037', '4841 n 111th In. Phoenix Arizona 85037', '3500', '35', '14', '3479', '2026-01-26 07:11:45'),
(265, 'CR2631281097', 'On Hold', '2026-01-26', '01:58', 'Package about to leave Washington DC, toÂ 4841 n 111th In. Phoenix Arizona 85037', '4841 n 111th In. Phoenix Arizona 85037', '3500', '35', '14', '3479', '2026-01-26 09:58:42'),
(266, 'CR2631281097', 'On Hold', '2026-01-26', '05:00', 'Package about to leave Washington DC, toÂ 4841 n 111th In. Phoenix Arizona 85037', '4841 n 111th In. Phoenix Arizona 85037', '3500', '35', '14', '3479', '2026-01-26 10:00:52');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addtracking`
--
ALTER TABLE `addtracking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `setting`
--
ALTER TABLE `setting`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `track_update`
--
ALTER TABLE `track_update`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addtracking`
--
ALTER TABLE `addtracking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=141;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `setting`
--
ALTER TABLE `setting`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `track_update`
--
ALTER TABLE `track_update`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=267;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
