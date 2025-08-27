-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 27, 2025 at 07:49 PM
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
-- Database: `ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `address`
--

CREATE TABLE `address` (
  `address_id` int(11) NOT NULL,
  `address_userid` int(11) NOT NULL,
  `address_lat` double NOT NULL,
  `address_long` double NOT NULL,
  `address_name` varchar(255) NOT NULL,
  `address_city` varchar(255) NOT NULL,
  `address_street` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `address`
--

INSERT INTO `address` (`address_id`, `address_userid`, `address_lat`, `address_long`, `address_name`, `address_city`, `address_street`) VALUES
(9, 37, 37.42656564634527, -122.08871684968473, 'new1', 'gaza', 'omar');

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `admin_name` varchar(100) NOT NULL,
  `admin_password` varchar(100) NOT NULL,
  `admin_phone` varchar(100) NOT NULL,
  `admin_email` varchar(100) NOT NULL,
  `admin_verifycode` int(11) NOT NULL,
  `admin_approve` tinyint(4) NOT NULL,
  `admin_create` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `admin_name`, `admin_password`, `admin_phone`, `admin_email`, `admin_verifycode`, `admin_approve`, `admin_create`) VALUES
(1, 'admin', '12344321', '0552956874', 'admin@gmail.com', 11111, 1, '2025-08-24 17:51:24');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(11) NOT NULL,
  `cart_usersid` int(11) NOT NULL,
  `cart_itemsid` int(11) NOT NULL,
  `cart_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`cart_id`, `cart_usersid`, `cart_itemsid`, `cart_order`) VALUES
(17, 37, 1, 44),
(18, 37, 1, 44),
(19, 37, 1, 44),
(20, 37, 4, 44),
(21, 37, 4, 44),
(22, 37, 1, 45),
(23, 37, 1, 45),
(24, 37, 4, 46),
(25, 37, 4, 46),
(26, 37, 1, 46),
(27, 37, 1, 47),
(28, 37, 4, 47),
(29, 37, 1, 48),
(30, 37, 4, 48),
(31, 37, 4, 48),
(32, 37, 1, 49),
(33, 37, 4, 49),
(34, 37, 1, 49),
(35, 37, 1, 50),
(36, 37, 1, 50),
(37, 37, 2, 50),
(38, 37, 1, 51),
(39, 37, 2, 51),
(40, 37, 2, 51),
(41, 37, 4, 52),
(42, 37, 4, 53),
(43, 37, 2, 54),
(44, 37, 4, 54),
(45, 37, 4, 55),
(46, 37, 4, 56),
(47, 37, 4, 57),
(48, 37, 4, 57),
(49, 37, 1, 57),
(50, 37, 4, 58),
(51, 37, 1, 58),
(52, 37, 2, 58),
(53, 37, 4, 58),
(54, 37, 2, 58),
(55, 37, 4, 58),
(56, 37, 4, 58),
(57, 37, 4, 59),
(61, 37, 4, 60),
(62, 37, 1, 60),
(63, 37, 4, 61),
(64, 37, 4, 63),
(65, 37, 2, 64),
(66, 37, 2, 64),
(67, 37, 2, 65),
(68, 37, 4, 66),
(69, 37, 4, 67),
(70, 37, 2, 68),
(71, 37, 2, 68),
(72, 37, 4, 69),
(73, 37, 4, 70),
(74, 37, 4, 70),
(75, 37, 2, 71),
(76, 37, 2, 71);

-- --------------------------------------------------------

--
-- Stand-in structure for view `cartview`
-- (See below for the actual view)
--
CREATE TABLE `cartview` (
`itemsprice` double
,`countitems` bigint(21)
,`cart_id` int(11)
,`cart_usersid` int(11)
,`cart_itemsid` int(11)
,`cart_order` int(11)
,`items_id` int(11)
,`items_name` varchar(100)
,`items_name_ar` varchar(100)
,`items_desc` varchar(255)
,`items_desc_ar` varchar(255)
,`items_image` varchar(255)
,`items_count` int(11)
,`items_active` tinyint(4)
,`items_price` float
,`items_discount` smallint(6)
,`items_time` timestamp
,`items_cat` int(11)
);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `categories_id` int(11) NOT NULL,
  `categories_name` varchar(100) NOT NULL,
  `categories_name_ar` varchar(100) NOT NULL,
  `categories_image` varchar(255) NOT NULL,
  `categories_datetime` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`categories_id`, `categories_name`, `categories_name_ar`, `categories_image`, `categories_datetime`) VALUES
(1, 'laptop', 'لابتوب', 'laptop.svg', '2023-09-11 16:09:37'),
(2, 'mobile', 'موبايل', 'mobile.svg', '2023-09-11 16:09:37'),
(3, 'shoes', 'احذية', 'shoes.svg', '2023-09-11 16:11:08'),
(4, 'dress', 'فستان', 'dress.svg', '2023-09-11 16:11:08'),
(5, 'camera', 'كاميرا', 'camera.svg', '2023-09-11 16:11:37');

-- --------------------------------------------------------

--
-- Table structure for table `coupon`
--

CREATE TABLE `coupon` (
  `coupon_id` int(11) NOT NULL,
  `coupon_name` varchar(50) NOT NULL,
  `coupon_discount` smallint(6) NOT NULL DEFAULT 0,
  `coupon_count` int(11) NOT NULL,
  `coupon_expiredate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `coupon`
--

INSERT INTO `coupon` (`coupon_id`, `coupon_name`, `coupon_discount`, `coupon_count`, `coupon_expiredate`) VALUES
(1, 'friday', 10, 96, '2025-09-30 18:11:32');

-- --------------------------------------------------------

--
-- Table structure for table `delivery`
--

CREATE TABLE `delivery` (
  `delivery_id` int(11) NOT NULL,
  `delivery_name` varchar(100) NOT NULL,
  `delivery_email` varchar(100) NOT NULL,
  `delivery_password` varchar(255) NOT NULL,
  `delivery_phone` varchar(100) NOT NULL,
  `delivery_verifycode` int(11) NOT NULL,
  `delivery_approve` tinyint(4) NOT NULL,
  `delivery_create` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `delivery`
--

INSERT INTO `delivery` (`delivery_id`, `delivery_name`, `delivery_email`, `delivery_password`, `delivery_phone`, `delivery_verifycode`, `delivery_approve`, `delivery_create`) VALUES
(1, 'ali', 'ali77@gmail.com', '123456789', '0599238012', 11111, 1, '2025-08-19');

-- --------------------------------------------------------

--
-- Table structure for table `favourite`
--

CREATE TABLE `favourite` (
  `favourite_id` int(11) NOT NULL,
  `favourite_usersid` int(11) NOT NULL,
  `favourite_itemsid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `favourite`
--

INSERT INTO `favourite` (`favourite_id`, `favourite_usersid`, `favourite_itemsid`) VALUES
(8, 34, 1),
(15, 37, 4);

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `items_id` int(11) NOT NULL,
  `items_name` varchar(100) NOT NULL,
  `items_name_ar` varchar(100) NOT NULL,
  `items_desc` varchar(255) NOT NULL,
  `items_desc_ar` varchar(255) NOT NULL,
  `items_image` varchar(255) NOT NULL,
  `items_count` int(11) NOT NULL,
  `items_active` tinyint(4) NOT NULL DEFAULT 1,
  `items_price` float NOT NULL,
  `items_discount` smallint(6) NOT NULL,
  `items_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `items_cat` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`items_id`, `items_name`, `items_name_ar`, `items_desc`, `items_desc_ar`, `items_image`, `items_count`, `items_active`, `items_price`, `items_discount`, `items_time`, `items_cat`) VALUES
(1, 'laptop surface go 2', 'لابتوب سيرفس تو', 'laptop amazing core i5 gen 11 Ram 12', 'لابتوب مميز معالج كور اي فايف رام 12', 'laptop22.png', 5, 1, 200, 10, '2023-09-13 16:13:35', 1),
(2, 'mobile s22 ultra', 'اس 22 الترا سامسونج', 'samsung s22 ultra Ram 12 hard 512 GB camera 100 mega', 'اس 22 الترا سامسونج رام 12 هارد 512 كاميرا 100 ميغا', 'samsung.jpg', 22, 1, 300, 0, '2023-09-13 16:13:35', 2),
(3, 'camera 250d canon', 'كاميرا 250 دي كانون', 'camera 22 megapixel 4k 30 frame', 'كاميرا بدقة 22 ميغا بكسل', 'camera.PNG', 3, 1, 20, 10, '2023-09-13 16:16:14', 5),
(4, 'laptop surface go 4', 'لابتوب سيرفس فور', 'good laptop , 8g ram , 500 gb storage', ' جيد , 8 غيغا رام ,500 غيغا بايت تخزين', 'laptop2.png', 4, 1, 350, 0, '2025-04-27 08:12:07', 1);

-- --------------------------------------------------------

--
-- Stand-in structure for view `itemsview`
-- (See below for the actual view)
--
CREATE TABLE `itemsview` (
`items_id` int(11)
,`items_name` varchar(100)
,`items_name_ar` varchar(100)
,`items_desc` varchar(255)
,`items_desc_ar` varchar(255)
,`items_image` varchar(255)
,`items_count` int(11)
,`items_active` tinyint(4)
,`items_price` float
,`items_discount` smallint(6)
,`items_time` timestamp
,`items_cat` int(11)
,`categories_id` int(11)
,`categories_name` varchar(100)
,`categories_name_ar` varchar(100)
,`categories_image` varchar(255)
,`categories_datetime` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `myfavourite`
-- (See below for the actual view)
--
CREATE TABLE `myfavourite` (
`favourite_id` int(11)
,`favourite_usersid` int(11)
,`favourite_itemsid` int(11)
,`items_id` int(11)
,`items_name` varchar(100)
,`items_name_ar` varchar(100)
,`items_desc` varchar(255)
,`items_desc_ar` varchar(255)
,`items_image` varchar(255)
,`items_count` int(11)
,`items_active` tinyint(4)
,`items_price` float
,`items_discount` smallint(6)
,`items_time` timestamp
,`items_cat` int(11)
,`users_id` int(11)
);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `notification_title` varchar(100) NOT NULL,
  `notification_body` varchar(200) NOT NULL,
  `notification_userid` int(11) NOT NULL,
  `notification_datetime` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `notification_title`, `notification_body`, `notification_userid`, `notification_datetime`) VALUES
(6, 'Success', 'This Order was approved', 37, '2025-08-03'),
(10, 'Success', 'This Order was approved', 37, '2025-08-04'),
(11, 'Success', 'This Order on the way', 37, '2025-08-21'),
(12, 'Success', 'This Order on the way', 37, '2025-08-21'),
(13, 'Success', 'This Order on the way', 37, '2025-08-21'),
(14, 'Success', 'This Order on the way', 37, '2025-08-21'),
(15, 'Success', 'This Order on the way', 37, '2025-08-21'),
(16, 'Success', 'This Order on the way111', 37, '2025-08-21');

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `offers_id` int(11) NOT NULL,
  `offers_title` varchar(100) NOT NULL,
  `offers_body` varchar(100) NOT NULL,
  `offers_deliverytime` int(11) NOT NULL DEFAULT 30
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `offers`
--

INSERT INTO `offers` (`offers_id`, `offers_title`, `offers_body`, `offers_deliverytime`) VALUES
(1, 'A Summer Surprise', 'Discount 30%', 34);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orders_id` int(11) NOT NULL,
  `orders_userid` int(11) NOT NULL,
  `orders_addressid` int(11) NOT NULL,
  `orders_type` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 => delivery; 1 => recive',
  `orders_paymentmethod` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 => cash ; 1 => card',
  `orders_price` int(11) NOT NULL,
  `orders_deliveryprice` int(11) NOT NULL,
  `orders_totalprice` int(11) NOT NULL,
  `orders_status` int(11) NOT NULL DEFAULT 0,
  `orders_delivery` int(11) NOT NULL DEFAULT 0,
  `orders_couponid` int(11) NOT NULL DEFAULT 0,
  `orders_rating` double NOT NULL DEFAULT 0,
  `orders_ratingnote` varchar(255) NOT NULL DEFAULT 'none',
  `orders_date` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`orders_id`, `orders_userid`, `orders_addressid`, `orders_type`, `orders_paymentmethod`, `orders_price`, `orders_deliveryprice`, `orders_totalprice`, `orders_status`, `orders_delivery`, `orders_couponid`, `orders_rating`, `orders_ratingnote`, `orders_date`) VALUES
(47, 37, 6, 1, 0, 580, 10, 590, 4, 0, 0, 5, 'very good', '2025-07-23'),
(51, 37, 1, 0, 1, 830, 10, 757, 2, 0, 1, 0, 'none', '2025-07-24'),
(52, 37, 0, 1, 0, 400, 0, 400, 0, 0, 0, 0, 'none', '2025-08-14'),
(56, 37, 9, 0, 0, 400, 10, 410, 2, 1, 0, 0, 'none', '2025-08-16'),
(57, 37, 0, 1, 0, 930, 0, 930, 4, 1, 0, 0, 'none', '2025-08-17'),
(58, 37, 0, 1, 1, 2230, 0, 2230, 3, 1, 0, 0, 'none', '2025-08-17');

-- --------------------------------------------------------

--
-- Stand-in structure for view `ordersdetailsview`
-- (See below for the actual view)
--
CREATE TABLE `ordersdetailsview` (
`itemsprice` double
,`countitems` bigint(21)
,`cart_id` int(11)
,`cart_usersid` int(11)
,`cart_itemsid` int(11)
,`cart_order` int(11)
,`items_id` int(11)
,`items_name` varchar(100)
,`items_name_ar` varchar(100)
,`items_desc` varchar(255)
,`items_desc_ar` varchar(255)
,`items_image` varchar(255)
,`items_count` int(11)
,`items_active` tinyint(4)
,`items_price` float
,`items_discount` smallint(6)
,`items_time` timestamp
,`items_cat` int(11)
,`orders_id` int(11)
,`orders_userid` int(11)
,`orders_addressid` int(11)
,`orders_type` tinyint(4)
,`orders_paymentmethod` tinyint(4)
,`orders_price` int(11)
,`orders_deliveryprice` int(11)
,`orders_totalprice` int(11)
,`orders_status` int(11)
,`orders_delivery` int(11)
,`orders_couponid` int(11)
,`orders_rating` double
,`orders_ratingnote` varchar(255)
,`orders_date` date
,`address_id` int(11)
,`address_userid` int(11)
,`address_lat` double
,`address_long` double
,`address_name` varchar(255)
,`address_city` varchar(255)
,`address_street` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `ordersview`
-- (See below for the actual view)
--
CREATE TABLE `ordersview` (
`orders_id` int(11)
,`orders_userid` int(11)
,`orders_addressid` int(11)
,`orders_type` tinyint(4)
,`orders_paymentmethod` tinyint(4)
,`orders_price` int(11)
,`orders_deliveryprice` int(11)
,`orders_totalprice` int(11)
,`orders_status` int(11)
,`orders_delivery` int(11)
,`orders_couponid` int(11)
,`orders_rating` double
,`orders_ratingnote` varchar(255)
,`orders_date` date
,`address_id` int(11)
,`address_userid` int(11)
,`address_lat` double
,`address_long` double
,`address_name` varchar(255)
,`address_city` varchar(255)
,`address_street` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `topsellingview`
-- (See below for the actual view)
--
CREATE TABLE `topsellingview` (
`countitems` bigint(21)
,`cart_id` int(11)
,`cart_usersid` int(11)
,`cart_itemsid` int(11)
,`cart_order` int(11)
,`items_id` int(11)
,`items_name` varchar(100)
,`items_name_ar` varchar(100)
,`items_desc` varchar(255)
,`items_desc_ar` varchar(255)
,`items_image` varchar(255)
,`items_count` int(11)
,`items_active` tinyint(4)
,`items_price` float
,`items_discount` smallint(6)
,`items_time` timestamp
,`items_cat` int(11)
,`itemsdiscountprice` double
);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `users_id` int(11) NOT NULL,
  `users_name` varchar(100) NOT NULL,
  `users_password` varchar(255) NOT NULL,
  `users_email` varchar(100) NOT NULL,
  `users_phone` varchar(100) NOT NULL,
  `users_verfiycode` int(11) NOT NULL,
  `users_approve` tinyint(4) NOT NULL DEFAULT 0,
  `users_create` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`users_id`, `users_name`, `users_password`, `users_email`, `users_phone`, `users_verfiycode`, `users_approve`, `users_create`) VALUES
(16, 'mohammad', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'mo7@gmail.com', '1234567891', 11111, 1, '2023-09-08 17:19:06'),
(17, 'ali', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'ali@gmail.com', '1234567892', 11111, 0, '2023-09-08 17:21:42'),
(18, 'omar', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'omar@gmail.com', '1234567893', 11111, 1, '2023-09-08 17:23:40'),
(30, 'mohammadshady', '38ec134bd21635085708ddd3e9cd15f48cc833b3', 'mosh90@gmail.com', '0599238065', 11111, 0, '2025-03-15 15:21:22'),
(31, 'ammar', 'ab4764a1ad99d79526686fff2c42fe44b8ec119e', 'ammmar7@gmail.com', '8657536365', 11111, 1, '2025-03-15 15:26:15'),
(32, 'bassam', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'beso@gmail.com', '0593405014', 11111, 1, '2025-03-15 15:39:12'),
(33, 'mohaad', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'mo77@gmail.com', '78654643547586', 11111, 1, '2025-04-14 05:23:45'),
(34, 'hassan2', '8cb2237d0679ca88db6464eac60da96345513964', 'hassan2@gmail.com', '123498765', 11111, 1, '2025-04-14 05:26:27'),
(35, 'hassan2', '8cb2237d0679ca88db6464eac60da96345513964', 'hassan3@gmail.com', '5436425634369', 11111, 0, '2025-04-27 08:36:20'),
(36, 'hassan2', '8cb2237d0679ca88db6464eac60da96345513964', 'hassan6@gmail.com', '5436425634368', 11111, 1, '2025-05-02 07:45:20'),
(37, 'rapha', '1234567', 'rapha7@gmail.com', '5436425634377', 11111, 1, '2025-05-03 07:00:36'),
(38, 'yamal', '123456', 'yamal19@gmail.com', '3526875534', 11111, 1, '2025-05-05 06:48:24'),
(39, 'lewa9', '123456', 'lewa9@gmail.com', '7326587348', 11110, 1, '2025-05-05 06:58:51'),
(40, 'beso8', '123456', 'beso8@gmail.com', '32534637566', 11111, 1, '2025-05-05 07:05:34'),
(41, 'pedri8', '123456', 'pedri8@gmail.com', '3547385683745', 11111, 1, '2025-05-05 07:16:02'),
(42, 'olmo20', '123456', 'olmo20@gmail.com', '12654363463', 11111, 1, '2025-05-05 07:20:57'),
(43, 'gavi6', '123456', 'gavi6@gmail.com', '12423546436543', 11111, 0, '2025-05-05 07:24:10');

-- --------------------------------------------------------

--
-- Structure for view `cartview`
--
DROP TABLE IF EXISTS `cartview`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `cartview`  AS SELECT sum(`items`.`items_price` - `items`.`items_price` * `items`.`items_discount` / 100) AS `itemsprice`, count(`cart`.`cart_itemsid`) AS `countitems`, `cart`.`cart_id` AS `cart_id`, `cart`.`cart_usersid` AS `cart_usersid`, `cart`.`cart_itemsid` AS `cart_itemsid`, `cart`.`cart_order` AS `cart_order`, `items`.`items_id` AS `items_id`, `items`.`items_name` AS `items_name`, `items`.`items_name_ar` AS `items_name_ar`, `items`.`items_desc` AS `items_desc`, `items`.`items_desc_ar` AS `items_desc_ar`, `items`.`items_image` AS `items_image`, `items`.`items_count` AS `items_count`, `items`.`items_active` AS `items_active`, `items`.`items_price` AS `items_price`, `items`.`items_discount` AS `items_discount`, `items`.`items_time` AS `items_time`, `items`.`items_cat` AS `items_cat` FROM (`cart` join `items` on(`items`.`items_id` = `cart`.`cart_itemsid`)) WHERE `cart`.`cart_order` = 0 GROUP BY `cart`.`cart_itemsid`, `cart`.`cart_usersid` ;

-- --------------------------------------------------------

--
-- Structure for view `itemsview`
--
DROP TABLE IF EXISTS `itemsview`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `itemsview`  AS SELECT `items`.`items_id` AS `items_id`, `items`.`items_name` AS `items_name`, `items`.`items_name_ar` AS `items_name_ar`, `items`.`items_desc` AS `items_desc`, `items`.`items_desc_ar` AS `items_desc_ar`, `items`.`items_image` AS `items_image`, `items`.`items_count` AS `items_count`, `items`.`items_active` AS `items_active`, `items`.`items_price` AS `items_price`, `items`.`items_discount` AS `items_discount`, `items`.`items_time` AS `items_time`, `items`.`items_cat` AS `items_cat`, `categories`.`categories_id` AS `categories_id`, `categories`.`categories_name` AS `categories_name`, `categories`.`categories_name_ar` AS `categories_name_ar`, `categories`.`categories_image` AS `categories_image`, `categories`.`categories_datetime` AS `categories_datetime` FROM (`items` join `categories` on(`categories`.`categories_id` = `items`.`items_cat`)) ;

-- --------------------------------------------------------

--
-- Structure for view `myfavourite`
--
DROP TABLE IF EXISTS `myfavourite`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `myfavourite`  AS SELECT `favourite`.`favourite_id` AS `favourite_id`, `favourite`.`favourite_usersid` AS `favourite_usersid`, `favourite`.`favourite_itemsid` AS `favourite_itemsid`, `items`.`items_id` AS `items_id`, `items`.`items_name` AS `items_name`, `items`.`items_name_ar` AS `items_name_ar`, `items`.`items_desc` AS `items_desc`, `items`.`items_desc_ar` AS `items_desc_ar`, `items`.`items_image` AS `items_image`, `items`.`items_count` AS `items_count`, `items`.`items_active` AS `items_active`, `items`.`items_price` AS `items_price`, `items`.`items_discount` AS `items_discount`, `items`.`items_time` AS `items_time`, `items`.`items_cat` AS `items_cat`, `users`.`users_id` AS `users_id` FROM ((`favourite` join `users` on(`users`.`users_id` = `favourite`.`favourite_usersid`)) join `items` on(`items`.`items_id` = `favourite`.`favourite_itemsid`)) ;

-- --------------------------------------------------------

--
-- Structure for view `ordersdetailsview`
--
DROP TABLE IF EXISTS `ordersdetailsview`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `ordersdetailsview`  AS SELECT sum(`items`.`items_price` - `items`.`items_price` * `items`.`items_discount` / 100) AS `itemsprice`, count(`cart`.`cart_itemsid`) AS `countitems`, `cart`.`cart_id` AS `cart_id`, `cart`.`cart_usersid` AS `cart_usersid`, `cart`.`cart_itemsid` AS `cart_itemsid`, `cart`.`cart_order` AS `cart_order`, `items`.`items_id` AS `items_id`, `items`.`items_name` AS `items_name`, `items`.`items_name_ar` AS `items_name_ar`, `items`.`items_desc` AS `items_desc`, `items`.`items_desc_ar` AS `items_desc_ar`, `items`.`items_image` AS `items_image`, `items`.`items_count` AS `items_count`, `items`.`items_active` AS `items_active`, `items`.`items_price` AS `items_price`, `items`.`items_discount` AS `items_discount`, `items`.`items_time` AS `items_time`, `items`.`items_cat` AS `items_cat`, `ordersview`.`orders_id` AS `orders_id`, `ordersview`.`orders_userid` AS `orders_userid`, `ordersview`.`orders_addressid` AS `orders_addressid`, `ordersview`.`orders_type` AS `orders_type`, `ordersview`.`orders_paymentmethod` AS `orders_paymentmethod`, `ordersview`.`orders_price` AS `orders_price`, `ordersview`.`orders_deliveryprice` AS `orders_deliveryprice`, `ordersview`.`orders_totalprice` AS `orders_totalprice`, `ordersview`.`orders_status` AS `orders_status`, `ordersview`.`orders_delivery` AS `orders_delivery`, `ordersview`.`orders_couponid` AS `orders_couponid`, `ordersview`.`orders_rating` AS `orders_rating`, `ordersview`.`orders_ratingnote` AS `orders_ratingnote`, `ordersview`.`orders_date` AS `orders_date`, `ordersview`.`address_id` AS `address_id`, `ordersview`.`address_userid` AS `address_userid`, `ordersview`.`address_lat` AS `address_lat`, `ordersview`.`address_long` AS `address_long`, `ordersview`.`address_name` AS `address_name`, `ordersview`.`address_city` AS `address_city`, `ordersview`.`address_street` AS `address_street` FROM ((`cart` join `items` on(`items`.`items_id` = `cart`.`cart_itemsid`)) join `ordersview` on(`ordersview`.`orders_id` = `cart`.`cart_order`)) WHERE `cart`.`cart_order` <> 0 GROUP BY `cart`.`cart_itemsid`, `cart`.`cart_usersid`, `cart`.`cart_order` ;

-- --------------------------------------------------------

--
-- Structure for view `ordersview`
--
DROP TABLE IF EXISTS `ordersview`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `ordersview`  AS SELECT `orders`.`orders_id` AS `orders_id`, `orders`.`orders_userid` AS `orders_userid`, `orders`.`orders_addressid` AS `orders_addressid`, `orders`.`orders_type` AS `orders_type`, `orders`.`orders_paymentmethod` AS `orders_paymentmethod`, `orders`.`orders_price` AS `orders_price`, `orders`.`orders_deliveryprice` AS `orders_deliveryprice`, `orders`.`orders_totalprice` AS `orders_totalprice`, `orders`.`orders_status` AS `orders_status`, `orders`.`orders_delivery` AS `orders_delivery`, `orders`.`orders_couponid` AS `orders_couponid`, `orders`.`orders_rating` AS `orders_rating`, `orders`.`orders_ratingnote` AS `orders_ratingnote`, `orders`.`orders_date` AS `orders_date`, `address`.`address_id` AS `address_id`, `address`.`address_userid` AS `address_userid`, `address`.`address_lat` AS `address_lat`, `address`.`address_long` AS `address_long`, `address`.`address_name` AS `address_name`, `address`.`address_city` AS `address_city`, `address`.`address_street` AS `address_street` FROM (`orders` left join `address` on(`orders`.`orders_addressid` = `address`.`address_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `topsellingview`
--
DROP TABLE IF EXISTS `topsellingview`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `topsellingview`  AS SELECT count(`cart`.`cart_id`) AS `countitems`, `cart`.`cart_id` AS `cart_id`, `cart`.`cart_usersid` AS `cart_usersid`, `cart`.`cart_itemsid` AS `cart_itemsid`, `cart`.`cart_order` AS `cart_order`, `items`.`items_id` AS `items_id`, `items`.`items_name` AS `items_name`, `items`.`items_name_ar` AS `items_name_ar`, `items`.`items_desc` AS `items_desc`, `items`.`items_desc_ar` AS `items_desc_ar`, `items`.`items_image` AS `items_image`, `items`.`items_count` AS `items_count`, `items`.`items_active` AS `items_active`, `items`.`items_price` AS `items_price`, `items`.`items_discount` AS `items_discount`, `items`.`items_time` AS `items_time`, `items`.`items_cat` AS `items_cat`, `items`.`items_price`- `items`.`items_price` * `items`.`items_discount` / 100 AS `itemsdiscountprice` FROM (`cart` join `items` on(`items`.`items_id` = `cart`.`cart_itemsid`)) WHERE `cart`.`cart_order` <> 0 GROUP BY `cart`.`cart_itemsid` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `address`
--
ALTER TABLE `address`
  ADD PRIMARY KEY (`address_id`),
  ADD KEY `address_userid` (`address_userid`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `cart_itemsid` (`cart_itemsid`),
  ADD KEY `cart_usersid` (`cart_usersid`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`categories_id`);

--
-- Indexes for table `coupon`
--
ALTER TABLE `coupon`
  ADD PRIMARY KEY (`coupon_id`);

--
-- Indexes for table `delivery`
--
ALTER TABLE `delivery`
  ADD PRIMARY KEY (`delivery_id`);

--
-- Indexes for table `favourite`
--
ALTER TABLE `favourite`
  ADD PRIMARY KEY (`favourite_id`),
  ADD KEY `favourite_itemsid` (`favourite_itemsid`),
  ADD KEY `favourite_usersid` (`favourite_usersid`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`items_id`),
  ADD KEY `items_cat` (`items_cat`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`offers_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orders_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`users_id`),
  ADD UNIQUE KEY `users_email` (`users_email`),
  ADD UNIQUE KEY `users_phone` (`users_phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `address`
--
ALTER TABLE `address`
  MODIFY `address_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `categories_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `coupon`
--
ALTER TABLE `coupon`
  MODIFY `coupon_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `delivery`
--
ALTER TABLE `delivery`
  MODIFY `delivery_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `favourite`
--
ALTER TABLE `favourite`
  MODIFY `favourite_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `items_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `offers_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `orders_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `users_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `address`
--
ALTER TABLE `address`
  ADD CONSTRAINT `address_ibfk_1` FOREIGN KEY (`address_userid`) REFERENCES `users` (`users_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`cart_itemsid`) REFERENCES `items` (`items_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`cart_usersid`) REFERENCES `users` (`users_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `favourite`
--
ALTER TABLE `favourite`
  ADD CONSTRAINT `favourite_ibfk_1` FOREIGN KEY (`favourite_itemsid`) REFERENCES `items` (`items_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `favourite_ibfk_2` FOREIGN KEY (`favourite_usersid`) REFERENCES `users` (`users_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_ibfk_1` FOREIGN KEY (`items_cat`) REFERENCES `categories` (`categories_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
