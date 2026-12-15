-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 15 Des 2026 pada 06.08
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fibertrack`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `areas`
--

CREATE TABLE `areas` (
  `id` bigint(20) NOT NULL,
  `tenant_id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `areas`
--

INSERT INTO `areas` (`id`, `tenant_id`, `name`, `description`) VALUES
(1, 1, 'Surabaya Pusat', 'Area pusat bisnis dan komersial Surabaya'),
(2, 1, 'Surabaya Timur', 'Area perumahan dan kampus Surabaya Timur'),
(3, 2, 'Sidoarjo Utara', 'Area industri dan perumahan Waru - Gedangan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) NOT NULL,
  `tenant_id` bigint(20) NOT NULL,
  `area_id` bigint(20) DEFAULT NULL,
  `odp_id` bigint(20) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `customers`
--

INSERT INTO `customers` (`id`, `tenant_id`, `area_id`, `odp_id`, `name`, `address`, `phone`) VALUES
(1, 1, 1, 1, 'PT Megah Informatika', 'Jl. Pemuda No. 45, Surabaya', '081211112222'),
(2, 1, 1, 2, 'Cafe Kopi Senja', 'Jl. Basuki Rahmat No. 12, Surabaya', '081233334444'),
(3, 1, 2, 3, 'Bapak Hendra Setiawan', 'Perumahan Galaxy Bumi Permai F-15, Surabaya', '081255556666'),
(4, 2, 3, 4, 'CV Maju Jaya Logistik', 'Jl. Raya Waru No. 88, Sidoarjo', '081277778888');

-- --------------------------------------------------------

--
-- Struktur dari tabel `issue_types`
--

CREATE TABLE `issue_types` (
  `id` bigint(20) NOT NULL,
  `tenant_id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `issue_types`
--

INSERT INTO `issue_types` (`id`, `tenant_id`, `name`) VALUES
(1, 1, 'Kabel Putus / LOS'),
(2, 1, 'Redaman Tinggi'),
(3, 1, 'Modem / ONT Rusak'),
(4, 2, 'Kabel Putus / LOS'),
(5, 2, 'Koneksi Lambat');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `ticket_id` bigint(20) DEFAULT NULL,
  `message` varchar(255) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `message`, `is_read`, `created_at`) VALUES
(2, 2, 107, 'Tiket TKT-20261118-0107 telah selesai dikerjakan (resolved)', 1, '2026-11-23 17:00:39'),
(3, 6, 109, 'Tiket baru TKT-20261119-0001 telah diteruskan ke vendor Anda', 0, '2026-11-28 15:02:44'),
(4, 4, 101, 'Tiket baru TKT-20261118-0101 telah diteruskan ke vendor Anda', 0, '2026-11-28 15:03:15');

-- --------------------------------------------------------

--
-- Struktur dari tabel `odps`
--

CREATE TABLE `odps` (
  `id` bigint(20) NOT NULL,
  `tenant_id` bigint(20) NOT NULL,
  `area_id` bigint(20) NOT NULL,
  `code` varchar(50) NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `odps`
--

INSERT INTO `odps` (`id`, `tenant_id`, `area_id`, `code`, `latitude`, `longitude`) VALUES
(1, 1, 1, 'ODP-SBP-01', -7.2625000, 112.7483000),
(2, 1, 1, 'ODP-SBP-02', -7.2650000, 112.7510000),
(3, 1, 2, 'ODP-SBT-01', -7.2800000, 112.7850000),
(4, 2, 3, 'ODP-SDU-01', -7.3600000, 112.7300000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `priorities`
--

CREATE TABLE `priorities` (
  `id` bigint(20) NOT NULL,
  `tenant_id` bigint(20) NOT NULL,
  `name` varchar(50) NOT NULL,
  `sla_hours` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `priorities`
--

INSERT INTO `priorities` (`id`, `tenant_id`, `name`, `sla_hours`) VALUES
(1, 1, 'Kritis', 4),
(2, 1, 'Tinggi', 8),
(3, 1, 'Sedang', 24),
(4, 1, 'Rendah', 48),
(5, 2, 'Kritis', 4),
(6, 2, 'Tinggi', 12),
(7, 2, 'Normal', 24);

-- --------------------------------------------------------

--
-- Struktur dari tabel `schema_migrations`
--

CREATE TABLE `schema_migrations` (
  `id` int(11) NOT NULL,
  `migration_name` varchar(255) NOT NULL,
  `executed_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `schema_migrations`
--

INSERT INTO `schema_migrations` (`id`, `migration_name`, `executed_at`) VALUES
(1, '001_create_core_tables.sql', '2026-11-08 21:27:11'),
(2, '002_create_master_tables.sql', '2026-11-08 21:27:44'),
(3, '003_create_ticket_tables.sql', '2026-11-08 21:28:18');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tenants`
--

CREATE TABLE `tenants` (
  `id` bigint(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `code` varchar(30) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tenants`
--

INSERT INTO `tenants` (`id`, `name`, `code`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Nusa Fiber Prima', 'NUSA', 'active', '2026-11-08 21:29:33', NULL),
(2, 'Lintas Data Nusantara', 'LDN', 'active', '2026-11-08 21:29:33', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tenant_vendors`
--

CREATE TABLE `tenant_vendors` (
  `id` bigint(20) NOT NULL,
  `tenant_id` bigint(20) NOT NULL,
  `vendor_id` bigint(20) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tenant_vendors`
--

INSERT INTO `tenant_vendors` (`id`, `tenant_id`, `vendor_id`, `status`, `created_at`) VALUES
(1, 1, 1, 'active', '2026-11-08 21:29:33'),
(2, 1, 2, 'active', '2026-11-08 21:29:33'),
(3, 2, 2, 'active', '2026-11-08 21:29:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint(20) NOT NULL,
  `tenant_id` bigint(20) NOT NULL,
  `ticket_no` varchar(30) NOT NULL,
  `customer_id` bigint(20) NOT NULL,
  `area_id` bigint(20) NOT NULL,
  `odp_id` bigint(20) DEFAULT NULL,
  `issue_type_id` bigint(20) NOT NULL,
  `priority_id` bigint(20) NOT NULL,
  `vendor_id` bigint(20) DEFAULT NULL,
  `technician_id` bigint(20) DEFAULT NULL,
  `created_by` bigint(20) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'new',
  `description` text DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `sla_due_at` datetime NOT NULL,
  `resolved_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tickets`
--

INSERT INTO `tickets` (`id`, `tenant_id`, `ticket_no`, `customer_id`, `area_id`, `odp_id`, `issue_type_id`, `priority_id`, `vendor_id`, `technician_id`, `created_by`, `status`, `description`, `latitude`, `longitude`, `sla_due_at`, `resolved_at`, `created_at`, `updated_at`) VALUES
(2, 1, 'TKT-20261112-0001', 1, 1, 1, 1, 1, NULL, NULL, 2, 'new', 'Deskripsi berhasil diperbarui oleh admin tenant', NULL, NULL, '2026-11-12 15:57:39', NULL, '2026-11-12 11:57:39', '2026-11-13 11:53:02'),
(3, 1, 'TKT-20261113-0001', 1, 1, 1, 1, 1, NULL, NULL, 2, 'new', 'Test tiket dengan spoofed tenant_id di request body', NULL, NULL, '2026-11-13 15:53:30', NULL, '2026-11-13 11:53:30', NULL),
(4, 1, 'TKT-20261113-0002', 1, 1, 1, 1, 1, NULL, NULL, 2, 'new', 'Test forward tiket ke vendor dalam transaksi', NULL, NULL, '2026-11-13 18:49:06', NULL, '2026-11-13 14:49:06', NULL),
(5, 1, 'TKT-20261113-0003', 1, 1, 1, 1, 1, 1, NULL, 2, 'forwarded', 'Test forward tiket ke vendor dalam transaksi', NULL, NULL, '2026-11-13 18:49:51', NULL, '2026-11-13 14:49:51', '2026-11-13 14:49:51'),
(6, 1, 'TKT-20261113-0004', 1, 1, NULL, 1, 1, 1, 5, 2, 'assigned', 'Test assign tiket ke teknisi dalam transaksi', NULL, NULL, '2026-11-13 18:50:55', NULL, '2026-11-13 14:50:55', '2026-11-13 14:50:55'),
(7, 1, 'TKT-20261113-0005', 1, 1, NULL, 1, 1, 1, 5, 2, 'resolved', 'Test update status oleh teknisi', NULL, NULL, '2026-11-13 18:52:09', '2026-11-13 14:52:09', '2026-11-13 14:52:09', '2026-11-13 14:52:09'),
(8, 1, 'TKT-20261113-0006', 1, 1, NULL, 1, 1, 1, 5, 2, 'assigned', 'Test isolasi workflow 2, 4, 6, 7', NULL, NULL, '2026-11-13 18:52:36', NULL, '2026-11-13 14:52:36', '2026-11-13 14:52:36'),
(101, 1, 'TKT-20261118-0101', 1, 1, 1, 1, 1, 1, NULL, 2, 'forwarded', 'Kabel dropcore putus tertimpa dahan pohon di depan kantor', -7.2625000, 112.7483000, '2026-11-18 21:19:47', NULL, '2026-11-18 17:19:47', '2026-11-28 15:03:15'),
(102, 1, 'TKT-20261118-0102', 2, 1, 2, 2, 2, 1, NULL, 2, 'forwarded', 'Redaman optik naik drastis menjadi -29 dBm, koneksi sering putus-nyambung', -7.2650000, 112.7510000, '2026-11-18 19:19:47', NULL, '2026-11-18 11:19:47', NULL),
(103, 1, 'TKT-20261118-0103', 1, 1, 1, 3, 2, 1, 5, 2, 'assigned', 'Perangkat ONT mati total setelah tersambar petir semalam', -7.2625000, 112.7483000, '2026-11-18 16:19:47', NULL, '2026-11-18 08:19:47', NULL),
(104, 1, 'TKT-20261118-0104', 3, 2, 3, 1, 1, 1, 5, 2, 'in_progress', 'Indikator LOS merah berkedip sejak pagi, pelanggan butuh penanganan segera', -7.2800000, 112.7850000, '2026-11-18 19:04:47', NULL, '2026-11-18 15:19:47', NULL),
(105, 1, 'TKT-20261118-0105', 2, 1, 2, 2, 2, 1, 5, 2, 'resolved', 'Splicing ulang konektor pigtail di OTB pelanggan', -7.2650000, 112.7510000, '2026-11-18 14:19:47', '2026-11-18 12:19:47', '2026-11-18 06:19:47', NULL),
(106, 1, 'TKT-20261118-0106', 3, 2, 3, 1, 2, 2, 7, 2, 'resolved', 'Penarikan kabel baru melintasi jalan raya utama memerlukan izin dinas', -7.2800000, 112.7850000, '2026-11-18 02:19:47', '2026-11-18 16:19:47', '2026-11-17 18:19:47', NULL),
(107, 1, 'TKT-20261118-0107', 3, 2, 3, 2, 3, 2, 7, 2, 'resolved', 'Pengecekan redaman tinggi sepanjang 500 meter segmen Galaxy', -7.2800000, 112.7850000, '2026-11-19 12:19:47', '2026-11-23 17:00:39', '2026-11-18 12:19:47', '2026-11-23 17:00:39'),
(108, 2, 'TKT-20261118-0108', 4, 3, 4, 4, 6, 2, NULL, 3, 'new', 'Laporan gangguan kabel putus di kawasan industri Waru', -7.3600000, 112.7300000, '2026-11-19 04:19:47', NULL, '2026-11-18 16:19:47', NULL),
(109, 1, 'TKT-20261119-0001', 1, 1, NULL, 1, 1, 2, NULL, 2, 'forwarded', 'Tiket uji isolasi parameter tenant_id spoofing', NULL, NULL, '2026-11-19 19:20:02', NULL, '2026-11-19 15:20:02', '2026-11-28 15:02:44'),
(110, 1, 'TKT-20261129-0001', 1, 1, 1, 1, 1, NULL, NULL, 2, 'new', 'Tiket uji isolasi parameter tenant_id spoofing — body berisi tenant_id palsu', NULL, NULL, '2026-11-29 23:04:18', NULL, '2026-11-29 19:04:18', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `ticket_histories`
--

CREATE TABLE `ticket_histories` (
  `id` bigint(20) NOT NULL,
  `ticket_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `from_status` varchar(20) DEFAULT NULL,
  `to_status` varchar(20) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `ticket_histories`
--

INSERT INTO `ticket_histories` (`id`, `ticket_id`, `user_id`, `from_status`, `to_status`, `note`, `created_at`) VALUES
(2, 2, 2, NULL, 'new', 'Tiket dibuat', '2026-11-12 11:57:39'),
(3, 3, 2, NULL, 'new', 'Tiket dibuat', '2026-11-13 11:53:30'),
(4, 4, 2, NULL, 'new', 'Tiket dibuat', '2026-11-13 14:49:06'),
(5, 5, 2, NULL, 'new', 'Tiket dibuat', '2026-11-13 14:49:51'),
(6, 5, 2, 'new', 'forwarded', 'Tiket diteruskan ke PT Mitra Solusi Optik', '2026-11-13 14:49:51'),
(7, 6, 2, NULL, 'new', 'Tiket dibuat', '2026-11-13 14:50:55'),
(8, 6, 2, 'new', 'forwarded', 'Tiket diteruskan ke PT Mitra Solusi Optik', '2026-11-13 14:50:55'),
(9, 6, 4, 'forwarded', 'assigned', 'Tiket ditugaskan ke Teknisi Doni MSO', '2026-11-13 14:50:55'),
(10, 7, 2, NULL, 'new', 'Tiket dibuat', '2026-11-13 14:52:09'),
(11, 7, 2, 'new', 'forwarded', 'Tiket diteruskan ke PT Mitra Solusi Optik', '2026-11-13 14:52:09'),
(12, 7, 4, 'forwarded', 'assigned', 'Tiket ditugaskan ke Teknisi Doni MSO', '2026-11-13 14:52:09'),
(13, 7, 5, 'assigned', 'in_progress', 'Tiket mulai dikerjakan', '2026-11-13 14:52:09'),
(14, 7, 5, 'in_progress', 'resolved', 'Kabel fiber telah disambung ulang dengan rapi dan redaman normal kembali.', '2026-11-13 14:52:09'),
(15, 8, 2, NULL, 'new', 'Tiket dibuat', '2026-11-13 14:52:36'),
(16, 8, 2, 'new', 'forwarded', 'Tiket diteruskan ke PT Mitra Solusi Optik', '2026-11-13 14:52:36'),
(17, 8, 4, 'forwarded', 'assigned', 'Tiket ditugaskan ke Teknisi Doni MSO', '2026-11-13 14:52:36'),
(101, 101, 2, NULL, 'new', 'Tiket dibuat', '2026-11-18 17:19:47'),
(102, 102, 2, NULL, 'new', 'Tiket dibuat', '2026-11-18 11:19:47'),
(103, 102, 2, 'new', 'forwarded', 'Tiket diteruskan ke PT Mitra Solusi Optik', '2026-11-18 12:19:47'),
(104, 103, 2, 'new', 'forwarded', 'Tiket diteruskan ke PT Mitra Solusi Optik', '2026-11-18 09:19:47'),
(105, 103, 4, 'forwarded', 'assigned', 'Tiket ditugaskan ke Teknisi Doni MSO', '2026-11-18 10:19:47'),
(106, 104, 5, 'assigned', 'in_progress', 'Teknisi tiba di lokasi pelanggan', '2026-11-18 16:19:47'),
(107, 105, 5, 'in_progress', 'resolved', 'Penyambungan kabel selesai, redaman -18 dBm', '2026-11-18 12:19:47'),
(108, 106, 7, 'in_progress', 'resolved', 'Pekerjaan selesai setelah penarikan kabel pengganti', '2026-11-18 16:19:47'),
(109, 109, 2, NULL, 'new', 'Tiket dibuat', '2026-11-19 15:20:02'),
(110, 107, 7, 'in_progress', 'resolved', 'test doang', '2026-11-23 17:00:39'),
(111, 109, 2, 'new', 'forwarded', 'Tiket diteruskan ke PT Cepat Tanggap Jaringan', '2026-11-28 15:02:44'),
(112, 101, 2, 'new', 'forwarded', 'Tiket diteruskan ke PT Mitra Solusi Optik', '2026-11-28 15:03:15'),
(113, 110, 2, NULL, 'new', 'Tiket dibuat', '2026-11-29 19:04:18');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ticket_photos`
--

CREATE TABLE `ticket_photos` (
  `id` bigint(20) NOT NULL,
  `ticket_id` bigint(20) NOT NULL,
  `uploaded_by` bigint(20) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `ticket_photos`
--

INSERT INTO `ticket_photos` (`id`, `ticket_id`, `uploaded_by`, `file_path`, `caption`, `created_at`) VALUES
(3, 104, 5, 'e130c0c9-1151-4b2e-8fc5-c794d82b4df5.png', NULL, '2026-11-23 18:04:19'),
(4, 104, 4, 'd8950060-57a8-421c-b35f-ab2306c99919.png', 'tes', '2026-11-23 18:07:35'),
(5, 104, 5, 'ba557f0b-ad22-4ca1-8fa6-33d00ccaf9bf.png', 'pengecekan redaman ulang', '2026-11-23 18:26:58'),
(6, 103, 5, '07105b84-94ad-4d1a-a025-e5080154144c.png', 'test doang', '2026-11-25 21:43:03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `tenant_id` bigint(20) DEFAULT NULL,
  `vendor_id` bigint(20) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `role` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `tenant_id`, `vendor_id`, `name`, `email`, `password_hash`, `phone`, `role`, `is_active`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, 'Super Admin', 'superadmin@fibertrack.id', '$2b$10$p1cLxEH6xKBnNgLYzuoFV.lfEVQ.Vga3weqQqt4Th87ho9QQ8sFOG', '0811111111', 'super_admin', 1, '2026-11-08 21:29:33', '2026-11-18 18:19:47'),
(2, 1, NULL, 'Admin Nusa Fiber', 'admin.nusa@fibertrack.id', '$2b$10$p1cLxEH6xKBnNgLYzuoFV.lfEVQ.Vga3weqQqt4Th87ho9QQ8sFOG', '0822222222', 'tenant_admin', 1, '2026-11-08 21:29:33', '2026-11-18 18:19:47'),
(3, 2, NULL, 'Admin Lintas Data', 'admin.ldn@fibertrack.id', '$2b$10$p1cLxEH6xKBnNgLYzuoFV.lfEVQ.Vga3weqQqt4Th87ho9QQ8sFOG', '0833333333', 'tenant_admin', 1, '2026-11-08 21:29:33', '2026-11-18 18:19:47'),
(4, NULL, 1, 'Vendor Admin MSO', 'vendor.mso@fibertrack.id', '$2b$10$p1cLxEH6xKBnNgLYzuoFV.lfEVQ.Vga3weqQqt4Th87ho9QQ8sFOG', '0844444444', 'vendor_admin', 1, '2026-11-08 21:29:33', '2026-11-18 18:19:47'),
(5, NULL, 1, 'Teknisi Doni MSO', 'teknisi.doni@fibertrack.id', '$2b$10$p1cLxEH6xKBnNgLYzuoFV.lfEVQ.Vga3weqQqt4Th87ho9QQ8sFOG', '0855555555', 'technician', 1, '2026-11-08 21:29:33', '2026-11-18 18:19:47'),
(6, NULL, 2, 'Vendor Admin CTJ', 'vendor.ctj@fibertrack.id', '$2b$10$p1cLxEH6xKBnNgLYzuoFV.lfEVQ.Vga3weqQqt4Th87ho9QQ8sFOG', '0866666666', 'vendor_admin', 1, '2026-11-08 21:29:33', '2026-11-18 18:19:47'),
(7, NULL, 2, 'Teknisi Bayu CTJ', 'teknisi.bayu@fibertrack.id', '$2b$10$p1cLxEH6xKBnNgLYzuoFV.lfEVQ.Vga3weqQqt4Th87ho9QQ8sFOG', '0877777777', 'technician', 1, '2026-11-08 21:29:33', '2026-11-18 18:19:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `vendors`
--

CREATE TABLE `vendors` (
  `id` bigint(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `vendors`
--

INSERT INTO `vendors` (`id`, `name`, `contact_person`, `phone`, `status`, `created_at`, `updated_at`) VALUES
(1, 'PT Mitra Solusi Optik', 'Budi Santoso', '081234567890', 'active', '2026-11-08 21:29:33', NULL),
(2, 'PT Cepat Tanggap Jaringan', 'Siti Rahma', '081987654321', 'active', '2026-11-08 21:29:33', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `areas`
--
ALTER TABLE `areas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_areas_tenant` (`tenant_id`);

--
-- Indeks untuk tabel `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_customers_tenant` (`tenant_id`),
  ADD KEY `fk_customers_area` (`area_id`),
  ADD KEY `fk_customers_odp` (`odp_id`);

--
-- Indeks untuk tabel `issue_types`
--
ALTER TABLE `issue_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_issue_types_tenant` (`tenant_id`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_notif_user` (`user_id`),
  ADD KEY `fk_notif_ticket` (`ticket_id`);

--
-- Indeks untuk tabel `odps`
--
ALTER TABLE `odps`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_tenant_odp_code` (`tenant_id`,`code`),
  ADD KEY `fk_odps_area` (`area_id`);

--
-- Indeks untuk tabel `priorities`
--
ALTER TABLE `priorities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_priorities_tenant` (`tenant_id`);

--
-- Indeks untuk tabel `schema_migrations`
--
ALTER TABLE `schema_migrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `migration_name` (`migration_name`);

--
-- Indeks untuk tabel `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indeks untuk tabel `tenant_vendors`
--
ALTER TABLE `tenant_vendors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_tenant_vendor` (`tenant_id`,`vendor_id`),
  ADD KEY `fk_tv_vendor` (`vendor_id`);

--
-- Indeks untuk tabel `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_tenant_ticket_no` (`tenant_id`,`ticket_no`),
  ADD KEY `idx_tenant_status` (`tenant_id`,`status`),
  ADD KEY `idx_tenant_vendor` (`tenant_id`,`vendor_id`),
  ADD KEY `fk_tickets_customer` (`customer_id`),
  ADD KEY `fk_tickets_area` (`area_id`),
  ADD KEY `fk_tickets_odp` (`odp_id`),
  ADD KEY `fk_tickets_issue_type` (`issue_type_id`),
  ADD KEY `fk_tickets_priority` (`priority_id`),
  ADD KEY `fk_tickets_vendor` (`vendor_id`),
  ADD KEY `fk_tickets_technician` (`technician_id`),
  ADD KEY `fk_tickets_created_by` (`created_by`);

--
-- Indeks untuk tabel `ticket_histories`
--
ALTER TABLE `ticket_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_th_ticket` (`ticket_id`),
  ADD KEY `fk_th_user` (`user_id`);

--
-- Indeks untuk tabel `ticket_photos`
--
ALTER TABLE `ticket_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tp_ticket` (`ticket_id`),
  ADD KEY `fk_tp_user` (`uploaded_by`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_tenant` (`tenant_id`),
  ADD KEY `fk_users_vendor` (`vendor_id`);

--
-- Indeks untuk tabel `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `areas`
--
ALTER TABLE `areas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `issue_types`
--
ALTER TABLE `issue_types`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `odps`
--
ALTER TABLE `odps`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `priorities`
--
ALTER TABLE `priorities`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `schema_migrations`
--
ALTER TABLE `schema_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tenants`
--
ALTER TABLE `tenants`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tenant_vendors`
--
ALTER TABLE `tenant_vendors`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT untuk tabel `ticket_histories`
--
ALTER TABLE `ticket_histories`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT untuk tabel `ticket_photos`
--
ALTER TABLE `ticket_photos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `vendors`
--
ALTER TABLE `vendors`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `areas`
--
ALTER TABLE `areas`
  ADD CONSTRAINT `fk_areas_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `fk_customers_area` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_customers_odp` FOREIGN KEY (`odp_id`) REFERENCES `odps` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_customers_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `issue_types`
--
ALTER TABLE `issue_types`
  ADD CONSTRAINT `fk_issue_types_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notif_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `odps`
--
ALTER TABLE `odps`
  ADD CONSTRAINT `fk_odps_area` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_odps_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `priorities`
--
ALTER TABLE `priorities`
  ADD CONSTRAINT `fk_priorities_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tenant_vendors`
--
ALTER TABLE `tenant_vendors`
  ADD CONSTRAINT `fk_tv_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tv_vendor` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `fk_tickets_area` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`),
  ADD CONSTRAINT `fk_tickets_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_tickets_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `fk_tickets_issue_type` FOREIGN KEY (`issue_type_id`) REFERENCES `issue_types` (`id`),
  ADD CONSTRAINT `fk_tickets_odp` FOREIGN KEY (`odp_id`) REFERENCES `odps` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_tickets_priority` FOREIGN KEY (`priority_id`) REFERENCES `priorities` (`id`),
  ADD CONSTRAINT `fk_tickets_technician` FOREIGN KEY (`technician_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_tickets_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tickets_vendor` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `ticket_histories`
--
ALTER TABLE `ticket_histories`
  ADD CONSTRAINT `fk_th_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_th_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `ticket_photos`
--
ALTER TABLE `ticket_photos`
  ADD CONSTRAINT `fk_tp_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tp_user` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_users_vendor` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
