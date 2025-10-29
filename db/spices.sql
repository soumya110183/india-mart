-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 29, 2025 at 05:32 PM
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
-- Database: `spices`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `product_id`, `quantity`, `created_at`) VALUES
(7, 1, 1, 5, '2025-10-16 06:22:31'),
(8, 1, 2, 5, '2025-10-16 06:22:31');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `img` varchar(500) NOT NULL,
  `date` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `img`, `date`) VALUES
(1, 'vegitables', 'f90a217ceed33bde176abb4df9b73f19.png', '2025-09-01'),
(2, 'fruits', 'f8a94fbfc52cb18d681aa5c242c03feb.jpg', '2025-09-10'),
(3, 'Beverage', 'ede9ec5fd458ce78b1f3aa17c7540cda.webp', '2025-09-16');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `discount_type` enum('fixed','percent') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `usage_limit` int(11) DEFAULT 0,
  `per_user_limit` int(11) DEFAULT 1,
  `used_count` int(11) DEFAULT 0,
  `expiry_date` date DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `restricted_to_user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `discount_type`, `discount_value`, `usage_limit`, `per_user_limit`, `used_count`, `expiry_date`, `status`, `created_at`, `restricted_to_user_id`) VALUES
(1, 'new10', 'percent', 10.00, 50, 1, 2, '2025-09-30', 'active', '2025-09-17 08:46:22', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `coupon_usage`
--

CREATE TABLE `coupon_usage` (
  `id` int(11) NOT NULL,
  `coupon_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `used_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_user_usage`
--

CREATE TABLE `coupon_user_usage` (
  `id` int(11) NOT NULL,
  `coupon_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `used_count` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coupon_user_usage`
--

INSERT INTO `coupon_user_usage` (`id`, `coupon_id`, `user_id`, `used_count`) VALUES
(1, 1, 3, 1),
(2, 1, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `expense`
--

CREATE TABLE `expense` (
  `id` int(11) NOT NULL,
  `category` varchar(500) NOT NULL,
  `amount` varchar(5000) NOT NULL,
  `created_at` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expense`
--

INSERT INTO `expense` (`id`, `category`, `amount`, `created_at`) VALUES
(2, 'transport', '1500', '2025-09-13');

-- --------------------------------------------------------

--
-- Table structure for table `favourites`
--

CREATE TABLE `favourites` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `favourites`
--

INSERT INTO `favourites` (`id`, `user_id`, `product_id`, `created_at`) VALUES
(1, 1, 1, '2025-10-06 05:35:46'),
(3, 1, 2, '2025-10-16 06:22:56');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `address` varchar(500) NOT NULL,
  `payment_method` varchar(200) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','received','confirmed','out for delivery','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `discount` decimal(10,2) DEFAULT 0.00,
  `final_amount` decimal(10,2) DEFAULT 0.00,
  `coupon_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `address`, `payment_method`, `total_amount`, `status`, `created_at`, `discount`, `final_amount`, `coupon_id`) VALUES
(1, 1, '', '', 3030.00, 'confirmed', '2025-10-03 10:05:45', 0.00, 3030.00, NULL),
(2, 1, 'Addresss', '', 3030.00, 'pending', '2025-10-13 06:45:58', 0.00, 3030.00, NULL),
(3, 1, 'address', '0', 3030.00, 'pending', '2025-10-13 08:41:44', NULL, 123.00, 0);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 10, 153.00),
(2, 1, 2, 5, 300.00),
(3, 2, 1, 10, 153.00),
(4, 2, 2, 5, 300.00),
(5, 3, 1, 10, 153.00),
(6, 3, 2, 5, 300.00);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `otp` varchar(10) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `user_id`, `otp`, `expires_at`, `used`, `created_at`) VALUES
(1, 1, '850874', '2025-10-24 13:54:38', 1, '2025-10-24 11:44:38'),
(2, 1, '604041', '2025-10-24 13:55:34', 0, '2025-10-24 11:45:34');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `img` varchar(100) NOT NULL,
  `cid` varchar(11) NOT NULL,
  `wid` varchar(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `old_price` varchar(100) NOT NULL,
  `new_price` varchar(100) NOT NULL,
  `stock` varchar(100) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `care_instruction` varchar(1000) NOT NULL,
  `return_policy` varchar(1000) NOT NULL,
  `Package_info` varchar(500) NOT NULL,
  `manufacture` varchar(500) NOT NULL,
  `item_partnumber` varchar(100) NOT NULL,
  `showin` varchar(500) NOT NULL,
  `pdate` date NOT NULL,
  `udate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `img`, `cid`, `wid`, `name`, `old_price`, `new_price`, `stock`, `description`, `care_instruction`, `return_policy`, `Package_info`, `manufacture`, `item_partnumber`, `showin`, `pdate`, `udate`) VALUES
(1, '686e77a6ecbe6061fd5d82467aa79899.jpg', '1', '2', 'potato', '202', '153', '10', 'Potato is a starchy vegetable that is widely used in many recipes. Due to its bland taste, peeled potatoes can be mixed with a number of vegetables. Potatoes are also used in making chips and snacks.', 'Every effort is made to maintain accuracy of all information. However, actual product packaging and materials may contain more and/or different information. It is recommended not to solely rely on the information presented.', '7 days', 'Packed', ' ', ' ', 'Best Seller,Trending', '2025-10-15', '2025-10-15'),
(2, '6adbbc3e7f2905d621fe0014f6b8f2ec.jpg', '2', '2', 'Mango', '350', '300', '85', 'Description', 'Instructions ', 'Policy', 'Infom', '25-01-2025', 'Item Partno:3010', 'Offers', '2025-10-15', '2025-10-15'),
(3, '867d9a13e1e6f957fb454f60075ee2bd.jpg', '3', '5', '7 up', ' ', '40', '10', '7Up sparkling and crisp lemon and lime flavour keeps you positive and confident against all odds\r\n7Up celebrates the â€œhum to hain like this.â€ attitude of consumers\r\nNo added colour. No artificial flavouring. Contains no fruit\r\nmaterial_features:vegetarian', 'Every effort is made to maintain accuracy of all information. However, actual product packaging and materials may contain more and/or different information. It is recommended not to solely rely on the information presented.', 'This Item is non-returnable. For a damaged, defective, incorrect or expired item, you can request a replacement within 72 hours of delivery. In case of an incorrect item, you may raise a replacement or return request only if the item is sealed/ unopened/ unused and in original condition.', 'Bottle', '	7UP', ' ', 'Best Seller', '2025-10-16', '2025-10-16'),
(4, 'b21b615197666db08c66b980935e7d6f.jpg', '3', '6', 'Sprite Lime Flavoured Soft Drink (2 l)', '99', '94', '10', 'We didn’t expect you to read this because by now you could have been on the checkout page with the REFRESHING SPRITE in your cart. Seems like you need more convincing so here you go: Sprite is a clear lime drink truly meant to quench your thirst & refresh you since 1999. Now, don’t confuse ‘thirst’ with anything else under the sky! It’s not your agony aunt but just a drink that refreshes you. Its crisp lemon-lime taste makes you feel like you’ve just stepped out of a cold shower. Clear Hai?', 'Every effort is made to maintain the accuracy of all information. However, actual product packaging and materials may contain more and/or different information. It is recommended not to solely rely on the information presented.', 'This Item is non-returnable. For a damaged, defective, incorrect or expired item, you can request a replacement within 72 hours of delivery.\r\n In case of an incorrect item, you may raise a replacement or return request only if the item is sealed/ unopened/ unused and in original condition.\r\n', 'Bottle', 'Sprite ', '10012064000080', 'Best Seller', '2025-10-16', '2025-10-16');

-- --------------------------------------------------------

--
-- Table structure for table `pro_subimg`
--

CREATE TABLE `pro_subimg` (
  `id` int(11) NOT NULL,
  `pid` varchar(11) NOT NULL,
  `img` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pro_subimg`
--

INSERT INTO `pro_subimg` (`id`, `pid`, `img`) VALUES
(6, '2', '1757475784_68c0f3c839550_30000974_15-fresho-kesar-mango.webp'),
(7, '2', '1757475784_68c0f3c83abeb_download1 (6).jpg'),
(8, '2', '1757475784_68c0f3c83b7ac_d7d65520-c33b-4cd9-aefe-9acfa0ab3de9.avif'),
(9, '3', '1758013650_68c928d2ee920_81bT84nI2DL._SL1500_.jpg'),
(10, '3', '1758013650_68c928d2f12d2_713RtfVv2HL._SL1500_.jpg'),
(11, '3', '1758013650_68c928d2f2285_download.jpg'),
(12, '4', '1758014430_68c92bde3f4d7_download.jpg'),
(13, '4', '1758014430_68c92bde4077c_download1 (9).jpg'),
(15, '4', '1758015852_68c9316c954a7_713RtfVv2HL._SL1500_.jpg'),
(16, '1', '1758016274_68c93312ec904_download.jpg'),
(17, '1', '1758016274_68c93312edab2_download2 (2).jpg'),
(18, '1', '1758016274_68c93312ef56c_download1 (10).jpg');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `img1` varchar(500) NOT NULL,
  `name` varchar(500) NOT NULL,
  `username` varchar(500) NOT NULL,
  `password` varchar(500) NOT NULL,
  `email` varchar(500) NOT NULL,
  `ph` varchar(15) NOT NULL,
  `destination` varchar(500) NOT NULL,
  `role` varchar(500) NOT NULL,
  `address` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `img1`, `name`, `username`, `password`, `email`, `ph`, `destination`, `role`, `address`) VALUES
(1, '3e0bfac3985e29ef4a405b820a85491a.jpg', 'admin ', 'admin', 'admin', 'admin@gmail.com', '012345678902', 'admin', '1', 'admin\r\ntest4');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_login`
--

CREATE TABLE `tbl_login` (
  `ID` int(11) NOT NULL,
  `username` varchar(150) NOT NULL,
  `password` varchar(150) NOT NULL,
  `role` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_login`
--

INSERT INTO `tbl_login` (`ID`, `username`, `password`, `role`) VALUES
(1, 'uQt9IZ1keZAzv6ahFrQ=', 'uQt9IZ1keZAzv6ahFrRVTg==', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(500) NOT NULL,
  `address` varchar(500) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `address2` varchar(1000) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `address`, `token`, `address2`, `created_at`) VALUES
(1, 'jishnu123', 'jishnumnair25@gmail.com', '$2y$10$ypXuqsgdalAuNpv.RnQAS.34JnlinDD3HGsteTh8XLWOuRaOSSqfy', '9876543210', '123 MG Road, Kochi, Kerala11111', '63a5e2e706b1384dcf0bd8449f4e9162d784662e71d534d21ae53f3becf0ca73', 'Office - Infopark', '2025-09-16 06:18:18'),
(2, 'John Doe', 'JohnDoe@gmail.com', '$2y$10$gLejwOKkasdf1LJ.kJdJYu.Sp0ibnVHuI4yZpB3N.a6Vl2d2KsFQW', '9874563210', '123 Main Street us', '393c32910d8d9cb74e750ff7046a9a4d710ed77b04b3a61941284ea613950d24', '', '2025-09-16 06:39:50'),
(3, 'manu', 'manu@gmail.com', '$2y$10$NfS/tEMB0mdtJSv/2ti60es/eF9fQi2YB/YJREYhbuwsJsBuNb8Re', '9874563210', '123 Main Street us', '46e209aa2e12753ed40fcb88557642b5af06143f6771d3772d235af5da1b7eaf', '', '2025-09-17 07:04:58'),
(4, 'joyel', 'joyel@gmail.com', '$2y$10$RYacbyTfZt8/5ygAAnDBrOghFI6SF.46PQoQCSVYc2MIKwjG4CIYm', '9874563210', '123 Main Street us', '59833242765ef91e0f41b1f87e70cecf3aed42560a67373cafc4eace45e08317', '', '2025-10-06 03:53:02'),
(5, 'manu', 'manu1234@gmail.com', '$2y$10$Fi5rG0izYLgMrAEHD/vp7OHKZp/pmQxGEh0id5UGoVBb14Pbaxp6G', '9874563210', '', NULL, '', '2025-10-09 20:54:54'),
(6, 'manu', 'manu1234555@gmail.com', '$2y$10$jNDbi/KmrBTj/L5bP6V2MuBEUeM4oahXoo5/W/rEk/KqfwVqxpyYy', '9874563210', '', NULL, '', '2025-10-13 04:06:04');

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `address` varchar(800) NOT NULL,
  `pincode` varchar(600) NOT NULL,
  `address_type` varchar(600) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_addresses`
--

INSERT INTO `user_addresses` (`id`, `user_id`, `address`, `pincode`, `address_type`, `created_at`) VALUES
(1, 1, '123, MG Road, Kochi', '682001', 'Home', '2025-10-29 07:35:05');

-- --------------------------------------------------------

--
-- Table structure for table `weight`
--

CREATE TABLE `weight` (
  `id` int(11) NOT NULL,
  `t1` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `weight`
--

INSERT INTO `weight` (`id`, `t1`, `date`) VALUES
(2, '250gm', '2025-09-01'),
(3, '1kg', '2025-09-01'),
(4, '500gm', '2025-09-16'),
(5, '750ml', '2025-09-16'),
(6, '2L', '2025-09-16');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `fk_coupon_user` (`restricted_to_user_id`);

--
-- Indexes for table `coupon_usage`
--
ALTER TABLE `coupon_usage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coupon_id` (`coupon_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `coupon_user_usage`
--
ALTER TABLE `coupon_user_usage`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupon_id` (`coupon_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `expense`
--
ALTER TABLE `expense`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `favourites`
--
ALTER TABLE `favourites`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pro_subimg`
--
ALTER TABLE `pro_subimg`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_login`
--
ALTER TABLE `tbl_login`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `weight`
--
ALTER TABLE `weight`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `coupon_usage`
--
ALTER TABLE `coupon_usage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupon_user_usage`
--
ALTER TABLE `coupon_user_usage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `expense`
--
ALTER TABLE `expense`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `favourites`
--
ALTER TABLE `favourites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pro_subimg`
--
ALTER TABLE `pro_subimg`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_login`
--
ALTER TABLE `tbl_login`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `weight`
--
ALTER TABLE `weight`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `coupons`
--
ALTER TABLE `coupons`
  ADD CONSTRAINT `fk_coupon_user` FOREIGN KEY (`restricted_to_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupon_usage`
--
ALTER TABLE `coupon_usage`
  ADD CONSTRAINT `coupon_usage_ibfk_1` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`),
  ADD CONSTRAINT `coupon_usage_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `coupon_user_usage`
--
ALTER TABLE `coupon_user_usage`
  ADD CONSTRAINT `coupon_user_usage_ibfk_1` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `coupon_user_usage_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `user_addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
