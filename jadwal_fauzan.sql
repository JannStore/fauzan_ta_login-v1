-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 12, 2026 at 03:53 AM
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
-- Database: `jadwal_fauzan`
--

-- --------------------------------------------------------

--
-- Table structure for table `guru_fauzan`
--

CREATE TABLE `guru_fauzan` (
  `id_guru_fauzan` int(11) NOT NULL,
  `nama_fauzan` varchar(100) NOT NULL,
  `nip_fauzan` varchar(20) DEFAULT NULL,
  `email_fauzan` varchar(100) DEFAULT NULL,
  `telepon_fauzan` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guru_fauzan`
--

INSERT INTO `guru_fauzan` (`id_guru_fauzan`, `nama_fauzan`, `nip_fauzan`, `email_fauzan`, `telepon_fauzan`) VALUES
(1, 'Budi Santoso, S.Pd', '198501012010011001', 'budi@sekolah.sch.id', '081234567890'),
(2, 'Siti Aminah, M.Pd', '198705122015022002', 'siti@sekolah.sch.id', '081298765432'),
(3, 'Joko Susilo, S.T', '199003202020011005', 'joko@sekolah.sch.id', '085712344321');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_fauzan`
--

CREATE TABLE `jadwal_fauzan` (
  `id_jadwal_fauzan` int(11) NOT NULL,
  `hari_fauzan` varchar(10) NOT NULL,
  `jam_mulai_fauzan` time NOT NULL,
  `jam_selesai_fauzan` time NOT NULL,
  `id_mapel_fauzan` int(11) DEFAULT NULL,
  `id_guru_fauzan` int(11) DEFAULT NULL,
  `id_kelas_fauzan` int(11) DEFAULT NULL,
  `id_ruangan_fauzan` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jadwal_fauzan`
--

INSERT INTO `jadwal_fauzan` (`id_jadwal_fauzan`, `hari_fauzan`, `jam_mulai_fauzan`, `jam_selesai_fauzan`, `id_mapel_fauzan`, `id_guru_fauzan`, `id_kelas_fauzan`, `id_ruangan_fauzan`) VALUES
(1, 'Senin', '07:30:00', '09:00:00', 1, 1, 1, 2),
(2, 'Selasa', '09:15:00', '11:45:00', 2, 3, 2, 1),
(3, 'Rabu', '10:00:00', '12:00:00', 3, 2, 3, 3);

-- --------------------------------------------------------

--
-- Table structure for table `kelas_fauzan`
--

CREATE TABLE `kelas_fauzan` (
  `id_kelas_fauzan` int(11) NOT NULL,
  `kode_fauzan` varchar(10) DEFAULT NULL,
  `nama_fauzan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelas_fauzan`
--

INSERT INTO `kelas_fauzan` (`id_kelas_fauzan`, `kode_fauzan`, `nama_fauzan`) VALUES
(1, 'X-RPL-1', 'Sepuluh RPL Satu'),
(2, 'XI-RPL-1', 'Sebelas RPL Satu'),
(3, 'XII-RPL-1', 'Duabelas RPL Satu');

-- --------------------------------------------------------

--
-- Table structure for table `mapel_fauzan`
--

CREATE TABLE `mapel_fauzan` (
  `id_mapel_fauzan` int(11) NOT NULL,
  `kode_fauzan` varchar(10) DEFAULT NULL,
  `nama_fauzan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mapel_fauzan`
--

INSERT INTO `mapel_fauzan` (`id_mapel_fauzan`, `kode_fauzan`, `nama_fauzan`) VALUES
(1, 'MTK', 'Matematika'),
(2, 'WEB', 'Pemrograman Web'),
(3, 'ENG', 'Bahasa Inggris');

-- --------------------------------------------------------

--
-- Table structure for table `ruangan_fauzan`
--

CREATE TABLE `ruangan_fauzan` (
  `id_ruangan_fauzan` int(11) NOT NULL,
  `nama_ruangan` varchar(50) NOT NULL,
  `kapasitas` int(11) DEFAULT NULL,
  `lokasi` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ruangan_fauzan`
--

INSERT INTO `ruangan_fauzan` (`id_ruangan_fauzan`, `nama_ruangan`, `kapasitas`, `lokasi`) VALUES
(1, 'Lab Komputer 1', 36, 'Lantai 2 Gedung A'),
(2, 'Ruang Teori 05', 40, 'Lantai 1 Gedung B'),
(3, 'Lab Jaringan', 32, 'Lantai 2 Gedung C');

-- --------------------------------------------------------

--
-- Table structure for table `user_fauzan`
--

CREATE TABLE `user_fauzan` (
  `id_user_fauzan` int(11) NOT NULL,
  `username_fauzan` varchar(50) NOT NULL,
  `password_fauzan` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_fauzan`
--

INSERT INTO `user_fauzan` (`id_user_fauzan`, `username_fauzan`, `password_fauzan`, `nama_lengkap`) VALUES
(1, 'admin', 'admin123', 'Fauzan Aby Pratama');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `guru_fauzan`
--
ALTER TABLE `guru_fauzan`
  ADD PRIMARY KEY (`id_guru_fauzan`);

--
-- Indexes for table `jadwal_fauzan`
--
ALTER TABLE `jadwal_fauzan`
  ADD PRIMARY KEY (`id_jadwal_fauzan`),
  ADD KEY `fk_jadwal_mapel` (`id_mapel_fauzan`),
  ADD KEY `fk_jadwal_guru` (`id_guru_fauzan`),
  ADD KEY `fk_jadwal_kelas` (`id_kelas_fauzan`),
  ADD KEY `fk_jadwal_ruangan` (`id_ruangan_fauzan`);

--
-- Indexes for table `kelas_fauzan`
--
ALTER TABLE `kelas_fauzan`
  ADD PRIMARY KEY (`id_kelas_fauzan`);

--
-- Indexes for table `mapel_fauzan`
--
ALTER TABLE `mapel_fauzan`
  ADD PRIMARY KEY (`id_mapel_fauzan`);

--
-- Indexes for table `ruangan_fauzan`
--
ALTER TABLE `ruangan_fauzan`
  ADD PRIMARY KEY (`id_ruangan_fauzan`);

--
-- Indexes for table `user_fauzan`
--
ALTER TABLE `user_fauzan`
  ADD PRIMARY KEY (`id_user_fauzan`),
  ADD UNIQUE KEY `username_fauzan` (`username_fauzan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `guru_fauzan`
--
ALTER TABLE `guru_fauzan`
  MODIFY `id_guru_fauzan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `jadwal_fauzan`
--
ALTER TABLE `jadwal_fauzan`
  MODIFY `id_jadwal_fauzan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `kelas_fauzan`
--
ALTER TABLE `kelas_fauzan`
  MODIFY `id_kelas_fauzan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `mapel_fauzan`
--
ALTER TABLE `mapel_fauzan`
  MODIFY `id_mapel_fauzan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ruangan_fauzan`
--
ALTER TABLE `ruangan_fauzan`
  MODIFY `id_ruangan_fauzan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_fauzan`
--
ALTER TABLE `user_fauzan`
  MODIFY `id_user_fauzan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jadwal_fauzan`
--
ALTER TABLE `jadwal_fauzan`
  ADD CONSTRAINT `fk_jadwal_guru` FOREIGN KEY (`id_guru_fauzan`) REFERENCES `guru_fauzan` (`id_guru_fauzan`),
  ADD CONSTRAINT `fk_jadwal_kelas` FOREIGN KEY (`id_kelas_fauzan`) REFERENCES `kelas_fauzan` (`id_kelas_fauzan`),
  ADD CONSTRAINT `fk_jadwal_mapel` FOREIGN KEY (`id_mapel_fauzan`) REFERENCES `mapel_fauzan` (`id_mapel_fauzan`),
  ADD CONSTRAINT `fk_jadwal_ruangan` FOREIGN KEY (`id_ruangan_fauzan`) REFERENCES `ruangan_fauzan` (`id_ruangan_fauzan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
