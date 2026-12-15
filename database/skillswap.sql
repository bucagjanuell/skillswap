-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2026 at 05:24 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `skillswap`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`) VALUES
(4, 'Education'),
(3, 'Engineering'),
(2, 'Management & Entrepreneurship'),
(1, 'Technology');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `user_id`, `message`, `is_read`, `created_at`) VALUES
(1, 1, 'John Kirk Etulle sent a swap request for \"Python Skill\".', 0, '2026-12-11 05:28:12'),
(2, 3, 'Justin Pitogo sent a swap request for \"Programing\".', 0, '2026-12-11 08:31:13');

-- --------------------------------------------------------

--
-- Table structure for table `skill_posts`
--

CREATE TABLE `skill_posts` (
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `post_type` enum('offer','request') NOT NULL,
  `title` varchar(120) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `status` enum('open','closed') NOT NULL DEFAULT 'open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skill_posts`
--

INSERT INTO `skill_posts` (`post_id`, `user_id`, `category_id`, `post_type`, `title`, `description`, `status`, `created_at`) VALUES
(1, 1, 1, 'request', 'Python Skill', 'need to learn this to prepare for work', 'open', '2026-12-11 03:19:33'),
(2, 1, 3, 'offer', 'Guitar Skill', 'can you teach you how to play guitar.', 'open', '2026-12-11 03:20:42'),
(3, 3, 1, 'request', 'Programing', 'Teach me how to code', 'open', '2026-12-11 05:49:32'),
(4, 5, 1, 'offer', 'Programming', 'can teach you how to code and teach you database.', 'open', '2026-12-11 08:46:32'),
(5, 2, 1, 'request', 'pyton', 'teach me how to code', 'open', '2026-12-12 06:17:09');

-- --------------------------------------------------------

--
-- Table structure for table `swap_requests`
--

CREATE TABLE `swap_requests` (
  `swap_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `requester_id` int(11) NOT NULL,
  `message` varchar(500) NOT NULL,
  `status` enum('pending','accepted','declined','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `swap_requests`
--

INSERT INTO `swap_requests` (`swap_id`, `post_id`, `requester_id`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 'teach me', 'accepted', '2026-12-11 03:22:10', '2026-12-11 03:22:40'),
(2, 1, 2, '.', 'pending', '2026-12-11 05:28:12', '2026-12-11 05:28:12'),
(3, 3, 4, ',,,,,', 'pending', '2026-12-11 08:31:13', '2026-12-11 08:31:13');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('student','instructor','admin') NOT NULL DEFAULT 'student',
  `program` varchar(100) NOT NULL DEFAULT '',
  `bio` varchar(500) NOT NULL DEFAULT '',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password_hash`, `role`, `program`, `bio`, `created_at`) VALUES
(1, 'Januell Bucag', 'bucagjanuell@gmail.com', 'eaab7384554318eaca926b560ee8e5fc:4b37492725e0857f39a8eae4df043d4c1c37f793621c63c7c2da02586b2505419af0f1805927e7fa9357bbdf8ea280251cf26ba3cb8a4766efbae6abbdc3c5e2', 'admin', 'BSIT 3A DAY', '.', '2026-12-07 08:08:14'),
(2, 'John Kirk Etulle', 'ellutekirk@gmail.com', '788984ebfece3572d48279fdea3ce69e:0bab3a1827114e026c606589ed64844c33d15dcb4a650d3a4ae0b3bc8db63dfe2c89246c615cbbcadf8fba8caf7d3d1295898f82448b2d77897d4d4c552f9cee', 'student', '', '', '2026-12-11 03:21:51'),
(3, 'Ephraem L. Otod', 'ephraemotod@gmail.com', '61cddd6ad5604b9f78d19af326ab9c40:a9ecb4f62789d1d334801c7acdefc354fe2f9237e01ad8a3bb9b8c0d4766d5c836bba43b81ba33faf0223ff9091e69fe25792d776eddaee8c11802c8f110587b', 'student', '', '', '2026-12-11 05:48:06'),
(4, 'Justin Pitogo', 'pitogojustin@gmail.com', '0ff4d67e3827229215477f5b1d437770:7fc3d6f4745a9be27ce177bcc511cfd90e648ce1ce48e56004de6785533f92f80d9984473d3dbe46f3fb2975ab430dff8c1035ba3494f0058c5ca5a1473f1cee', 'student', '', '', '2026-12-11 08:30:48'),
(5, 'Charlie Rivera', 'charlie@gmail.com', 'ffd77d95e20bd97aa081d8151c053be4:54e3923bb3298b2e4f00be32aebec982ae4d6645cb5c9eeea1f47b43a9bb0db7d8980e62969cb9c975de2871941cb9d934d86a89a295328e233a658a908ae8d4', 'instructor', 'BSIT', 'code at coding', '2026-12-11 08:45:30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `skill_posts`
--
ALTER TABLE `skill_posts`
  ADD PRIMARY KEY (`post_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `swap_requests`
--
ALTER TABLE `swap_requests`
  ADD PRIMARY KEY (`swap_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `requester_id` (`requester_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `skill_posts`
--
ALTER TABLE `skill_posts`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `swap_requests`
--
ALTER TABLE `swap_requests`
  MODIFY `swap_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `skill_posts`
--
ALTER TABLE `skill_posts`
  ADD CONSTRAINT `skill_posts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `skill_posts_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Constraints for table `swap_requests`
--
ALTER TABLE `swap_requests`
  ADD CONSTRAINT `swap_requests_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `skill_posts` (`post_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `swap_requests_ibfk_2` FOREIGN KEY (`requester_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
