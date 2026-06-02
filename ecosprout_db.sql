-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 02, 2026 at 09:21 AM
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
-- Database: `ecosprout_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

CREATE TABLE `blog_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_categories`
--

INSERT INTO `blog_categories` (`id`, `name`, `slug`, `description`, `created_at`) VALUES
(1, 'Plant Care', 'plant-care', 'Tips and guides for caring for your plants', '2026-06-02 11:48:29'),
(2, 'Gardening Tips', 'gardening-tips', 'Gardening techniques and best practices', '2026-06-02 11:48:29'),
(3, 'Sustainability', 'sustainability', 'Environmental and sustainable living', '2026-06-02 11:48:29'),
(4, 'Landscaping', 'landscaping', 'Outdoor design and landscaping ideas', '2026-06-02 11:48:29'),
(5, 'Indoor Gardens', 'indoor-gardens', 'Creating beautiful indoor garden spaces', '2026-06-02 11:48:29');

-- --------------------------------------------------------

--
-- Table structure for table `blog_comments`
--

CREATE TABLE `blog_comments` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `content` text NOT NULL,
  `status` enum('pending','approved','spam') NOT NULL DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_comments`
--

INSERT INTO `blog_comments` (`id`, `post_id`, `user_id`, `name`, `email`, `content`, `status`, `created_at`) VALUES
(1, 1, NULL, 'Sarah Johnson', 'sarah@example.com', 'Great tips! My monstera is already looking healthier. Thanks!', 'approved', '2026-06-02 11:48:29'),
(2, 1, NULL, 'Mike Chen', 'mike@example.com', 'Could you write more about pest management for indoor plants?', 'approved', '2026-06-02 11:48:29');

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

CREATE TABLE `blog_posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `excerpt` varchar(500) DEFAULT NULL,
  `content` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `author_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `status` enum('draft','published','archived') NOT NULL DEFAULT 'draft',
  `views` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `published_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_posts`
--

INSERT INTO `blog_posts` (`id`, `title`, `slug`, `excerpt`, `content`, `featured_image`, `author_id`, `category_id`, `tags`, `status`, `views`, `created_at`, `updated_at`, `published_at`) VALUES
(1, 'The Complete Guide to Indoor Plant Care', 'complete-guide-indoor-plant-care', 'Learn essential tips for keeping your indoor plants healthy and thriving all year round.', '<h2>Introduction to Indoor Plant Care</h2><p>Indoor plants not only beautify your space but also purify the air and improve your overall well-being.</p><h2>Key Factors for Healthy Indoor Plants</h2><h3>1. Lighting</h3><p>Different plants require different light conditions. Some thrive in low light, while others need bright indirect sunlight.</p><h3>2. Watering</h3><p>The most common mistake is overwatering. Always check if the soil is dry before watering.</p><h3>3. Humidity</h3><p>Many tropical plants love humidity. You can increase humidity by grouping plants together.</p>', NULL, 1, 1, 'indoor,care,tips', 'published', 47, '2026-06-02 11:48:29', '2026-06-02 12:42:15', '2026-06-02 11:48:29'),
(2, 'Sustainable Gardening Practices', 'sustainable-gardening-practices', 'Discover how to garden sustainably and reduce your environmental impact.', '<h2>What is Sustainable Gardening?</h2><p>Sustainable gardening focuses on working with nature rather than it.</p><h2>Best Practices</h2><p>Use composting, avoid harmful pesticides, and choose native plants.</p>', NULL, 1, 3, 'sustainability,gardening,eco-friendly', 'published', 29, '2026-06-02 11:48:29', '2026-06-02 11:49:18', '2026-06-02 11:48:29'),
(3, 'Creating a Balcony Garden', 'creating-balcony-garden', 'Transform your balcony into a lush green space with these practical tips.', '<h2>Space Planning</h2><p>Assess your available space and sunlight exposure.</p><h2>Container Selection</h2><p>Choose containers with proper drainage to prevent waterlogging.</p>', NULL, 1, 4, 'balcony,gardening,containers', 'published', 33, '2026-06-02 11:48:29', '2026-06-02 11:50:02', '2026-06-02 11:48:29'),
(4, 'Beginner\'s Guide to Composting', 'beginners-guide-composting', 'Start composting today and turn your kitchen waste into garden gold.', '<h2>Why Compost?</h2><p>Composting reduces waste and creates nutrient-rich soil for your plants.</p><h2>Getting Started</h2><p>You can compost in your backyard or use a small indoor composter.</p>', NULL, 1, 3, 'composting,sustainability,soil', 'published', 20, '2026-06-02 11:48:29', '2026-06-02 11:56:56', '2026-06-02 11:48:29');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `plant_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `plant_id`, `quantity`, `created_at`) VALUES
(5, NULL, 1, 1, '2026-05-28 18:15:04'),
(9, 5, 10, 1, '2026-05-28 19:24:32');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `id` int(11) NOT NULL,
  `name` varchar(120) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `status` enum('active','unsubscribed') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_number` varchar(20) NOT NULL,
  `status` enum('pending','confirmed','processing','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `delivery_fee` decimal(10,2) NOT NULL DEFAULT 350.00,
  `tax` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `delivery_name` varchar(120) DEFAULT NULL,
  `delivery_address` text DEFAULT NULL,
  `delivery_city` varchar(80) DEFAULT NULL,
  `delivery_phone` varchar(20) DEFAULT NULL,
  `payment_method` enum('card','bank_transfer','cash_on_delivery') NOT NULL DEFAULT 'cash_on_delivery',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_number`, `status`, `subtotal`, `discount`, `delivery_fee`, `tax`, `total`, `delivery_name`, `delivery_address`, `delivery_city`, `delivery_phone`, `payment_method`, `notes`, `created_at`, `updated_at`) VALUES
(1, 4, 'ECO-2026-4139', 'cancelled', 22400.00, 0.00, 350.00, 224.00, 22974.00, 'Mohamed Asfak', '394/D sailan road kalmunai-03', 'kalmunai', '0762927929', 'cash_on_delivery', '', '2026-05-30 19:06:42', '2026-05-30 19:09:28'),
(2, 4, 'ECO-2026-6462', 'delivered', 2800.00, 0.00, 350.00, 28.00, 3178.00, 'Mohamed Asfak', '394/D sailan road kalmunai-03', 'kalmunai', '+94762927929', 'card', '', '2026-05-30 19:07:05', '2026-05-30 19:09:38'),
(3, 4, 'ECO-2026-5154', 'pending', 1200.00, 0.00, 350.00, 12.00, 1562.00, 'Mohamed Asfak', '394/D sailan road kalmunai-03', 'kalmunai', '+94762927929', 'bank_transfer', '', '2026-05-30 19:08:02', '2026-05-30 19:09:32'),
(4, 4, 'ECO-2026-1366', 'delivered', 5600.00, 0.00, 350.00, 56.00, 6006.00, 'Mohamed Asfak', '394/D sailan road kalmunai-03', 'kalmunai', '+94762927929', 'card', '', '2026-05-31 17:14:44', '2026-05-31 17:15:42'),
(5, 4, 'ECO-2026-9866', 'pending', 5600.00, 0.00, 350.00, 56.00, 6006.00, 'Mohamed Asfak', '394/D sailan road kalmunai-03', 'kalmunai', '+94762927929', 'cash_on_delivery', '', '2026-06-01 05:21:01', '2026-06-01 05:21:01'),
(6, 7, 'ECO-2026-0431', 'confirmed', 5180.00, 0.00, 350.00, 51.80, 5581.80, 'Shabthana Varatharajan', 'No;4 Olive Lane,Batticaloa.', 'Batticaloa', '+94762927929', 'bank_transfer', 'Near the vijaya theatre', '2026-06-01 05:29:54', '2026-06-01 05:45:19'),
(7, 9, 'ECO-2026-0639', 'pending', 9500.00, 0.00, 350.00, 95.00, 9945.00, 'Mohamed aasim', '394/D sailan road kalmunai-03', 'kalmunai', '+94762927929', 'cash_on_delivery', '', '2026-06-02 07:05:03', '2026-06-02 07:05:03');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `plant_id` int(11) NOT NULL,
  `plant_name` varchar(150) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `plant_id`, `plant_name`, `qty`, `unit_price`, `subtotal`) VALUES
(1, 1, 1, 'Areca Palm', 8, 2800.00, 22400.00),
(2, 2, 1, 'Areca Palm', 1, 2800.00, 2800.00),
(3, 3, 3, 'Snake Plant', 1, 1200.00, 1200.00),
(4, 4, 1, 'Areca Palm', 2, 2800.00, 5600.00),
(5, 5, 1, 'Areca Palm', 2, 2800.00, 5600.00),
(6, 6, 5, 'Peace Lily', 1, 1100.00, 1100.00),
(7, 6, 12, 'Aloe Vera', 1, 580.00, 580.00),
(8, 6, 9, 'Mango Tree', 1, 3500.00, 3500.00),
(9, 7, 16, 'Jasmine', 1, 320.00, 320.00),
(10, 7, 15, 'Ixora', 1, 280.00, 280.00),
(11, 7, 14, 'Rose', 1, 250.00, 250.00),
(12, 7, 13, 'Bougainvillea', 2, 450.00, 900.00),
(13, 7, 1, 'Areca Palm', 2, 2800.00, 5600.00),
(14, 7, 2, 'Boston Fern', 1, 950.00, 950.00),
(15, 7, 3, 'Snake Plant', 1, 1200.00, 1200.00);

-- --------------------------------------------------------

--
-- Table structure for table `plants`
--

CREATE TABLE `plants` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `scientific_name` varchar(150) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `care_sunlight` varchar(80) DEFAULT NULL,
  `care_water` varchar(80) DEFAULT NULL,
  `care_temp` varchar(80) DEFAULT NULL,
  `care_humidity` varchar(80) DEFAULT NULL,
  `care_soil` varchar(150) DEFAULT NULL,
  `care_fertilizer` varchar(150) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_qty` int(11) NOT NULL DEFAULT 0,
  `image_path` varchar(255) DEFAULT NULL,
  `status` enum('active','draft','discontinued') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plants`
--

INSERT INTO `plants` (`id`, `name`, `scientific_name`, `category_id`, `description`, `care_sunlight`, `care_water`, `care_temp`, `care_humidity`, `care_soil`, `care_fertilizer`, `price`, `stock_qty`, `image_path`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Areca Palm', 'Dypsis lutescens', 1, 'One of the most popular indoor palms, known for its elegant feathery fronds and excellent air-purifying qualities.', 'Bright Indirect', '2-3x per week', '18°C – 35°C', 'High (50-80%)', 'Well-draining potting mix', 'Monthly liquid feed', 2800.00, 33, 'img/plants/plant_1780246307.webp', 'active', '2026-05-28 11:46:58', '2026-06-02 07:05:03'),
(2, 'Boston Fern', 'Nephrolepis exaltata', 1, 'Classic hanging indoor plant with lush, arching fronds. Excellent air purifier.', 'Indirect Light', '3x per week', '18°C – 28°C', 'High (60-80%)', 'Rich, loamy mix', 'Bi-monthly feed', 950.00, 45, 'img/plants/plant_1780246612.webp', 'active', '2026-05-28 11:46:58', '2026-06-02 07:05:03'),
(3, 'Snake Plant', 'Sansevieria trifasciata', 1, 'Virtually indestructible succulent that thrives on neglect. Perfect for beginners.', 'Low to Bright', 'Once a week', '15°C – 35°C', 'Low (30-50%)', 'Sandy well-draining', 'Quarterly feed', 1200.00, 63, 'img/plants/plant_1780246701.webp', 'active', '2026-05-28 11:46:58', '2026-06-02 07:05:03'),
(4, 'Anthurium', 'Anthurium andraeanum', 3, 'Stunning tropical plant with waxy red spathes. Long-lasting blooms.', 'Bright Indirect', '2x per week', '20°C – 32°C', 'High (60-70%)', 'Orchid mix or perlite', 'Monthly liquid feed', 1800.00, 30, 'img/plants/plant_1780246759.webp', 'active', '2026-05-28 11:46:58', '2026-05-31 16:59:19'),
(5, 'Peace Lily', 'Spathiphyllum wallisii', 1, 'Elegant white flowers and glossy leaves. Tolerates low light well.', 'Low to Medium', '2x per week', '18°C – 30°C', 'Medium (40-60%)', 'Well-draining potting', 'Monthly feed', 1100.00, 41, 'img/plants/plant_1780246833.jpg', 'active', '2026-05-28 11:46:58', '2026-06-01 05:29:54'),
(6, 'Pothos Golden', 'Epipremnum aureum', 1, 'Fast-growing trailing plant with golden-green leaves. Extremely easy to propagate.', 'Low to Bright', 'Once a week', '15°C – 30°C', 'Medium', 'Standard potting mix', 'Monthly feed', 780.00, 90, 'img/plants/plant_1780246906.webp', 'active', '2026-05-28 11:46:58', '2026-05-31 17:10:19'),
(7, 'Hibiscus Rosa', 'Hibiscus rosa-sinensis', 3, 'Vibrant tropical flowering shrub. National flower of Malaysia and widely grown in Sri Lanka.', 'Full Sun', 'Daily', '20°C – 38°C', 'Medium', 'Rich, fertile soil', 'Weekly during bloom', 1500.00, 12, 'img/plants/plant_1780246987.webp', 'active', '2026-05-28 11:46:58', '2026-05-31 17:03:07'),
(8, 'Sunflower', 'Helianthus annuus', 3, 'Bright, cheerful annual with large yellow blooms. Great for gardens and pots.', 'Full Sun', '2x per week', '18°C – 35°C', 'Low to Medium', 'Rich well-draining', 'Monthly feed', 320.00, 80, 'img/plants/plant_1780247033.jpeg', 'active', '2026-05-28 11:46:58', '2026-05-31 17:03:53'),
(9, 'Mango Tree', 'Mangifera indica', 6, 'Grafted variety for faster fruiting. Beloved tropical fruit tree of Sri Lanka.', 'Full Sun', 'Weekly', '25°C – 40°C', 'Medium', 'Deep, well-draining', 'Seasonal feed', 3500.00, 14, 'img/plants/plant_1780247109.jpeg', 'active', '2026-05-28 11:46:58', '2026-06-01 05:29:54'),
(10, 'Lemongrass', 'Cymbopogon citratus', 4, 'Aromatic herb used widely in Sri Lankan cooking. Easy to grow in pots or ground.', 'Full Sun', '2x per week', '20°C – 38°C', 'Medium', 'Well-draining loam', 'Monthly feed', 450.00, 100, 'img/plants/plant_1780247176.jpg', 'active', '2026-05-28 11:46:58', '2026-05-31 17:06:16'),
(11, 'Ceylon Chilli', 'Capsicum annuum var.', 4, 'Classic Sri Lankan variety known for its heat. Perfect for home vegetable gardens.', 'Full Sun', '2x per week', '22°C – 38°C', 'Medium', 'Rich fertile soil', 'Monthly feed', 650.00, 85, 'img/plants/plant_1780247289.jpg', 'active', '2026-05-28 11:46:58', '2026-05-31 17:08:09'),
(12, 'Aloe Vera', 'Aloe barbadensis miller', 5, 'Multipurpose succulent with medicinal properties. Extremely drought-tolerant.', 'Bright Direct', 'Once a week', '18°C – 38°C', 'Low', 'Sandy cactus mix', 'Quarterly', 580.00, 69, 'img/plants/plant_1780247347.jpg', 'active', '2026-05-28 11:46:58', '2026-06-01 05:29:54'),
(13, 'Bougainvillea', 'Bougainvillea spectabilis', 2, 'A colorful outdoor flowering plants that grows well in warm climates and produces vibrant pink, purple, red or white flowers.', 'Full sunlight', '2-3 times per week', '20-35', '40-70%', 'Well-draining sandy soil', 'Monthly flowering plant fertilizer', 450.00, 23, 'img/plants/plant_1780294312.webp', 'active', '2026-06-01 06:10:28', '2026-06-02 07:05:03'),
(14, 'Rose', 'Rosa chinensis', 2, 'A popular outdoor flowering plant admired for its beautiful and fragrant blooms.', 'Full sunlight (6–8 hours daily)', '2–3 times per week', '15–30°C', '40–60%', 'Rich, well-draining loamy soil', 'Rose fertilizer once a month', 250.00, 34, 'img/plants/plant_1780295406.webp', 'active', '2026-06-01 06:30:06', '2026-06-02 07:05:03'),
(15, 'Ixora', 'Ixora coccinea', 2, 'A tropical flowering shrub with bright clusters of red, orange, pink, or yellow flowers.', 'Full sunligh', '3 times per week', '20–35°C', '20–35°C', '', '', 280.00, 39, 'img/plants/plant_1780296674.webp', 'active', '2026-06-01 06:51:14', '2026-06-02 07:05:03'),
(16, 'Jasmine', 'Jasminum sambac', 2, 'fragrant flowering plant that produces small white flowers and is commonly grown in gardens.', 'Full sunlight to partial shade', '2–3 times per week', '20–35°C', '50–80%', 'Well-draining loamy soil', 'Organic fertilizer once a month', 320.00, 34, 'img/plants/plant_1780297755.webp', 'active', '2026-06-01 06:55:15', '2026-06-02 07:05:03');

-- --------------------------------------------------------

--
-- Table structure for table `plant_categories`
--

CREATE TABLE `plant_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `slug` varchar(80) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plant_categories`
--

INSERT INTO `plant_categories` (`id`, `name`, `slug`, `created_at`) VALUES
(1, 'Indoor', 'indoor', '2026-05-28 11:46:58'),
(2, 'Outdoor', 'outdoor', '2026-05-28 11:46:58'),
(3, 'Ornamental', 'ornamental', '2026-05-28 11:46:58'),
(4, 'Edible', 'edible', '2026-05-28 11:46:58'),
(5, 'Succulents', 'succulents', '2026-05-28 11:46:58'),
(6, 'Trees', 'trees', '2026-05-28 11:46:58');

-- --------------------------------------------------------

--
-- Table structure for table `plant_inquiries`
--

CREATE TABLE `plant_inquiries` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `inquiry_type` enum('plant_care','order_issue','workshop','landscaping','wholesale','general') NOT NULL DEFAULT 'general',
  `subject` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `status` enum('open','in_progress','resolved') NOT NULL DEFAULT 'open',
  `staff_reply` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plant_inquiries`
--

INSERT INTO `plant_inquiries` (`id`, `user_id`, `name`, `email`, `phone`, `inquiry_type`, `subject`, `message`, `status`, `staff_reply`, `created_at`, `updated_at`) VALUES
(1, 1, 'Mohamed Asfak', 'admin@ecosprout.lk', '+94112345678', 'general', 'my name is', 'who are you', 'resolved', 'im asfaaak', '2026-06-01 05:46:10', '2026-06-01 05:46:43');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(60) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('customer','staff','admin','superadmin') NOT NULL DEFAULT 'customer',
  `status` enum('active','suspended') NOT NULL DEFAULT 'active',
  `address` text DEFAULT NULL,
  `city` varchar(80) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `phone`, `password_hash`, `role`, `status`, `address`, `city`, `created_at`, `updated_at`) VALUES
(1, 'Mohamed', 'Asfak', 'admin@ecosprout.lk', '+94112345678', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'active', '', '', '2026-05-28 11:46:58', '2026-06-01 05:18:28'),
(2, 'Nimali', 'Jayawardena', 'staff@ecosprout.lk', '+94112345679', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'staff', 'active', NULL, NULL, '2026-05-28 11:46:58', '2026-05-28 11:46:58'),
(3, 'Amal', 'Perera', 'customer@ecosprout.lk', '+94712345678', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer', 'active', NULL, NULL, '2026-05-28 11:46:58', '2026-05-28 11:46:58'),
(4, 'Mohamed', 'Asfak', 'masfak914@gmail.com', '+94762927929', '$2y$10$B463sgDXj6bDuRupGlwkPuhIrzmfToQCBePRZ2eYxCt/JVaML01GO', 'customer', 'active', '394/D sailan road kalmunai-03', 'kalmunai', '2026-05-28 13:46:33', '2026-05-30 19:14:49'),
(5, 'Super', 'Admin', 'superadmin@ecosprout.lk', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'superadmin', 'active', NULL, NULL, '2026-05-28 19:10:14', '2026-05-28 19:10:14'),
(7, 'Shabthana', 'Varatharajan', 'Shab@gmail.com', '', '$2y$10$/NobpoJjM18AhqVoxKaDH.n4wdk/NnPbGGn0yYjJRcgFLboJ6OcTK', 'customer', 'active', NULL, NULL, '2026-06-01 05:25:16', '2026-06-01 05:25:16'),
(8, 'nagumi', 'puvanesarasa', 'nagumi@gmail.com', '', '$2y$10$cd0Z5TFjZYexQUXYSfh3G.7CS/NwrnMskR9XAb7ucAdvXvHzzxiXS', 'customer', 'active', NULL, NULL, '2026-06-01 05:39:28', '2026-06-01 05:39:28'),
(9, 'Mohamed', 'aasim', 'aasim@gmail.com', '', '$2y$10$OO7kGl22j2hsgHHOEZSGmu1iXUG2gBE2sJHhrBOK69YKwKU/Vfgq.', 'customer', 'active', NULL, NULL, '2026-06-01 05:40:36', '2026-06-01 05:40:36'),
(10, 'Ahammed', 'aqdha', 'aqdhas@gmail.com', '', '$2y$10$87b5cKh78fQdYT6a.k5UbuBEDHHY2OomvtIIBBT9LeP1zTKl26Xwe', 'customer', 'active', NULL, NULL, '2026-06-01 05:42:41', '2026-06-01 05:42:41');

-- --------------------------------------------------------

--
-- Table structure for table `workshops`
--

CREATE TABLE `workshops` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `level` enum('beginner','intermediate','advanced','online') NOT NULL DEFAULT 'beginner',
  `workshop_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `location` varchar(200) DEFAULT 'EcoSprout Nursery, Colombo',
  `fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `capacity` int(11) NOT NULL DEFAULT 20,
  `seats_left` int(11) NOT NULL DEFAULT 20,
  `status` enum('upcoming','ongoing','completed','cancelled') NOT NULL DEFAULT 'upcoming',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `workshops`
--

INSERT INTO `workshops` (`id`, `title`, `description`, `level`, `workshop_date`, `start_time`, `end_time`, `location`, `fee`, `capacity`, `seats_left`, `status`, `created_at`) VALUES
(1, 'Terracotta Pot Planting for Beginners', 'Learn the basics of container gardening with native Sri Lankan plants.', 'beginner', '2025-06-14', '09:00:00', '12:00:00', 'EcoSprout Nursery, Colombo', 1500.00, 20, 5, 'upcoming', '2026-05-28 11:46:58'),
(2, 'Composting & Organic Soil Mastery', 'Hands-on session on creating nutrient-rich compost from kitchen waste.', 'intermediate', '2025-06-22', '14:00:00', '17:00:00', 'EcoSprout Nursery, Colombo', 2000.00, 15, 8, 'upcoming', '2026-05-28 11:46:58'),
(3, 'Tropical Indoor Plant Styling', 'Interior plant arrangement and care for urban homes and offices.', 'online', '2025-07-05', '10:00:00', '13:00:00', 'Online (Zoom)', 1200.00, 50, 25, 'upcoming', '2026-05-28 11:46:58'),
(4, 'new work shop', 'join in', 'online', '2026-05-31', '14:01:00', '18:00:00', 'colombo', 1500.00, 10, 10, 'cancelled', '2026-05-30 18:12:42');

-- --------------------------------------------------------

--
-- Table structure for table `workshop_registrations`
--

CREATE TABLE `workshop_registrations` (
  `id` int(11) NOT NULL,
  `workshop_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(60) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `participants` int(11) NOT NULL DEFAULT 1,
  `special_req` text DEFAULT NULL,
  `total_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('confirmed','waitlisted','cancelled') NOT NULL DEFAULT 'confirmed',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `workshop_registrations`
--

INSERT INTO `workshop_registrations` (`id`, `workshop_id`, `user_id`, `first_name`, `last_name`, `email`, `phone`, `participants`, `special_req`, `total_fee`, `status`, `created_at`) VALUES
(1, 1, 5, 'Super', 'Admin', 'superadmin@ecosprout.lk', '', 1, '', 1500.00, 'confirmed', '2026-05-28 19:24:48'),
(2, 1, 4, 'Mohamed', 'Asfak', 'masfak914@gmail.com', '', 2, '', 3000.00, 'confirmed', '2026-05-30 11:02:58'),
(3, 1, 4, 'Mohamed', 'Asfak', 'masfak914@gmail.com', '0762927929', 4, 'i want to join', 6000.00, 'confirmed', '2026-05-30 18:10:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `blog_comments`
--
ALTER TABLE `blog_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_post` (`post_id`);

--
-- Indexes for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `author_id` (`author_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_published` (`published_at`),
  ADD KEY `idx_slug` (`slug`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_cart_user` (`user_id`);

--
-- Indexes for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `plant_id` (`plant_id`);

--
-- Indexes for table `plants`
--
ALTER TABLE `plants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `plant_categories`
--
ALTER TABLE `plant_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `plant_inquiries`
--
ALTER TABLE `plant_inquiries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `workshops`
--
ALTER TABLE `workshops`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `workshop_registrations`
--
ALTER TABLE `workshop_registrations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workshop_id` (`workshop_id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blog_categories`
--
ALTER TABLE `blog_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `blog_comments`
--
ALTER TABLE `blog_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `plants`
--
ALTER TABLE `plants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `plant_categories`
--
ALTER TABLE `plant_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `plant_inquiries`
--
ALTER TABLE `plant_inquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `workshops`
--
ALTER TABLE `workshops`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `workshop_registrations`
--
ALTER TABLE `workshop_registrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blog_comments`
--
ALTER TABLE `blog_comments`
  ADD CONSTRAINT `blog_comments_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `blog_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blog_comments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD CONSTRAINT `blog_posts_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blog_posts_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `blog_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`plant_id`) REFERENCES `plants` (`id`);

--
-- Constraints for table `plants`
--
ALTER TABLE `plants`
  ADD CONSTRAINT `plants_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `plant_categories` (`id`);

--
-- Constraints for table `plant_inquiries`
--
ALTER TABLE `plant_inquiries`
  ADD CONSTRAINT `plant_inquiries_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `workshop_registrations`
--
ALTER TABLE `workshop_registrations`
  ADD CONSTRAINT `workshop_registrations_ibfk_1` FOREIGN KEY (`workshop_id`) REFERENCES `workshops` (`id`),
  ADD CONSTRAINT `workshop_registrations_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
