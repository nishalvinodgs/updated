-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 29, 2025 at 05:28 AM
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
-- Database: `thriftin`
--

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
(1, 'ajo12@gmail.com', '1234567899');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `newsletter_opt_in` tinyint(1) DEFAULT 0,
  `terms_accepted` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `first_name`, `last_name`, `email`, `phone`, `state`, `city`, `password_hash`, `newsletter_opt_in`, `terms_accepted`, `created_at`) VALUES
(1, 'sara', 'jhon', 'sara123@gmail.com', '949631909', 'KL', 'kottayam', '$2y$10$JLNfa3dDS1Bsq/c0jk.VR.PYaLV/2l/epdwYkNh5P8Q3vls64waDm', 1, 1, '2025-08-05 15:09:28'),
(2, 'Alan', 'Joseph', 'ajokjoseph@gmail.com', '949631949', 'TN', 'New York', '$2y$10$83K7RiFysootgVJX1Abd4OaZEs856C2tMbNdT.FQgO8DMH0bHL5MO', 1, 1, '2025-08-06 04:36:35'),
(3, 'bristo', 'scaria', 'bristo@gmail.com', '949631909', 'KL', 'pala', '$2y$10$gjl5uForHdvhvHOc0tYYnuzrAhd/ZxXIvZnMhAXDwDYXnFXsPfhHK', 1, 1, '2025-08-31 07:36:13'),
(4, NULL, NULL, 'mathews@gmail.com', '9876543211', NULL, NULL, NULL, 0, 1, '2025-09-17 15:47:54'),
(5, 'ousepachan', 'jojo', 'ousep123@gmail.com', '9876543211', 'KL', 'Kottayam', '$2y$10$5QCt.LK1E4u4ejEhyfxRwO1F8T7O3Uo7a.Dvw.6yI9yZKUyKe2ID2', 1, 1, '2025-09-18 03:25:04'),
(8, 'Nishal Vinod', NULL, 'nishal@gmail.com', '7306090241', NULL, NULL, NULL, 0, 0, '2025-09-20 13:58:40'),
(9, 'Jacob', 'Swarup', 'jacob123@gmail.com', '9876969696', 'KL', 'Pathanamthitta', '$2y$10$utfoI6Vsg24jEaDydxlGRuBiWIoTf3rdb1TXqqeqDzxvRehLpPqZC', 1, 1, '2025-09-23 07:22:44'),
(10, 'John', 'Doe', 'john.doe@example.com', '9876543210', 'KL', 'Kochi', '$2y$10$DDId/mTXlfy9yPMyD.7Hue8EhdwvvgX8RFc9bNf4rM.4yymYJj54a', 0, 1, '2025-09-25 13:13:19'),
(11, 'John', 'Doe', 'johnn.doe@example.com', '9876543210', 'KL', 'Kochi', '$2y$10$zYI0e/Fnu3zBAl39B6ojAOYQ0n.ixolaePRNRp2uRPyzo82bgZF3.', 0, 1, '2025-09-25 13:45:02'),
(12, 'John Doe', NULL, 'johndoe@example.com', '9876543210', NULL, NULL, NULL, 0, 0, '2025-09-25 13:45:14');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `order_status` enum('created','pending','paid','processing','shipped','delivered','cancelled','refunded') NOT NULL DEFAULT 'created',
  `payment_provider` varchar(32) DEFAULT 'razorpay',
  `payment_id` varchar(128) DEFAULT NULL,
  `razorpay_order_id` varchar(128) DEFAULT NULL,
  `razorpay_signature` varchar(255) DEFAULT NULL,
  `payment_status` varchar(32) DEFAULT 'pending',
  `address_full_name` varchar(100) DEFAULT NULL,
  `address_phone` varchar(20) DEFAULT NULL,
  `address_line1` varchar(255) DEFAULT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `address_city` varchar(100) DEFAULT NULL,
  `address_state` varchar(100) DEFAULT NULL,
  `address_pincode` varchar(15) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `total_amount`, `order_status`, `payment_provider`, `payment_id`, `razorpay_order_id`, `razorpay_signature`, `payment_status`, `address_full_name`, `address_phone`, `address_line1`, `address_line2`, `address_city`, `address_state`, `address_pincode`, `created_at`, `updated_at`) VALUES
(1, 4, 2459.00, 'paid', 'razorpay', 'pay_RIivjxYELXVwD5', 'order_RIivTmaOmR6f8J', 'e920bc5066b963ac37104b35b1de94df61a7858cd8a70f0a4d58731a00ec0434', 'paid', 'mathews', '9876543211', 'paika', 'paika', 'paika', 'kerala', '666666', '2025-09-17 15:47:54', '2025-09-17 15:48:22'),
(2, 4, 2459.00, 'paid', 'razorpay', 'pay_RIj29CqsnszcbW', 'order_RIj20NZHMZWXyT', 'fc4dd99cfffba14ebef0dd4bc171de7c5f37d8caf319edbb0195c5ee16b1062d', 'paid', 'ajo', '9876543211', 'paika', 'paika', 'paika', 'kerala', '666666', '2025-09-17 15:54:05', '2025-09-17 15:54:25'),
(3, 4, 2459.00, 'paid', 'razorpay', 'pay_RIj4C7N2goxZ1q', 'order_RIj3vpfChVbDPx', '5b30ba936d3681a5c85f7f0a83aa7eeb2fc9cea897e8d31ebc81e9e155a4c73e', 'paid', 'ajo', '9876543211', 'paika', 'paika', 'paika', 'kerala', '666666', '2025-09-17 15:55:54', '2025-09-17 15:56:21'),
(4, 4, 2459.00, 'paid', 'razorpay', 'pay_RIuZHlqv2xJidh', 'order_RIuZ0alq7R7ZJC', 'ee8bee04c48f5a4283872532f1062f5066df659c057e288e8bc3d56d0c2f731c', 'paid', 'ajo', '9876543211', 'paika', 'paika', 'paika', 'kerala', '666666', '2025-09-18 03:10:57', '2025-09-18 03:11:25'),
(5, 1, 2459.00, 'paid', 'razorpay', 'pay_RIwfimRwyWcqHj', 'order_RIwfHBphpyrQ3e', '225e9383b9816df8da565cd0170908334a7ca5cd62755015bfab6eac14a4d664', 'paid', 'Nishal Vinod', '7687988534', 'Kattappana', 'asdfghykhjmbn', 'Kattappana', 'Kerala', '685508', '2025-09-18 05:14:16', '2025-09-18 05:14:54'),
(6, 1, 2459.00, 'created', 'razorpay', NULL, 'order_RIy5tN8VyHvshW', NULL, 'pending', 'Nishal Vinod', '34354354', 'Kattappana', 'ggrdsgfdgfd', 'Kattappana', 'Kerala', '685508', '2025-09-18 06:38:10', '2025-09-18 06:38:10'),
(7, 1, 2459.00, 'paid', 'razorpay', 'pay_RIygnJB8fCQh0s', 'order_RIyge4CGhYgoWf', '482dda8051373c3ae479635633ad9ab0a1abd18762db87a41647b91c3e87d895', 'paid', 'Nishal Vinod', '7687988534', 'Kattappana', 'asdfghykhjmbn', 'Kattappana', 'Kerala', '685508', '2025-09-18 07:12:57', '2025-09-18 07:13:18'),
(8, 1, 1868.00, 'paid', 'razorpay', 'pay_RJnY6787Z6Z78w', 'order_RJnXjtV3f5rhyC', '04d1d030826a4e032489e3cc539c2d404066a62c0e9487082294d963ccd65b0d', 'paid', 'Nishal Vinod', '987654321', 'Kattappana', 'asdfghykhjmbn', 'Kattappana', 'Kerala', '685508', '2025-09-20 08:57:54', '2025-09-20 08:58:27'),
(9, 1, 2713.00, 'paid', 'razorpay', 'pay_RJoEO3wcxZbFIF', 'order_RJoEBYHf3Wwa33', '4ca8ec0d95737f6627606f3a0341df050d251c85f471d7aa345ced60a6d051bb', 'paid', 'Nishal Vinod', '987654321', 'Kattappana', 'asdfghykhjmbn', 'Kattappana', 'Kerala', '685508', '2025-09-20 09:38:05', '2025-09-20 09:38:28'),
(10, 8, 1868.00, 'paid', 'razorpay', 'pay_RJsg4N3I2SDbIS', 'order_RJsfSeyE88NYv2', '70abd716cac0e1c74d2632e5d715cf1129b02b586ce7dbc8eb65a7cac6a04b46', 'paid', 'Nishal Vinod', '7306090241', 'Kattappana', 'valiyakizhakkathil house kattappana', 'Kattappana', 'Kerala', '685508', '2025-09-20 13:58:41', '2025-09-20 13:59:27'),
(11, 8, 2949.00, 'created', 'razorpay', NULL, 'order_RKxXxYFNL5kRuu', NULL, 'pending', 'jacob swarup', '9876969696', 'Kattappana', 'valiyakizhakkathil house kattappana', 'Kattappana', 'Kerala', '685508', '2025-09-23 07:24:03', '2025-09-23 07:24:03'),
(12, 12, 2458.00, 'created', 'razorpay', NULL, 'order_RLr6tMcMmowHVV', NULL, 'pending', 'John Doe', '9876543210', '123 Main Street', 'Apartment 4B', 'Kochi', 'Kerala', '682001', '2025-09-25 13:45:16', '2025-09-25 13:45:16'),
(13, 12, 2458.00, 'created', 'razorpay', NULL, 'order_RLrDfs0MsKg5UR', NULL, 'pending', 'John Doe', '9876543210', '123 Main Street', 'Apartment 4B', 'Kochi', 'Kerala', '682001', '2025-09-25 13:51:41', '2025-09-25 13:51:41');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `condition_text` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `seller_id`, `product_name`, `image`, `condition_text`, `price`, `quantity`) VALUES
(8, 8, 19, NULL, 'Adidas Yeezy Boost 350 V2 “Zebra”', 'uploads/1758215198_64ce92e68aef.jpg', 'like-new', 1499.00, 1),
(10, 10, 21, NULL, 'Puma RS-X Reinvention', 'uploads/1758215599_311b912a4407.jpg', 'good', 1499.00, 1),
(11, 11, 23, NULL, 'Gucci GG Marmont Matelassé Shoulder Bag', 'uploads/1758217157_1b356af601dd.jpg', 'like-new', 2499.00, 1),
(12, 12, 15, NULL, 'Rolex Submariner Date', 'uploads/1758213747_2bcd7c6ade2e.png', 'good', 1999.00, 1),
(13, 13, 15, NULL, 'Rolex Submariner Date', 'uploads/1758213747_2bcd7c6ade2e.png', 'good', 1999.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `razorpay_payment_id` varchar(128) NOT NULL,
  `razorpay_order_id` varchar(128) NOT NULL,
  `razorpay_signature` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(3) DEFAULT 'INR',
  `status` varchar(32) DEFAULT 'created',
  `method` varchar(32) DEFAULT NULL,
  `payment_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `razorpay_payment_id`, `razorpay_order_id`, `razorpay_signature`, `amount`, `currency`, `status`, `method`, `payment_date`, `created_at`, `updated_at`) VALUES
(1, 1, 'pay_RIivjxYELXVwD5', 'order_RIivTmaOmR6f8J', 'e920bc5066b963ac37104b35b1de94df61a7858cd8a70f0a4d58731a00ec0434', 2459.00, 'INR', 'captured', NULL, '2025-09-17 15:48:22', '2025-09-17 15:48:22', '2025-09-17 15:48:22'),
(2, 2, 'pay_RIj29CqsnszcbW', 'order_RIj20NZHMZWXyT', 'fc4dd99cfffba14ebef0dd4bc171de7c5f37d8caf319edbb0195c5ee16b1062d', 2459.00, 'INR', 'captured', NULL, '2025-09-17 15:54:25', '2025-09-17 15:54:25', '2025-09-17 15:54:25'),
(3, 3, 'pay_RIj4C7N2goxZ1q', 'order_RIj3vpfChVbDPx', '5b30ba936d3681a5c85f7f0a83aa7eeb2fc9cea897e8d31ebc81e9e155a4c73e', 2459.00, 'INR', 'captured', NULL, '2025-09-17 15:56:21', '2025-09-17 15:56:21', '2025-09-17 15:56:21'),
(4, 4, 'pay_RIuZHlqv2xJidh', 'order_RIuZ0alq7R7ZJC', 'ee8bee04c48f5a4283872532f1062f5066df659c057e288e8bc3d56d0c2f731c', 2459.00, 'INR', 'captured', NULL, '2025-09-18 03:11:25', '2025-09-18 03:11:25', '2025-09-18 03:11:25'),
(5, 5, 'pay_RIwfimRwyWcqHj', 'order_RIwfHBphpyrQ3e', '225e9383b9816df8da565cd0170908334a7ca5cd62755015bfab6eac14a4d664', 2459.00, 'INR', 'captured', NULL, '2025-09-18 05:14:54', '2025-09-18 05:14:54', '2025-09-18 05:14:54'),
(6, 7, 'pay_RIygnJB8fCQh0s', 'order_RIyge4CGhYgoWf', '482dda8051373c3ae479635633ad9ab0a1abd18762db87a41647b91c3e87d895', 2459.00, 'INR', 'captured', NULL, '2025-09-18 07:13:18', '2025-09-18 07:13:18', '2025-09-18 07:13:18'),
(7, 8, 'pay_RJnY6787Z6Z78w', 'order_RJnXjtV3f5rhyC', '04d1d030826a4e032489e3cc539c2d404066a62c0e9487082294d963ccd65b0d', 1868.00, 'INR', 'captured', NULL, '2025-09-20 08:58:27', '2025-09-20 08:58:27', '2025-09-20 08:58:27'),
(8, 9, 'pay_RJoEO3wcxZbFIF', 'order_RJoEBYHf3Wwa33', '4ca8ec0d95737f6627606f3a0341df050d251c85f471d7aa345ced60a6d051bb', 2713.00, 'INR', 'captured', NULL, '2025-09-20 09:38:28', '2025-09-20 09:38:28', '2025-09-20 09:38:28'),
(9, 10, 'pay_RJsg4N3I2SDbIS', 'order_RJsfSeyE88NYv2', '70abd716cac0e1c74d2632e5d715cf1129b02b586ce7dbc8eb65a7cac6a04b46', 1868.00, 'INR', 'captured', NULL, '2025-09-20 13:59:27', '2025-09-20 13:59:27', '2025-09-20 13:59:27');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `original_price` decimal(10,2) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `condi` varchar(50) DEFAULT NULL,
  `descript` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `approval_status` enum('pending','approved','rejected') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `seller_id`, `title`, `price`, `original_price`, `category`, `condi`, `descript`, `image`, `status`, `created_at`, `approval_status`) VALUES
(14, 4, 'Audemars Piguet Royal Oak Offshore', 2499.00, 2999.00, 'watches', 'new', 'Stainless steel case, blue dial, iconic octagonal bezel, automatic chronograph. \r\nMinor wear on strap.', 'uploads/1758212515_46aee270d9db.webp', 'approved', '2025-09-18 16:21:55', 'approved'),
(15, 4, 'Rolex Submariner Date', 1999.00, 2499.00, 'watches', 'good', 'Classic Rolex Submariner with black dial and bezel, automatic movement, waterproof up to 300m. Includes original box and papers.', 'uploads/1758213747_2bcd7c6ade2e.png', 'approved', '2025-09-18 16:42:27', 'approved'),
(17, 4, 'Nike Air Jordan 1 Retro High OG “Bred”', 1999.00, 2499.00, 'shoes', 'good', 'Iconic Air Jordan 1 in black and red “Bred” colorway. Unworn, with original box and tags', 'uploads/1758214318_a02a5012500b.jpg', 'approved', '2025-09-18 16:51:58', 'approved'),
(18, 4, 'Nike Air Force 1 ’07 White', 2499.00, 2999.00, 'shoes', 'like-new', 'Classic white Air Force 1 with leather upper and cushioned sole. Worn once, excellent condition.', 'uploads/1758214976_cb9bef454572.png', 'approved', '2025-09-18 17:02:56', 'approved'),
(19, 4, 'Adidas Yeezy Boost 350 V2 “Zebra”', 1499.00, 1999.00, 'shoes', 'like-new', 'Highly sought-after Yeezy 350 V2 in Zebra colorway, with Boost midsole. Worn lightly, comes with original box.', 'uploads/1758215198_64ce92e68aef.jpg', 'approved', '2025-09-18 17:06:38', 'approved'),
(21, 4, 'Puma RS-X Reinvention', 1499.00, 1999.00, 'shoes', 'good', 'Bold chunky sneakers with mesh and leather overlays. Lightly worn, vibrant colors.', 'uploads/1758215599_311b912a4407.jpg', 'approved', '2025-09-18 17:13:19', 'approved'),
(22, 4, 'Puma Clyde Hardwood Basketball Shoes', 2499.00, 2999.00, 'shoes', 'like-new', 'Premium basketball shoes designed for performance and style.', 'uploads/1758216315_7b9a4ad6bc1d.jpg', 'approved', '2025-09-18 17:25:15', 'approved'),
(23, 4, 'Gucci GG Marmont Matelassé Shoulder Bag', 2499.00, 2999.00, 'bags', 'like-new', 'Authentic Gucci GG Marmont Matelassé Shoulder Bag.', 'uploads/1758217157_1b356af601dd.jpg', 'approved', '2025-09-18 17:39:17', 'approved'),
(39, 1, 'Adidas Originals Samba OG - White/Black', 1999.00, 2399.00, 'shoes', 'good', 'Worn only 3-4 times. In near-perfect condition with very little creasing. ', 'uploads/1759038023_8583c539f9b7.png', 'approved', '2025-09-28 05:40:23', 'approved'),
(40, 4, 'Automation Test Product', 1999.00, 2999.00, 'bags', 'like-new', 'This is a test product uploaded via Selenium.', 'uploads/1759083127_bc5feba5f5ff.png', 'pending', '2025-09-28 18:12:07', 'pending'),
(41, 4, 'Automation Test Product', 1999.00, 2999.00, 'bags', 'like-new', 'This is a test product uploaded via Selenium.', 'uploads/1759083288_695f06ef114b.png', 'pending', '2025-09-28 18:14:48', 'pending'),
(42, 4, 'Automation Test Product', 1999.00, 2999.00, 'bags', 'like-new', 'This is a test product uploaded via Selenium.', 'uploads/1759083409_a4f6063fdba6.png', 'pending', '2025-09-28 18:16:49', 'pending'),
(47, 4, 'Automation Test Product', 1999.00, 2999.00, 'bags', 'like-new', 'This is a test product uploaded via Selenium.', 'uploads/1759115762_de5cfe4a3079.png', 'approved', '2025-09-29 03:16:02', 'approved'),
(48, 4, 'Automation Test Product', 1999.00, 2999.00, 'bags', 'like-new', 'This is a test product uploaded via Selenium.', 'uploads/1759115849_f9455ffa8479.png', 'approved', '2025-09-29 03:17:29', 'approved');

-- --------------------------------------------------------

--
-- Table structure for table `sellers`
--

CREATE TABLE `sellers` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `newsletter_opt_in` tinyint(1) DEFAULT 0,
  `terms_accepted` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sellers`
--

INSERT INTO `sellers` (`id`, `first_name`, `last_name`, `email`, `phone`, `state`, `city`, `password_hash`, `newsletter_opt_in`, `terms_accepted`, `created_at`) VALUES
(1, 'Alan', 'Joseph', 'Alan123@gmail.com', '949631948', 'KL', 'idukki', '$2y$10$zyL4cSeJUTX705h8ms3Fp.wIqBFb2MbD.CRdK0Do6fHIpTTnD9Ym.', 1, 1, '2025-08-05 15:12:44'),
(3, 'Jebin', 'Phillip', 'jebin12@gmail.com', '9876543211', 'KL', 'kottayam', '$2y$10$1.m4yDdCJG6dqEcWACdri.tFRkzMlV0QzAqYyF/rtw8lkBTY0gppi', 1, 1, '2025-09-15 13:17:08'),
(4, 'bristo', 'scaria', 'bristo@gmail.com', '987654321', 'KL', 'anikadu', '$2y$10$2DISU4VpeyZ1KiKipoERf.j1KNHKbgKT1aSjXmVHuHuRyoeQMNisG', 1, 1, '2025-09-18 07:21:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `razorpay_payment_id` (`razorpay_payment_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sellers`
--
ALTER TABLE `sellers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `sellers`
--
ALTER TABLE `sellers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
