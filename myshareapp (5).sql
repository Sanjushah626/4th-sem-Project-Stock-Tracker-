-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 28, 2026 at 03:51 AM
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
-- Database: `myshareapp`
--

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
(1, 'sanju', 'sanju@gmail.com', 'test', 'testing if it is working or not', '2026-07-11 07:49:35'),
(2, 'sanju', 'sanju@gmail.com', 'upload some news', 'news tab is empty upload smoke news', '2026-07-11 07:50:12'),
(4, 'sarika', 'sarika@gmail.com', 'Review', '5 start', '2026-07-17 14:59:01');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `user_id`, `title`, `description`, `image`, `created_at`) VALUES
(7, 1, 'Nepal SBI Bank Announces 8.25% Dividend for FY 2082/83', 'Nepal SBI Bank has announced an 8.25% dividend for its shareholders, consisting of 3.4% bonus shares and 4.85% cash dividend.', 'news_6af73b08650ee.jpg', '2026-11-13 16:30:00'),
(8, 1, 'Super Mai Hydropower Announces 18.421% Dividend', 'Super Mai Hydropower has proposed an 18.421% dividend for FY 2082/83, including 14% bonus shares and 4.421% cash dividend.', 'news_6af73b5556408.jpg', '2026-11-13 16:31:17'),
(9, 1, 'Unilever Nepal Announces 1540% Cash Dividend', 'Unilever Nepal has recommended a 1540% cash dividend for FY 2082/83, equivalent to Rs. 1,540 per equity share.', 'news_6af73bc06200d.jpg', '2026-11-13 16:33:04'),
(10, 1, 'Api Power Announces 5.2632% Dividend', 'Api Power Company has proposed a 5.2632% total dividend for FY 2082/83, consisting of 5% bonus shares and 0.2632% cash dividend.', 'news_6af73bed93894.jpg', '2026-11-13 16:33:49'),
(11, 1, 'Chhimek Laghubitta Announces 25% Dividend', 'Chhimek Laghubitta has declared a 25% dividend for FY 2082/83, comprising 11.9631% bonus shares and 13.0369% cash dividend.', 'news_6af73c0442666.jpg', '2026-11-13 16:34:12');

-- --------------------------------------------------------

--
-- Table structure for table `portfolios`
--

CREATE TABLE `portfolios` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `portfolio_name` varchar(100) NOT NULL,
  `portfolio_type` enum('personal','institutional') NOT NULL,
  `total_sold_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_realized_profit` decimal(15,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfolios`
--

INSERT INTO `portfolios` (`id`, `user_id`, `portfolio_name`, `portfolio_type`, `total_sold_value`, `total_realized_profit`) VALUES
(2, 3, 'longterm', 'personal', 35600.00, 5033.39),
(3, 6, 'sarika', 'personal', 254000.00, -467275.45),
(4, 6, 'pcil', 'personal', 0.00, 0.00),
(7, 7, 'longterm', 'personal', 0.00, 0.00),
(10, 3, 'test', 'personal', 0.00, 0.00),
(12, 9, 'bishal', 'personal', 11300.00, -17.38);

-- --------------------------------------------------------

--
-- Table structure for table `sold_stocks`
--

CREATE TABLE `sold_stocks` (
  `id` int(11) NOT NULL,
  `portfolio_id` int(11) NOT NULL,
  `stock_id` int(11) NOT NULL,
  `symbol` varchar(20) NOT NULL,
  `quantity_sold` int(11) NOT NULL,
  `buy_price` decimal(15,2) NOT NULL,
  `sell_price` decimal(18,2) NOT NULL,
  `investment_cost` decimal(15,2) NOT NULL,
  `sale_value` decimal(15,2) NOT NULL,
  `broker_charge` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sebon_charge` decimal(15,2) NOT NULL DEFAULT 0.00,
  `dp_charge` decimal(18,2) NOT NULL DEFAULT 0.00,
  `capital_gain_tax` decimal(18,2) NOT NULL DEFAULT 0.00,
  `net_profit` decimal(18,2) NOT NULL,
  `sell_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sold_stocks`
--

INSERT INTO `sold_stocks` (`id`, `portfolio_id`, `stock_id`, `symbol`, `quantity_sold`, `buy_price`, `sell_price`, `investment_cost`, `sale_value`, `broker_charge`, `sebon_charge`, `dp_charge`, `capital_gain_tax`, `net_profit`, `sell_date`, `created_at`) VALUES
(2, 3, 5, 'EBL', 100, 198.00, 540.00, 19800.00, 54000.00, 178.20, 8.10, 25.00, 2549.15, 31439.55, '2026-07-17', '2026-07-17 15:04:50'),
(3, 2, 6, 'MEHL', 100, 300.00, 356.00, 30000.00, 35600.00, 128.16, 5.34, 25.00, 408.11, 5033.39, '2026-07-18', '2026-07-18 08:59:55'),
(4, 3, 7, 'ANLB', 100, 6980.00, 2000.00, 698000.00, 200000.00, 660.00, 30.00, 25.00, 0.00, -498715.00, '2026-07-28', '2026-07-28 16:51:48'),
(7, 12, 24, 'NHPC', 50, 225.00, 226.00, 11250.00, 11300.00, 40.68, 1.70, 25.00, 0.00, -17.38, '2026-11-30', '2026-11-17 05:54:08');

-- --------------------------------------------------------

--
-- Table structure for table `stocks`
--

CREATE TABLE `stocks` (
  `id` int(11) NOT NULL,
  `portfolio_id` int(11) NOT NULL,
  `symbol` varchar(20) NOT NULL,
  `purchase_type` varchar(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `buy_price` decimal(15,2) NOT NULL,
  `buy_date` date DEFAULT NULL,
  `sold_quantity` int(11) NOT NULL DEFAULT 0,
  `sold_value` decimal(18,2) NOT NULL DEFAULT 0.00,
  `sold_units` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stocks`
--

INSERT INTO `stocks` (`id`, `portfolio_id`, `symbol`, `purchase_type`, `quantity`, `buy_price`, `buy_date`, `sold_quantity`, `sold_value`, `sold_units`) VALUES
(2, 2, 'PHCL', 'Secondary', 400, 261.30, '2026-01-08', 0, 0.00, 0),
(5, 3, 'EBL', 'Secondary', 0, 198.00, '0000-00-00', 0, 54000.00, 100),
(6, 2, 'MEHL', 'Secondary', 0, 300.00, '0000-00-00', 0, 35600.00, 100),
(7, 3, 'ANLB', 'Secondary', 100, 6980.00, '0000-00-00', 0, 200000.00, 100),
(8, 4, 'PCIL', 'IPO', 10, 100.00, '0000-00-00', 0, 0.00, 0),
(9, 2, 'SOPL', 'IPO', 10, 100.00, '0000-00-00', 0, 0.00, 0),
(12, 7, 'PHCL', 'Secondary', 400, 258.00, '0000-00-00', 0, 0.00, 0),
(22, 10, 'PHCL', 'Secondary', 100, 360.00, '0000-00-00', 0, 0.00, 0),
(23, 10, 'ANLB', 'Secondary', 1000, 4000.00, '0000-00-00', 0, 0.00, 0),
(24, 12, 'NHPC', 'Secondary', 50, 225.00, '2026-11-15', 0, 11300.00, 50);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'suraj', 'suraj@gmail.com', '$2y$10$Ul5lxvW2z7ITKv4qj.vHVOf2YnuY2znk.KCTtZbfGC6BZTmRUGlj6', 'admin', '2026-07-11 07:28:22'),
(3, 'sanju', 'sanju@gmail.com', '$2y$10$vFb.mTgNYy5.U3pP6OZ/qe4aurrTDsR/dQKL0CgmeutdnMvNnUWny', 'user', '2026-07-11 07:49:01'),
(6, 'sarika', 'sarika@gmail.com', '$2y$10$BZ3CILqoyaPLV7tyOGIXT.yo3nOG2/lEmd2Li14aD8USG1be7rLWq', 'user', '2026-07-17 14:53:59'),
(7, 'user', 'user@gmail.com', '$2y$10$nlbDR6QRL6VuvVSe3.4LHu2hBU6BZrHv9wKEmpmHhtDyZ2sWKF9My', 'user', '2026-10-26 08:48:10'),
(8, 'admin', 'admin@gmail.com', '$2y$10$tzo3YUK/eJOYJwIUpbwKF.xZJahUyM0kevMwr/ci0w6JqKlg.cP/m', 'admin', '2026-11-15 14:36:16'),
(9, 'b4shal', 'b4shal@gmail.com', '$2y$10$thw1HcJ9SGLnm20/ZCM5Ieep43sjSCdG6./eFXyra9LRq.fyX0yje', 'user', '2026-11-17 05:50:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_news_user` (`user_id`);

--
-- Indexes for table `portfolios`
--
ALTER TABLE `portfolios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_portfolio` (`user_id`,`portfolio_name`);

--
-- Indexes for table `sold_stocks`
--
ALTER TABLE `sold_stocks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_sold_portfolio` (`portfolio_id`),
  ADD KEY `fk_sold_stock` (`stock_id`);

--
-- Indexes for table `stocks`
--
ALTER TABLE `stocks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_stock_portfolio` (`portfolio_id`);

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
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `portfolios`
--
ALTER TABLE `portfolios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `sold_stocks`
--
ALTER TABLE `sold_stocks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `stocks`
--
ALTER TABLE `stocks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `news`
--
ALTER TABLE `news`
  ADD CONSTRAINT `fk_news_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `portfolios`
--
ALTER TABLE `portfolios`
  ADD CONSTRAINT `fk_portfolio_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sold_stocks`
--
ALTER TABLE `sold_stocks`
  ADD CONSTRAINT `fk_sold_portfolio` FOREIGN KEY (`portfolio_id`) REFERENCES `portfolios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sold_stock` FOREIGN KEY (`stock_id`) REFERENCES `stocks` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stocks`
--
ALTER TABLE `stocks`
  ADD CONSTRAINT `fk_stock_portfolio` FOREIGN KEY (`portfolio_id`) REFERENCES `portfolios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
