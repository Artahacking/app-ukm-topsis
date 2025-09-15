-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 12, 2025 at 04:07 PM
-- Server version: 8.0.30
-- PHP Version: 8.2.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_topsis`
--

-- --------------------------------------------------------

--
-- Table structure for table `alternatifs`
--

CREATE TABLE `alternatifs` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `alternatifs`
--

INSERT INTO `alternatifs` (`id`, `nama`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 'Majelis Permusyawaratan Mahasiswa (MPM)', NULL, '2025-06-14 22:11:26', '2025-06-14 22:11:26'),
(2, 'Dewan Perwakilan Mahasiswa  (DPM)', NULL, '2025-06-14 22:11:35', '2025-06-14 22:11:35'),
(3, 'Badan Eksekutif Mahasiswa (BEM)', NULL, '2025-06-14 22:11:43', '2025-06-14 22:11:43'),
(4, 'Kelompok Studi Mahasiswa Creative Minority  (KSMCM)', NULL, '2025-06-14 22:11:52', '2025-06-14 22:11:52'),
(5, 'Pramuka Racana Meurah Giri Ratu Nur Ilah', NULL, '2025-06-14 22:12:12', '2025-06-14 22:12:12'),
(6, 'Seni dan Budaya (SB)', NULL, '2025-06-14 22:12:21', '2025-06-14 22:12:21'),
(7, 'Forum Mahasiswa Bidikmisi /KIP Kuliah (Formadiksi)', NULL, '2025-06-14 22:12:27', '2025-06-14 22:12:27'),
(8, 'Pengembangan Tilawatil Qur’an (PTQ)', NULL, '2025-06-14 22:12:34', '2025-06-14 22:12:34'),
(9, 'Turtle Diving Club  (TDC)', NULL, '2025-06-14 22:12:40', '2025-06-14 22:12:40'),
(10, 'Pecinta Alam (UMPAL)', NULL, '2025-06-14 22:12:47', '2025-06-14 22:12:47'),
(11, 'Korps Sukarela Palang Merah Indonesia (KSR – PMI) Unit 04', NULL, '2025-06-14 22:12:54', '2025-06-14 22:12:54'),
(12, 'Search And Rescue (SAR)', NULL, '2025-06-14 22:13:04', '2025-06-14 22:13:04'),
(13, 'Resimen Mahasiswa (MENWA) Mahadasa Mahadasa Bataliyon VII Satria Pasee', NULL, '2025-06-14 22:13:15', '2025-06-14 22:13:15'),
(14, 'Lembaga  Dakwah Kampus (LDK) Al-Kautsar', NULL, '2025-06-14 22:13:22', '2025-06-14 22:13:22'),
(15, 'Sains, Riset Dan Robotika (SRR)', NULL, '2025-06-14 22:13:29', '2025-06-14 22:13:29'),
(16, 'Scenia Film', NULL, '2025-06-14 22:13:36', '2025-06-14 22:13:36'),
(17, 'Lingua Verse', NULL, '2025-06-14 22:13:43', '2025-06-14 22:13:43'),
(18, 'Olah Raga', NULL, '2025-06-14 22:13:49', '2025-06-14 22:13:49');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('356a192b7913b04c54574d18c28d46e6395428ab', 'i:2;', 1752335094),
('356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1752335094;', 1752335094),
('livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3', 'i:1;', 1752334014),
('livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3:timer', 'i:1752334014;', 1752334014),
('spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:91:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:9:\"view_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:13:\"view_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:11:\"create_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:11:\"update_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:11:\"delete_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:15:\"delete_any_role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:15:\"view_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:19:\"view_any_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:17:\"create_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:17:\"update_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:18:\"restore_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:22:\"restore_any_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:20:\"replicate_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:18:\"reorder_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:17:\"delete_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:21:\"delete_any_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:23:\"force_delete_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:27:\"force_delete_any_alternatif\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:13:\"view_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:17:\"view_any_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:15:\"create_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:15:\"update_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:16:\"restore_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:20:\"restore_any_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:18:\"replicate_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:16:\"reorder_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:15:\"delete_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:19:\"delete_any_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:21:\"force_delete_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:25:\"force_delete_any_kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:20:\"view_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:24:\"view_any_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:22:\"create_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:22:\"update_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:23:\"restore_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:27:\"restore_any_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:25:\"replicate_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:23:\"reorder_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:22:\"delete_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:26:\"delete_any_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:28:\"force_delete_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:32:\"force_delete_any_nilai::kriteria\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:13:\"view_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:17:\"view_any_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:15:\"create_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:15:\"update_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:16:\"restore_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:20:\"restore_any_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:18:\"replicate_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:16:\"reorder_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:15:\"delete_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:19:\"delete_any_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:52;a:4:{s:1:\"a\";i:53;s:1:\"b\";s:21:\"force_delete_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:53;a:4:{s:1:\"a\";i:54;s:1:\"b\";s:25:\"force_delete_any_proposal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:54;a:4:{s:1:\"a\";i:55;s:1:\"b\";s:9:\"view_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:55;a:4:{s:1:\"a\";i:56;s:1:\"b\";s:13:\"view_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:56;a:4:{s:1:\"a\";i:57;s:1:\"b\";s:11:\"create_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:57;a:4:{s:1:\"a\";i:58;s:1:\"b\";s:11:\"update_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:58;a:4:{s:1:\"a\";i:59;s:1:\"b\";s:12:\"restore_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:59;a:4:{s:1:\"a\";i:60;s:1:\"b\";s:16:\"restore_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:60;a:4:{s:1:\"a\";i:61;s:1:\"b\";s:14:\"replicate_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:61;a:4:{s:1:\"a\";i:62;s:1:\"b\";s:12:\"reorder_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:62;a:4:{s:1:\"a\";i:63;s:1:\"b\";s:11:\"delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:63;a:4:{s:1:\"a\";i:64;s:1:\"b\";s:15:\"delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:64;a:4:{s:1:\"a\";i:65;s:1:\"b\";s:17:\"force_delete_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:65;a:4:{s:1:\"a\";i:66;s:1:\"b\";s:21:\"force_delete_any_user\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:66;a:4:{s:1:\"a\";i:67;s:1:\"b\";s:22:\"page_PerhitunganTopsis\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:67;a:4:{s:1:\"a\";i:68;s:1:\"b\";s:12:\"view_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:68;a:4:{s:1:\"a\";i:69;s:1:\"b\";s:16:\"view_any_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:69;a:4:{s:1:\"a\";i:70;s:1:\"b\";s:14:\"create_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:70;a:4:{s:1:\"a\";i:71;s:1:\"b\";s:14:\"update_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:71;a:4:{s:1:\"a\";i:72;s:1:\"b\";s:15:\"restore_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:72;a:4:{s:1:\"a\";i:73;s:1:\"b\";s:19:\"restore_any_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:73;a:4:{s:1:\"a\";i:74;s:1:\"b\";s:17:\"replicate_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:74;a:4:{s:1:\"a\";i:75;s:1:\"b\";s:15:\"reorder_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:75;a:4:{s:1:\"a\";i:76;s:1:\"b\";s:14:\"delete_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:76;a:4:{s:1:\"a\";i:77;s:1:\"b\";s:18:\"delete_any_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:77;a:4:{s:1:\"a\";i:78;s:1:\"b\";s:20:\"force_delete_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:78;a:4:{s:1:\"a\";i:79;s:1:\"b\";s:24:\"force_delete_any_leaders\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:79;a:4:{s:1:\"a\";i:80;s:1:\"b\";s:8:\"view_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:80;a:4:{s:1:\"a\";i:81;s:1:\"b\";s:12:\"view_any_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:81;a:4:{s:1:\"a\";i:82;s:1:\"b\";s:10:\"create_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:82;a:4:{s:1:\"a\";i:83;s:1:\"b\";s:10:\"update_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:83;a:4:{s:1:\"a\";i:84;s:1:\"b\";s:11:\"restore_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:84;a:4:{s:1:\"a\";i:85;s:1:\"b\";s:15:\"restore_any_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:85;a:4:{s:1:\"a\";i:86;s:1:\"b\";s:13:\"replicate_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:86;a:4:{s:1:\"a\";i:87;s:1:\"b\";s:11:\"reorder_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:87;a:4:{s:1:\"a\";i:88;s:1:\"b\";s:10:\"delete_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:88;a:4:{s:1:\"a\";i:89;s:1:\"b\";s:14:\"delete_any_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:89;a:4:{s:1:\"a\";i:90;s:1:\"b\";s:16:\"force_delete_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:90;a:4:{s:1:\"a\";i:91;s:1:\"b\";s:20:\"force_delete_any_ukm\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}}s:5:\"roles\";a:2:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:11:\"super_admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:4:\"user\";s:1:\"c\";s:3:\"web\";}}}', 1752420963);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kriterias`
--

CREATE TABLE `kriterias` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `bobot` double NOT NULL,
  `tipe` enum('benefit','cost') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kriterias`
--

INSERT INTO `kriterias` (`id`, `nama`, `bobot`, `tipe`, `created_at`, `updated_at`) VALUES
(1, 'Keaktifan Anggota', 0.4, 'benefit', '2025-06-14 22:04:26', '2025-06-14 22:04:26'),
(2, 'Jumlah Prestasi', 0.3, 'benefit', '2025-06-14 22:06:59', '2025-06-14 22:06:59'),
(3, 'Kegiatan Tahunan', 0.3, 'cost', '2025-06-14 22:07:38', '2025-06-14 22:07:38');

-- --------------------------------------------------------

--
-- Table structure for table `leaders`
--

CREATE TABLE `leaders` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `jabatan` varchar(255) NOT NULL,
  `gambar` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_06_14_125736_create_kriterias_table', 2),
(5, '2025_06_14_130220_create_alternatifs_table', 2),
(6, '2025_06_14_130330_create_nilai_kriterias_table', 2),
(8, '2025_06_15_071841_create_proposals_table', 4),
(10, '2025_06_15_070942_create_permission_tables', 5),
(11, '2025_06_17_022621_add_keterangan_to_alternatifs_table', 6),
(12, '2025_07_12_134127_create_ukms_table', 7),
(13, '2025_07_12_142604_create_leaders_table', 8);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_kriterias`
--

CREATE TABLE `nilai_kriterias` (
  `id` bigint UNSIGNED NOT NULL,
  `alternatif_id` bigint UNSIGNED NOT NULL,
  `kriteria_id` bigint UNSIGNED NOT NULL,
  `nilai` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `nilai_kriterias`
--

INSERT INTO `nilai_kriterias` (`id`, `alternatif_id`, `kriteria_id`, `nilai`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 9, '2025-06-14 22:11:26', '2025-06-14 22:11:26'),
(2, 1, 2, 15, '2025-06-15 22:11:26', '2025-06-15 22:11:26'),
(3, 1, 3, 17, '2025-06-16 22:11:26', '2025-06-16 22:11:26'),
(4, 2, 1, 8, '2025-06-17 22:11:26', '2025-06-17 22:11:26'),
(5, 2, 2, 7, '2025-06-18 22:11:26', '2025-06-18 22:11:26'),
(6, 2, 3, 17, '2025-06-19 22:11:26', '2025-06-19 22:11:26'),
(7, 3, 1, 9, '2025-06-20 22:11:26', '2025-06-20 22:11:26'),
(8, 3, 2, 10, '2025-06-21 22:11:26', '2025-06-21 22:11:26'),
(9, 3, 3, 11, '2025-06-22 22:11:26', '2025-06-22 22:11:26'),
(10, 4, 1, 15, '2025-06-23 22:11:26', '2025-06-23 22:11:26'),
(11, 4, 2, 11, '2025-06-24 22:11:26', '2025-06-24 22:11:26'),
(12, 4, 3, 9, '2025-06-25 22:11:26', '2025-06-25 22:11:26'),
(13, 5, 1, 17, '2025-06-26 22:11:26', '2025-06-26 22:11:26'),
(14, 5, 2, 11, '2025-06-27 22:11:26', '2025-06-27 22:11:26'),
(15, 5, 3, 8, '2025-06-28 22:11:26', '2025-06-28 22:11:26'),
(16, 6, 1, 9, '2025-06-29 22:11:26', '2025-06-29 22:11:26'),
(17, 6, 2, 14, '2025-06-30 22:11:26', '2025-06-30 22:11:26'),
(18, 6, 3, 14, '2025-07-01 22:11:26', '2025-07-01 22:11:26'),
(19, 7, 1, 13, '2025-07-02 22:11:26', '2025-07-02 22:11:26'),
(20, 7, 2, 20, '2025-07-03 22:11:26', '2025-07-03 22:11:26'),
(21, 7, 3, 10, '2025-07-04 22:11:26', '2025-07-04 22:11:26'),
(22, 8, 1, 9, '2025-07-05 22:11:26', '2025-07-05 22:11:26'),
(23, 8, 2, 11, '2025-07-06 22:11:26', '2025-07-06 22:11:26'),
(24, 8, 3, 17, '2025-07-07 22:11:26', '2025-07-07 22:11:26'),
(25, 9, 1, 14, '2025-07-08 22:11:26', '2025-07-08 22:11:26'),
(26, 9, 2, 20, '2025-07-09 22:11:26', '2025-07-09 22:11:26'),
(27, 9, 3, 15, '2025-07-10 22:11:26', '2025-07-10 22:11:26'),
(28, 10, 1, 15, '2025-07-11 22:11:26', '2025-07-11 22:11:26'),
(29, 10, 2, 18, '2025-07-12 22:11:26', '2025-07-12 22:11:26'),
(30, 10, 3, 18, '2025-07-13 22:11:26', '2025-07-13 22:11:26'),
(31, 11, 1, 8, '2025-07-14 22:11:26', '2025-07-14 22:11:26'),
(32, 11, 2, 16, '2025-07-15 22:11:26', '2025-07-15 22:11:26'),
(33, 11, 3, 7, '2025-07-16 22:11:26', '2025-07-16 22:11:26'),
(34, 12, 1, 19, '2025-07-17 22:11:26', '2025-07-17 22:11:26'),
(35, 12, 2, 15, '2025-07-18 22:11:26', '2025-07-18 22:11:26'),
(36, 12, 3, 17, '2025-07-19 22:11:26', '2025-07-19 22:11:26'),
(37, 13, 1, 20, '2025-07-20 22:11:26', '2025-07-20 22:11:26'),
(38, 13, 2, 14, '2025-07-21 22:11:26', '2025-07-21 22:11:26'),
(39, 13, 3, 13, '2025-07-22 22:11:26', '2025-07-22 22:11:26'),
(40, 14, 1, 18, '2025-07-23 22:11:26', '2025-07-23 22:11:26'),
(41, 14, 2, 9, '2025-07-24 22:11:26', '2025-07-24 22:11:26'),
(42, 14, 3, 18, '2025-07-25 22:11:26', '2025-07-25 22:11:26'),
(43, 15, 1, 18, '2025-07-26 22:11:26', '2025-07-26 22:11:26'),
(44, 15, 2, 10, '2025-07-27 22:11:26', '2025-07-27 22:11:26'),
(45, 15, 3, 11, '2025-07-28 22:11:26', '2025-07-28 22:11:26'),
(46, 16, 1, 9, '2025-07-29 22:11:26', '2025-07-29 22:11:26'),
(47, 16, 2, 12, '2025-07-30 22:11:26', '2025-07-30 22:11:26'),
(48, 16, 3, 11, '2025-07-31 22:11:26', '2025-07-31 22:11:26'),
(49, 17, 1, 9, '2025-08-01 22:11:26', '2025-08-01 22:11:26'),
(50, 17, 2, 20, '2025-08-02 22:11:26', '2025-08-02 22:11:26'),
(51, 17, 3, 7, '2025-08-03 22:11:26', '2025-08-03 22:11:26'),
(52, 18, 1, 15, '2025-08-04 22:11:26', '2025-08-04 22:11:26'),
(53, 18, 2, 11, '2025-08-05 22:11:26', '2025-08-05 22:11:26'),
(54, 18, 3, 16, '2025-08-06 22:11:26', '2025-08-06 22:11:26');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'view_role', 'web', '2025-06-15 01:53:54', '2025-06-15 01:53:54'),
(2, 'view_any_role', 'web', '2025-06-15 01:53:54', '2025-06-15 01:53:54'),
(3, 'create_role', 'web', '2025-06-15 01:53:54', '2025-06-15 01:53:54'),
(4, 'update_role', 'web', '2025-06-15 01:53:54', '2025-06-15 01:53:54'),
(5, 'delete_role', 'web', '2025-06-15 01:53:54', '2025-06-15 01:53:54'),
(6, 'delete_any_role', 'web', '2025-06-15 01:53:54', '2025-06-15 01:53:54'),
(7, 'view_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(8, 'view_any_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(9, 'create_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(10, 'update_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(11, 'restore_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(12, 'restore_any_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(13, 'replicate_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(14, 'reorder_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(15, 'delete_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(16, 'delete_any_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(17, 'force_delete_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(18, 'force_delete_any_alternatif', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(19, 'view_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(20, 'view_any_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(21, 'create_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(22, 'update_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(23, 'restore_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(24, 'restore_any_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(25, 'replicate_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(26, 'reorder_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(27, 'delete_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(28, 'delete_any_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(29, 'force_delete_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(30, 'force_delete_any_kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(31, 'view_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(32, 'view_any_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(33, 'create_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(34, 'update_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(35, 'restore_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(36, 'restore_any_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(37, 'replicate_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(38, 'reorder_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(39, 'delete_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(40, 'delete_any_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(41, 'force_delete_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(42, 'force_delete_any_nilai::kriteria', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(43, 'view_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(44, 'view_any_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(45, 'create_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(46, 'update_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(47, 'restore_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(48, 'restore_any_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(49, 'replicate_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(50, 'reorder_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(51, 'delete_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(52, 'delete_any_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(53, 'force_delete_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(54, 'force_delete_any_proposal', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(55, 'view_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(56, 'view_any_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(57, 'create_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(58, 'update_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(59, 'restore_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(60, 'restore_any_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(61, 'replicate_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(62, 'reorder_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(63, 'delete_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(64, 'delete_any_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(65, 'force_delete_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(66, 'force_delete_any_user', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(67, 'page_PerhitunganTopsis', 'web', '2025-06-15 01:54:14', '2025-06-15 01:54:14'),
(68, 'view_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(69, 'view_any_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(70, 'create_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(71, 'update_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(72, 'restore_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(73, 'restore_any_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(74, 'replicate_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(75, 'reorder_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(76, 'delete_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(77, 'delete_any_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(78, 'force_delete_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(79, 'force_delete_any_leaders', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(80, 'view_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(81, 'view_any_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(82, 'create_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(83, 'update_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(84, 'restore_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(85, 'restore_any_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(86, 'replicate_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(87, 'reorder_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(88, 'delete_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(89, 'delete_any_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(90, 'force_delete_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03'),
(91, 'force_delete_any_ukm', 'web', '2025-07-12 08:36:03', '2025-07-12 08:36:03');

-- --------------------------------------------------------

--
-- Table structure for table `proposals`
--

CREATE TABLE `proposals` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text,
  `file_proposal` varchar(255) NOT NULL,
  `status` enum('pending','disetujui','ditolak') NOT NULL DEFAULT 'pending',
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `proposals`
--

INSERT INTO `proposals` (`id`, `user_id`, `judul`, `deskripsi`, `file_proposal`, `status`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 2, 'test', 'test', 'proposals/0008_WEB PROGRAMMING III.docx - Google Dokumen.pdf', 'ditolak', 'kurang bagus', '2025-06-15 00:51:04', '2025-06-15 01:08:27'),
(2, 2, 'test1', 'test2', 'proposals/694_APLIKASI BASIS DATA.docx - Google Dokumen.pdf', 'disetujui', 'bagus', '2025-06-15 01:15:07', '2025-06-15 01:15:49');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'web', '2025-06-15 01:53:54', '2025-06-15 01:53:54'),
(2, 'user', 'web', '2025-06-15 02:29:41', '2025-06-15 02:29:41');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(55, 1),
(56, 1),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1),
(77, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(85, 1),
(86, 1),
(87, 1),
(88, 1),
(89, 1),
(90, 1),
(91, 1),
(43, 2),
(44, 2),
(45, 2),
(46, 2),
(47, 2),
(48, 2),
(49, 2),
(50, 2),
(51, 2),
(52, 2),
(53, 2),
(54, 2);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `payload` longtext NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('46ror44lPlJrnKktxiojuNmBVgDE4lOseZHWQ1Fa', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo3OntzOjY6Il90b2tlbiI7czo0MDoicm9GSFJSUFJCUjdUWVJ1T0F6dXlHVDdicG9seWtBWnlRMUpoclBtVyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6MzoidXJsIjthOjA6e31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjYwOiIkMnkkMTIkOEdzOFVrM3dBelM4cjlkLk1ma1hEdW1jeEZmNXNKOVJQT2FqdXl5eUtjVUpRU3hubTFoLzYiO3M6ODoiZmlsYW1lbnQiO2E6MDp7fX0=', 1752336124),
('N58eeRgCr7cxVZqImynX74pJ0b7PSSIt3Ke3HXVk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjNZRXJmQ0VaNmF0S0U0alVScUhxVGVOd3lxTmdPWmc1VG1BOXowQyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fX0=', 1752332385),
('uOjgZhivRbW90yd8SwL1o4HE7mvaPqrR9zcQL1nL', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo3OntzOjY6Il90b2tlbiI7czo0MDoiYXRITm4yOUdSMWxMZUUxc2ZHSHdQRjVBVmxrdGJtUVo0ZXVxemxITSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi91a21zIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MDp7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjA6IiQyeSQxMiQ4R3M4VWszd0F6UzhyOWQuTWZrWER1bWN4RmY1c0o5UlBPYWp1eXl5S2NVSlFTeG5tMWgvNiI7czo4OiJmaWxhbWVudCI7YTowOnt9fQ==', 1752330091);

-- --------------------------------------------------------

--
-- Table structure for table `ukms`
--

CREATE TABLE `ukms` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_ukm` varchar(255) NOT NULL,
  `deskripsi` text,
  `gambar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `ukms`
--

INSERT INTO `ukms` (`id`, `nama_ukm`, `deskripsi`, `gambar`, `created_at`, `updated_at`) VALUES
(2, 'Resimen Mahasiswa (MENWA) Mahadasa Mahadasa Bataliyon VII Satria Pasee unimal', 'Resimen Mahasiswa (Menwa) Mahadasa Batalyon VII Satria Pasee Universitas Malikussaleh (Unimal) adalah unit kegiatan mahasiswa yang berfokus pada pembinaan disiplin, kepemimpinan, dan keterampilan dasar kemiliteran di kalangan mahasiswa Unimal. Menwa ini merupakan bagian dari komponen cadangan pertahanan negara dan berperan dalam mewujudkan Sistem Pertahanan dan Keamanan Rakyat Semesta (Sishankamrata). ', '01JZZMZ2ZF7NFHK8NX02ZPD0Y6.jpeg', '2025-07-12 06:59:04', '2025-07-12 08:44:52'),
(3, 'Pramuka Racana Meurah Giri Ratu Nur Ilah', 'Pramuka Racana Meurah Giri – Ratu Nur Ilah adalah salah satu unit kegiatan mahasiswa (UKM) di Universitas Malikussaleh (Unimal) yang bergerak di bidang kepramukaan. Racana ini merupakan wadah bagi mahasiswa Unimal yang ingin mengembangkan diri melalui kegiatan kepramukaan. ', '01JZZMXD3NW9F5HBYY44W7APZN.jpeg', '2025-07-12 08:37:40', '2025-07-12 08:43:57');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@admin.com', NULL, '$2y$12$8Gs8Uk3wAzS8r9d.MfkXDumcxFf5sJ9RPOajuyyyKcUJQSxnm1h/6', NULL, '2025-06-14 04:17:35', '2025-06-14 04:17:35'),
(2, 'User', 'user@user.com', NULL, '$2y$12$M8gkwoNfr2Wwh.u1qWY0EuyAPJY5SETnOHcA.jeH1T5HNRE4szHkq', NULL, '2025-06-14 06:15:15', '2025-06-15 02:30:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alternatifs`
--
ALTER TABLE `alternatifs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kriterias`
--
ALTER TABLE `kriterias`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leaders`
--
ALTER TABLE `leaders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `nilai_kriterias`
--
ALTER TABLE `nilai_kriterias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nilai_kriterias_alternatif_id_kriteria_id_unique` (`alternatif_id`,`kriteria_id`),
  ADD KEY `nilai_kriterias_kriteria_id_foreign` (`kriteria_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `proposals`
--
ALTER TABLE `proposals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `proposals_user_id_foreign` (`user_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `ukms`
--
ALTER TABLE `ukms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alternatifs`
--
ALTER TABLE `alternatifs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kriterias`
--
ALTER TABLE `kriterias`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `leaders`
--
ALTER TABLE `leaders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `nilai_kriterias`
--
ALTER TABLE `nilai_kriterias`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `proposals`
--
ALTER TABLE `proposals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ukms`
--
ALTER TABLE `ukms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `nilai_kriterias`
--
ALTER TABLE `nilai_kriterias`
  ADD CONSTRAINT `nilai_kriterias_alternatif_id_foreign` FOREIGN KEY (`alternatif_id`) REFERENCES `alternatifs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `nilai_kriterias_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriterias` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `proposals`
--
ALTER TABLE `proposals`
  ADD CONSTRAINT `proposals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
