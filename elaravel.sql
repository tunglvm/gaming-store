-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 02, 2026 at 12:58 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `elaravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `admin_id` int(10) UNSIGNED NOT NULL,
  `admin_email` varchar(255) NOT NULL,
  `admin_password` varchar(255) NOT NULL,
  `admin_name` varchar(255) NOT NULL,
  `admin_phone` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`admin_id`, `admin_email`, `admin_password`, `admin_name`, `admin_phone`, `created_at`, `updated_at`) VALUES
(2, 'admin@shop.test', 'e6e061838856bf47e1de730719fb2609', 'Admin', '0900000001', '2026-02-01 18:06:14', '2026-02-01 18:06:14');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_brand`
--

CREATE TABLE `tbl_brand` (
  `brand_id` int(10) UNSIGNED NOT NULL,
  `brand_name` varchar(255) NOT NULL,
  `brand_slug` varchar(255) NOT NULL,
  `brand_desc` text NOT NULL,
  `brand_status` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_brand`
--

INSERT INTO `tbl_brand` (`brand_id`, `brand_name`, `brand_slug`, `brand_desc`, `brand_status`, `created_at`, `updated_at`) VALUES
(1, 'Sony', 'sony', 'Hãng Sony', 0, NULL, NULL),
(2, 'Microsoft', 'microsoft', 'Microsoft', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(3, 'Logitech', 'logitech', 'Logitech', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(4, 'Razer', 'razer', 'Razer', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(5, 'HyperX', 'hyperx', 'HyperX', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_category_product`
--

CREATE TABLE `tbl_category_product` (
  `category_id` int(10) UNSIGNED NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `slug_category_product` varchar(255) NOT NULL,
  `category_desc` text NOT NULL,
  `category_status` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_category_product`
--

INSERT INTO `tbl_category_product` (`category_id`, `category_name`, `slug_category_product`, `category_desc`, `category_status`, `created_at`, `updated_at`) VALUES
(1, 'Xbox one', 'xbox-one', 'Xbox one', 0, NULL, NULL),
(2, 'PS4', 'may-ps4', 'PS4', 0, NULL, NULL),
(3, 'Tay cầm chơi game', 'tay-cam-choi-game', 'Tay cầm chơi game', 0, NULL, NULL),
(4, 'Phụ kiện gaming', 'phu-kien-gaming', 'Phụ kiện gaming', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(5, 'Tai nghe gaming', 'tai-nghe-gaming', 'Tai nghe gaming', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(6, 'Bàn phím & Chuột', 'ban-phim-chuot', 'Bàn phím & chuột', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(7, 'Dock & Stand', 'dock-stand', 'Dock & stand', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_customers`
--

CREATE TABLE `tbl_customers` (
  `customer_id` int(10) UNSIGNED NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `customer_email` varchar(255) NOT NULL,
  `customer_password` varchar(255) NOT NULL,
  `customer_phone` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_customers`
--

INSERT INTO `tbl_customers` (`customer_id`, `customer_name`, `customer_email`, `customer_password`, `customer_phone`, `created_at`, `updated_at`) VALUES
(1, 'User', 'user@shop.test', 'ba5ef51294fea5cb4eadea5306f3ca3b', '0900000002', '2026-02-01 18:12:36', '2026-02-01 18:12:36'),
(4, 'Hiếu Tấn', 'admin@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', '0932023992', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_news`
--

CREATE TABLE `tbl_news` (
  `news_id` int(10) UNSIGNED NOT NULL,
  `news_title` varchar(255) NOT NULL,
  `news_slug` varchar(255) NOT NULL,
  `news_category` varchar(255) DEFAULT NULL,
  `news_summary` text DEFAULT NULL,
  `news_content` longtext DEFAULT NULL,
  `news_image` varchar(255) DEFAULT NULL,
  `news_status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_news`
--

INSERT INTO `tbl_news` (`news_id`, `news_title`, `news_slug`, `news_category`, `news_summary`, `news_content`, `news_image`, `news_status`, `created_at`, `updated_at`) VALUES
(1, 'Xu hướng console 2026: Hiệu năng cao, giá hợp lý', 'xu-huong-console-2026', 'Công nghệ', 'Tổng quan xu hướng console 2026 và các điểm nâng cấp đáng chú ý.', 'Thị trường console 2026 tập trung vào tối ưu hiệu năng/giá. Nhiều mẫu máy mới ưu tiên tản nhiệt tốt, SSD nhanh và khả năng chơi game 4K ổn định. Người dùng nên cân nhắc nhu cầu thực tế trước khi nâng cấp.', '1769970148_697f99e4a6055.jpg', 1, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(2, 'So sánh tay cầm: DualShock 4 vs Xbox Wireless', 'so-sanh-tay-cam', 'Công nghệ', 'Bài so sánh nhanh 2 dòng tay cầm phổ biến hiện nay.', 'DualShock 4 có thiết kế gọn, thao tác nhanh và touchpad tiện dụng. Xbox Wireless nổi bật ở độ bền và cảm giác bấm chắc tay. Lựa chọn tùy theo hệ máy và thói quen sử dụng.', '1769970137_697f99d9a7e61.jpg', 1, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(3, 'Tai nghe gaming không dây: Có nên đầu tư?', 'tai-nghe-gaming-khong-day', 'Công nghệ', 'Ưu/nhược điểm của tai nghe gaming không dây.', 'Tai nghe không dây mang lại sự thoải mái và gọn gàng. Điểm cần lưu ý là thời lượng pin và độ trễ. Với công nghệ mới, độ trễ đã giảm đáng kể.', '1769970128_697f99d086dbc.jpg', 1, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(4, 'Bộ phụ kiện cần có cho người mới chơi console', 'bo-phu-kien-can-co', 'Công nghệ', 'Danh sách phụ kiện cơ bản giúp trải nghiệm tốt hơn.', 'Người mới nên chuẩn bị thêm tay cầm dự phòng, dock sạc, tai nghe và giá đỡ máy. Những phụ kiện này giúp tối ưu trải nghiệm chơi game và bảo quản thiết bị.', '1769970118_697f99c6e748c.jpg', 1, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(5, 'Cách chọn dock/stand phù hợp cho console', 'chon-dock-stand-console', 'Công nghệ', 'Gợi ý chọn dock/stand để đặt máy gọn, thoáng.', 'Dock/stand giúp máy thoáng khí, hạn chế bám bụi và bố trí gọn. Ưu tiên mẫu có chân chống chắc chắn và khe tản nhiệt rộng.', '1769970105_697f99b91e582.jpg', 1, '2026-02-01 18:18:04', '2026-02-01 18:18:04');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_order`
--

CREATE TABLE `tbl_order` (
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` int(11) NOT NULL,
  `shipping_id` int(11) NOT NULL,
  `payment_id` int(11) NOT NULL,
  `order_total` varchar(50) NOT NULL,
  `order_status` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_order`
--

INSERT INTO `tbl_order` (`order_id`, `customer_id`, `shipping_id`, `payment_id`, `order_total`, `order_status`, `created_at`, `updated_at`) VALUES
(9, 1, 7, 11, '6050000.00', 'Đã giao', '2026-02-01 11:15:27', '2026-02-01 11:15:27'),
(10, 1, 8, 12, '6727600.00', 'Đã giao', '2026-02-01 11:16:23', '2026-02-01 11:16:23'),
(11, 1, 9, 13, '7707700.00', '2', '2026-02-01 16:55:19', '2026-02-01 16:55:19'),
(12, 1, 10, 14, '6134700.00', '0', '2026-02-01 16:57:55', '2026-02-01 16:57:55');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_order_details`
--

CREATE TABLE `tbl_order_details` (
  `order_details_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_price` varchar(50) NOT NULL,
  `product_sales_quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_order_details`
--

INSERT INTO `tbl_order_details` (`order_details_id`, `order_id`, `product_id`, `product_name`, `product_price`, `product_sales_quantity`, `created_at`, `updated_at`) VALUES
(10, 9, 3, 'Máy PS4 màu đỏ', '5000000', 1, '2026-02-01 11:15:27', '2026-02-01 11:15:27'),
(11, 10, 1, 'Tay cầm chơi game PS4 màu đỏ', '60000', 1, '2026-02-01 11:16:23', '2026-02-01 11:16:23'),
(12, 10, 2, 'Tay cầm chơi game PS4 màu trắng', '500000', 1, '2026-02-01 11:16:23', '2026-02-01 11:16:23'),
(13, 10, 3, 'Máy PS4 màu đỏ', '5000000', 1, '2026-02-01 11:16:23', '2026-02-01 11:16:23'),
(14, 11, 18, 'Wireless Keyboard & Mouse', '990000', 1, '2026-02-01 16:55:19', '2026-02-01 16:55:19'),
(15, 11, 11, 'Wireless Headset (Tai nghe không dây)', '1890000', 1, '2026-02-01 16:55:19', '2026-02-01 16:55:19'),
(16, 11, 12, 'Starter Play Kit (Bộ khởi đầu)', '2290000', 1, '2026-02-01 16:55:19', '2026-02-01 16:55:19'),
(17, 11, 9, 'DualShock 4 White (Tay cầm trắng)', '600000', 1, '2026-02-01 16:55:19', '2026-02-01 16:55:19'),
(18, 11, 8, 'DualShock 4 Red (Tay cầm đỏ)', '600000', 1, '2026-02-01 16:55:19', '2026-02-01 16:55:19'),
(19, 12, 13, 'Console Dock Stand', '490000', 1, '2026-02-01 16:57:55', '2026-02-01 16:57:55'),
(20, 12, 12, 'Starter Play Kit (Bộ khởi đầu)', '2290000', 2, '2026-02-01 16:57:55', '2026-02-01 16:57:55');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_payment`
--

CREATE TABLE `tbl_payment` (
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `payment_method` varchar(255) NOT NULL,
  `payment_status` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_payment`
--

INSERT INTO `tbl_payment` (`payment_id`, `payment_method`, `payment_status`, `created_at`, `updated_at`) VALUES
(1, '1', 'Đang chờ xử lý', NULL, NULL),
(2, '1', 'Đang chờ xử lý', NULL, NULL),
(11, '1', 'Đã thanh toán', '2026-02-01 11:15:27', '2026-02-01 11:15:27'),
(12, '1', 'Đã thanh toán', '2026-02-01 11:16:23', '2026-02-01 11:16:23'),
(13, '2', '1', '2026-02-01 16:55:19', '2026-02-01 16:55:19'),
(14, '2', '0', '2026-02-01 16:57:55', '2026-02-01 16:57:55');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_product`
--

CREATE TABLE `tbl_product` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_slug` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) NOT NULL,
  `product_desc` text NOT NULL,
  `product_content` text NOT NULL,
  `product_price` varchar(255) NOT NULL,
  `product_image` varchar(255) NOT NULL,
  `product_status` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_product`
--

INSERT INTO `tbl_product` (`product_id`, `product_name`, `product_slug`, `category_id`, `brand_id`, `product_desc`, `product_content`, `product_price`, `product_image`, `product_status`, `created_at`, `updated_at`) VALUES
(1, 'Tay cầm chơi game PS4 màu đỏ', 'tay-cam-ps4', 3, 1, 'Tay cầm chơi game PS4 màu đỏ', 'Tay cầm chơi game PS4 màu đỏ', '60000', '1769970469_697f9b253a1a3.jpg', 0, NULL, NULL),
(2, 'Tay cầm chơi game PS4 màu trắng', 'tay-cam-choi-game-ps4-mau-trang', 3, 1, 'Tay cầm chơi game PS4 màu trắng', 'Tay cầm chơi game PS4 màu trắng', '500000', '1769970438_697f9b0681f13.jpg', 0, NULL, NULL),
(3, 'Máy PS4 màu đỏ', 'may-ps4-mau-do', 2, 1, 'Máy PS4 màu đỏ', 'Máy PS4 màu đỏ', '5000000', '1769970296_697f9a789bee6.jpg', 0, NULL, NULL),
(4, 'PS4 Pro Special Edition (Bản đặc biệt)', 'ps4-pro-special-edition', 2, 1, 'Máy PS4 Pro bản đặc biệt', 'Máy PS4 Pro bản đặc biệt, hiệu năng cao, phù hợp chơi game 4K.', '11990000', 'PS4 Pro Special Edition.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(5, 'PS4 Red Console (Máy PS4 màu đỏ)', 'ps4-red-console', 2, 1, 'Máy PS4 màu đỏ', 'Phiên bản PS4 màu đỏ nổi bật, dung lượng lớn.', '5000000', 'Máy PS4 màu đỏ.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(6, 'Xbox One X Console', 'xbox-one-x-console', 1, 2, 'Máy Xbox One X', 'Xbox One X hiệu năng mạnh, chơi game mượt.', '10990000', 'Xbox One X Console.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(7, 'Xbox One X Limited Edition', 'xbox-one-x-limited', 1, 2, 'Xbox One X bản giới hạn', 'Bản giới hạn thiết kế đẹp, sưu tầm.', '11990000', '471937-microsoft-xbox-one-x34.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(8, 'DualShock 4 Red (Tay cầm đỏ)', 'dualshock-4-red', 3, 1, 'Tay cầm PS4 màu đỏ', 'Tay cầm DualShock 4 màu đỏ chính hãng.', '600000', 'Tay cầm chơi game PS4 màu đỏ.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(9, 'DualShock 4 White (Tay cầm trắng)', 'dualshock-4-white', 3, 1, 'Tay cầm PS4 màu trắng', 'Tay cầm DualShock 4 màu trắng chính hãng.', '600000', 'Tay cầm chơi game PS4 màu trắng.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(10, 'Camouflage Wireless Controller', 'camouflage-wireless-controller', 3, 2, 'Tay cầm wireless camo', 'Tay cầm không dây họa tiết camo mạnh mẽ.', '690000', 'Camouflage Wireless Controller.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(11, 'Wireless Headset (Tai nghe không dây)', 'wireless-headset', 5, 5, 'Tai nghe không dây', 'Tai nghe gaming không dây, âm thanh rõ.', '1890000', 'WirelessHeadset.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(12, 'Starter Play Kit (Bộ khởi đầu)', 'starter-play-kit', 4, 3, 'Bộ phụ kiện chơi game', 'Gồm nhiều phụ kiện cơ bản cho người mới.', '2290000', 'Starter Play Kit.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(13, 'Console Dock Stand', 'console-dock-stand', 7, 3, 'Dock để máy console', 'Dock gọn gàng, giúp đặt máy chắc chắn.', '490000', 'Console Dock Stand.avif', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(16, 'Xbox One X Bundle (Combo)', 'xbox-one-x-bundle', 1, 2, 'Combo Xbox One X', 'Combo máy + tay cầm + phụ kiện cơ bản.', '13990000', 'Xbox_One_X_Screenshot_0573.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(17, 'Gaming Backpack (Balo gaming)', 'gaming-backpack', 4, 4, 'Balo gaming tiện dụng', 'Balo đựng máy và phụ kiện, nhiều ngăn.', '590000', '1769970275_697f9a635b4bb.jpg', 1, '2026-02-01 18:18:04', '2026-02-01 18:18:04'),
(18, 'Wireless Keyboard & Mouse', 'wireless-keyboard-mouse', 6, 4, 'Bàn phím chuột không dây', 'Bộ phím chuột không dây, gọn nhẹ.', '990000', 'Xbox_One_X_Screenshot_0573.jpg', 0, '2026-02-01 18:18:04', '2026-02-01 18:18:04');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_shipping`
--

CREATE TABLE `tbl_shipping` (
  `shipping_id` int(10) UNSIGNED NOT NULL,
  `shipping_name` varchar(255) NOT NULL,
  `shipping_address` varchar(255) NOT NULL,
  `shipping_phone` varchar(255) NOT NULL,
  `shipping_email` varchar(255) NOT NULL,
  `shipping_notes` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_shipping`
--

INSERT INTO `tbl_shipping` (`shipping_id`, `shipping_name`, `shipping_address`, `shipping_phone`, `shipping_email`, `shipping_notes`, `created_at`, `updated_at`) VALUES
(1, 'Hieu truong', '123/123 TPHCM', '0932023992', 'hieutruong@gmail.com', 'Đơn hàng giao trong ngày', NULL, NULL),
(2, 'Hieu truong', 'dasdas', '0932023992', 'hieutruong@gmail.com', 'dasdadas', NULL, NULL),
(7, 'nguyen van a', 'abcccccccccc', '0111111111111', '', 'note', NULL, NULL),
(8, 'nguyen van a', 'abcccccccccc', '0111111111111', '', 'noteeeeeeeeeeeeeeeee', NULL, NULL),
(9, 'nguyen van a', 'abcccccccccc', '0111111111111', '', 'aaaaaaaaaaaaaaaaaaaaaaaaaaa', '2026-02-01 16:55:19', '2026-02-01 16:55:19'),
(10, 'le van c', 'xyzzzzzzzzzzzzzzzzz', '02222222222', '', 'zcxc', '2026-02-01 16:57:55', '2026-02-01 16:57:55');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  ADD PRIMARY KEY (`brand_id`);

--
-- Indexes for table `tbl_category_product`
--
ALTER TABLE `tbl_category_product`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `tbl_customers`
--
ALTER TABLE `tbl_customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `tbl_news`
--
ALTER TABLE `tbl_news`
  ADD PRIMARY KEY (`news_id`);

--
-- Indexes for table `tbl_order`
--
ALTER TABLE `tbl_order`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `tbl_order_details`
--
ALTER TABLE `tbl_order_details`
  ADD PRIMARY KEY (`order_details_id`);

--
-- Indexes for table `tbl_payment`
--
ALTER TABLE `tbl_payment`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `tbl_product`
--
ALTER TABLE `tbl_product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `tbl_shipping`
--
ALTER TABLE `tbl_shipping`
  ADD PRIMARY KEY (`shipping_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `admin_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  MODIFY `brand_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_category_product`
--
ALTER TABLE `tbl_category_product`
  MODIFY `category_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_customers`
--
ALTER TABLE `tbl_customers`
  MODIFY `customer_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_news`
--
ALTER TABLE `tbl_news`
  MODIFY `news_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_order`
--
ALTER TABLE `tbl_order`
  MODIFY `order_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_order_details`
--
ALTER TABLE `tbl_order_details`
  MODIFY `order_details_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tbl_payment`
--
ALTER TABLE `tbl_payment`
  MODIFY `payment_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_product`
--
ALTER TABLE `tbl_product`
  MODIFY `product_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `tbl_shipping`
--
ALTER TABLE `tbl_shipping`
  MODIFY `shipping_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
