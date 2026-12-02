-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 02, 2026 at 10:48 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `siakad`
--

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id_dosen` varchar(5) NOT NULL,
  `nama_dosen` varchar(50) NOT NULL,
  `id_prodi` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id_dosen`, `nama_dosen`, `id_prodi`) VALUES
('D1', 'Dr. Hartono', 1),
('D2', 'Rina Wulan', 1),
('D3', 'Bayu Aji', 2),
('D4', 'Sinta Dewi', 3);

-- --------------------------------------------------------

--
-- Table structure for table `konversi_nilai`
--

CREATE TABLE `konversi_nilai` (
  `nilai_huruf` char(1) NOT NULL,
  `bobot` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `konversi_nilai`
--

INSERT INTO `konversi_nilai` (`nilai_huruf`, `bobot`) VALUES
('A', 4),
('B', 3),
('C', 2),
('D', 1),
('E', 0);

-- --------------------------------------------------------

--
-- Table structure for table `krs`
--

CREATE TABLE `krs` (
  `nim` varchar(10) NOT NULL,
  `kode_mk` varchar(10) NOT NULL,
  `semester` varchar(6) NOT NULL,
  `nilai_huruf` char(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `krs`
--

INSERT INTO `krs` (`nim`, `kode_mk`, `semester`, `nilai_huruf`) VALUES
('M01', 'IF101', '2024-1', 'A'),
('M01', 'IF102', '2024-2', 'A'),
('M01', 'IF201', '2025-1', 'B'),
('M01', 'IF301', '2025-1', NULL),
('M01', 'SI101', '2024-1', 'B'),
('M02', 'IF101', '2024-1', 'B'),
('M02', 'IF102', '2024-2', 'C'),
('M02', 'IF201', '2025-1', 'A'),
('M02', 'SI101', '2024-1', 'A'),
('M03', 'IF101', '2025-1', 'C'),
('M03', 'SI101', '2025-1', 'B'),
('M04', 'IF101', '2024-1', 'B'),
('M04', 'IF102', '2024-2', 'B'),
('M04', 'SI101', '2024-1', 'A'),
('M05', 'IF101', '2025-1', 'E'),
('M05', 'SI101', '2025-1', 'C');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` varchar(10) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `id_prodi` int NOT NULL,
  `angkatan` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama`, `id_prodi`, `angkatan`) VALUES
('M01', 'Ahmad', 1, 2024),
('M02', 'Bella', 1, 2024),
('M03', 'Candra', 1, 2025),
('M04', 'Dini', 2, 2024),
('M05', 'Evan', 2, 2025),
('M06', 'Fajar', 1, 2025),
('M07', 'Brian', 1, 2026),
('M08', 'Leon', 3, 2023),
('M09', 'Islami', 3, 2022),
('M10', 'Dovan', 2, 2026),
('M11', 'Leny', 3, 2024);

-- --------------------------------------------------------

--
-- Table structure for table `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `kode_mk` varchar(10) NOT NULL,
  `nama_mk` varchar(60) NOT NULL,
  `sks` int NOT NULL,
  `id_dosen` varchar(5) NOT NULL,
  `prasyarat` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`kode_mk`, `nama_mk`, `sks`, `id_dosen`, `prasyarat`) VALUES
('IF101', 'Algoritma Pemrograman', 3, 'D1', NULL),
('IF102', 'Struktur Data', 3, 'D1', 'IF101'),
('IF201', 'Basis Data', 3, 'D2', 'IF102'),
('IF301', 'Basis Data Lanjut', 2, 'D2', 'IF201'),
('SI101', 'Pengantar Sistem Informasi', 2, 'D3', NULL),
('SI201', 'Analisis Bisnis', 3, 'D3', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `id_prodi` int NOT NULL,
  `nama_prodi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`id_prodi`, `nama_prodi`) VALUES
(1, 'Informatika'),
(2, 'Sistem Informasi'),
(3, 'Teknik Elektro');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id_dosen`),
  ADD KEY `id_prodi` (`id_prodi`);

--
-- Indexes for table `konversi_nilai`
--
ALTER TABLE `konversi_nilai`
  ADD PRIMARY KEY (`nilai_huruf`);

--
-- Indexes for table `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`nim`,`kode_mk`),
  ADD KEY `kode_mk` (`kode_mk`),
  ADD KEY `nilai_huruf` (`nilai_huruf`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`),
  ADD KEY `id_prodi` (`id_prodi`);

--
-- Indexes for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`kode_mk`),
  ADD KEY `id_dosen` (`id_dosen`),
  ADD KEY `prasyarat` (`prasyarat`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`id_prodi`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dosen`
--
ALTER TABLE `dosen`
  ADD CONSTRAINT `dosen_ibfk_1` FOREIGN KEY (`id_prodi`) REFERENCES `prodi` (`id_prodi`);

--
-- Constraints for table `krs`
--
ALTER TABLE `krs`
  ADD CONSTRAINT `krs_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`),
  ADD CONSTRAINT `krs_ibfk_2` FOREIGN KEY (`kode_mk`) REFERENCES `mata_kuliah` (`kode_mk`),
  ADD CONSTRAINT `krs_ibfk_3` FOREIGN KEY (`nilai_huruf`) REFERENCES `konversi_nilai` (`nilai_huruf`);

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`id_prodi`) REFERENCES `prodi` (`id_prodi`);

--
-- Constraints for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD CONSTRAINT `mata_kuliah_ibfk_1` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`),
  ADD CONSTRAINT `mata_kuliah_ibfk_2` FOREIGN KEY (`prasyarat`) REFERENCES `mata_kuliah` (`kode_mk`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
