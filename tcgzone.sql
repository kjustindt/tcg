-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jul 18, 2026 at 01:00 PM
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
-- Database: `tcgzone`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`cart_id`, `user_id`, `created_at`, `updated_at`) VALUES
(5000, 4, '2026-07-18 09:26:42', '2026-07-18 10:58:24');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `cart_item_id` int(11) NOT NULL,
  `cart_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_method` varchar(50) DEFAULT NULL,
  `order_status` enum('Pending','Processing','In Transit','Delivered','Cancelled') DEFAULT NULL,
  `total_amount` decimal(15,2) DEFAULT NULL,
  `house_no_street` varchar(255) NOT NULL,
  `city` varchar(100) NOT NULL,
  `province` varchar(100) NOT NULL,
  `zip_code` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `order_date`, `payment_method`, `order_status`, `total_amount`, `house_no_street`, `city`, `province`, `zip_code`) VALUES
(1000, 4, '2026-07-18 09:49:45', 'cod', 'Pending', 490.00, '123 Pick Street', 'Denver', 'Colorado', '80216'),
(1001, 4, '2026-07-18 10:58:34', 'cod', 'Pending', 40653.58, '123 Pick Street', 'Denver', 'Colorado', '80216');

-- --------------------------------------------------------

--
-- Table structure for table `orders_admin`
--

CREATE TABLE `orders_admin` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `status` enum('Pending','Processing','In Transit','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders_admin`
--

INSERT INTO `orders_admin` (`id`, `customer_name`, `product_id`, `quantity`, `total`, `order_date`, `status`, `user_id`) VALUES
(68, 'Online Customer', 1, 2, 330.00, '2026-07-01', 'Delivered', 1),
(69, 'Online Customer', 3, 1, 155.00, '2026-07-02', 'Delivered', 1),
(70, 'Online Customer', 6, 2, 380.00, '2026-07-03', 'Delivered', 1),
(71, 'Online Customer', 5, 1, 180.00, '2026-07-04', 'Delivered', 1),
(72, 'Online Customer', 8, 2, 170.00, '2026-07-05', 'Delivered', 1);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(20) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `unit_price` decimal(15,2) DEFAULT NULL,
  `subtotal` decimal(15,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `unit_price`, `subtotal`) VALUES
(1400, 1000, 1, 10, 49.00, 490.00),
(1401, 1001, 1, 1, 49.00, 49.00),
(1402, 1001, 2, 6, 6767.43, 40604.58);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category` enum('Pokémon','Magic','One Piece') NOT NULL,
  `card_name` varchar(255) NOT NULL,
  `product_type` enum('Cards','Collection') NOT NULL,
  `set_name` varchar(255) NOT NULL,
  `rarity` enum('Common','Uncommon','Rare','Ultra Rare','Secret Rare') NOT NULL,
  `condition` enum('Mint','Near Mint','Lightly Played','Moderately Played','Heavily Played') NOT NULL,
  `selling_price` decimal(10,2) NOT NULL,
  `market_price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `category`, `card_name`, `product_type`, `set_name`, `rarity`, `condition`, `selling_price`, `market_price`, `stock_quantity`, `image`, `created_at`) VALUES
(1, 'Pokémon', 'Clefairy — 094/088', 'Cards', 'ME03: Perfect Order\r\n', 'Rare', 'Near Mint', 49.00, 57.00, 988, '../../assets/images/landing page/image 3.png', '2026-07-17 09:00:52'),
(2, 'Pokémon', 'Rayquaza VMAX (Alternate Art Secret)', 'Cards', 'SWSH07: Evolving Skies', 'Secret Rare', 'Mint', 6767.43, 1224.43, 993, '../../assets/images/landing page/image 4.png', '2026-07-17 09:48:15');

-- --------------------------------------------------------

--
-- Table structure for table `products_admin`
--

CREATE TABLE `products_admin` (
  `id` int(11) NOT NULL,
  `product_name` varchar(150) DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products_admin`
--

INSERT INTO `products_admin` (`id`, `product_name`, `category`, `price`, `stock`) VALUES
(1, 'Pokemon Booster Box', 'Pokemon', 6500.00, 25),
(2, 'One Piece OP-05', 'One Piece', 5500.00, 10),
(3, 'YuGiOh Tin', 'YuGiOh', 2200.00, 0),
(4, 'MTG Commander Deck', 'Magic', 2800.00, 4),
(5, 'Pokemon ETB', 'Pokemon', 3200.00, 0),
(6, 'OP-06 Booster Box', 'One Piece', 6200.00, 20),
(7, 'MTG Booster Pack', 'Magic', 450.00, 100),
(8, 'YuGiOh Structure Deck', 'YuGiOh', 700.00, 35),
(9, 'Scarlet & Violet Booster Box', 'Pokemon', 165.00, 20),
(10, 'Paldea Evolved Booster Box', 'Pokemon', 170.00, 18),
(11, 'Obsidian Flames Booster Box', 'Pokemon', 155.00, 25),
(12, 'Paradox Rift Booster Box', 'Pokemon', 175.00, 20),
(13, 'Temporal Forces Booster Box', 'Pokemon', 180.00, 22),
(14, 'Twilight Masquerade Booster Box', 'Pokemon', 190.00, 18),
(15, 'Surging Sparks Booster Box', 'Pokemon', 200.00, 15),
(16, 'Pokemon 151 Elite Trainer Box', 'Pokemon', 85.00, 40),
(17, 'Crown Zenith Elite Trainer Box', 'Pokemon', 70.00, 35),
(18, 'Shining Fates Elite Trainer Box', 'Pokemon', 65.00, 30),
(19, 'Charizard ex Premium Collection', 'Pokemon', 120.00, 25),
(20, 'Arceus VSTAR Ultra Premium Collection', 'Pokemon', 130.00, 18),
(21, 'Celebrations Ultra Premium Collection', 'Pokemon', 400.00, 12),
(22, 'Pokemon GO Elite Trainer Box', 'Pokemon', 55.00, 25),
(23, 'Brilliant Stars Booster Box', 'Pokemon', 185.00, 20),
(24, 'Fusion Strike Booster Box', 'Pokemon', 220.00, 16),
(25, 'Lost Origin Booster Box', 'Pokemon', 210.00, 15),
(26, 'Silver Tempest Booster Box', 'Pokemon', 175.00, 18),
(27, 'Astral Radiance Booster Box', 'Pokemon', 185.00, 16),
(28, 'Evolving Skies Booster Box', 'Pokemon', 900.00, 10),
(29, 'Hidden Fates Elite Trainer Box', 'Pokemon', 180.00, 15),
(30, 'Champion\'s Path Elite Trainer Box', 'Pokemon', 140.00, 18),
(31, 'Charizard UPC', 'Pokemon', 150.00, 20),
(32, 'Pokemon TCG Classic', 'Pokemon', 400.00, 8),
(33, 'Trainer\'s Toolkit 2024', 'Pokemon', 45.00, 30);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT 'Anonymous',
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `review_text` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `name`, `rating`, `review_text`, `created_at`) VALUES
(1, 1, 'Zackori', 4, 'test test', '2026-07-12 13:13:58'),
(2, 1, 'Anonymous', 2, 'test test test', '2026-07-12 13:14:38');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `first_name` varchar(50) DEFAULT '',
  `last_name` varchar(50) DEFAULT '',
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT '',
  `dob` date DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT 'Male',
  `address_details` varchar(255) DEFAULT '',
  `address_city` varchar(100) DEFAULT '',
  `address_province` varchar(100) DEFAULT '',
  `address_zip` varchar(10) DEFAULT '',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `first_name`, `last_name`, `email`, `password_hash`, `phone`, `dob`, `gender`, `address_details`, `address_city`, `address_province`, `address_zip`, `created_at`) VALUES
(1, 'minnnjuuu', 'Zack Gregori', 'Ogena', 'mizu11th@gmail.com', '$2y$10$LKeOedvMinjEfBisqIoUGeUGCB/8j5cKNS7XimdzS5yVquyeTB3Ee', '09914846214', '2004-12-23', 'Male', '', 'Trece Martires City', 'Cavite', '4109', '2026-07-10 10:29:14'),
(2, 'lleve', '', '', 'zack3.ogena@gmail.com', '$2y$10$0c0jVFtRZAfbaxtZcCGVq.D/nkKNnFlW91T5HIgcewrjlEZxKxc96', '09914846214', NULL, 'Male', '', '', '', '', '2026-07-11 09:48:00'),
(3, 'clark', 'Clark Christopher', 'Rustique', 'clark@gmail.com', '$2y$10$MnHYcMlwEA0HOuADpHF9RuLmi2SsfH9aoEpsnqaWiwvsS77gxk9De', '09111111111', NULL, 'Male', '', '', '', '', '2026-07-11 10:17:54'),
(4, 'kjustindt', 'Kurt Justin', 'Dela Torre', 'kurt@gmail.com', '$2y$10$p/URpe7xDXMYcvFrmMB4ienHdzyK/VVltHKA8bt.RS3sM1YaStZDq', '09123456789', '2005-09-17', 'Male', '123 Pick Street', 'Denver', 'Colorado', '80216', '2026-07-17 22:01:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `fk_cart_users` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`cart_item_id`),
  ADD UNIQUE KEY `unique_cart_product` (`cart_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_ibfk_1` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5001;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `cart_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=507;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1002;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1403;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `fk_cart_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`cart_id`),
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
