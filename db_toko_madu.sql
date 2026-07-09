-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 09, 2026 at 11:17 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_toko_madu`
--

-- --------------------------------------------------------

--
-- Table structure for table `produk_madu`
--

CREATE TABLE `produk_madu` (
  `id_madu` int NOT NULL,
  `nama_madu` varchar(100) NOT NULL,
  `jenis_nektar` varchar(50) NOT NULL,
  `berat_gram` int NOT NULL,
  `harga` int NOT NULL,
  `stok` int NOT NULL,
  `gambar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `produk_madu`
--

INSERT INTO `produk_madu` (`id_madu`, `nama_madu`, `jenis_nektar`, `berat_gram`, `harga`, `stok`, `gambar`) VALUES
(1, 'Madu Hutan Liar Sialang', 'Multiflora', 500, 120000, 25, 'madu_sialang.jpg'),
(2, 'Madu Sarang Murni', 'Akasia', 250, 85000, 15, 'madu_sarang.jpg'),
(3, 'Madu Hitam Pahit', 'Mahoni', 500, 140000, 8, 'madu_hitam.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `level` enum('admin','user') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `level`) VALUES
(1, 'lutfiazmi', 'Lutfimadu123', 'admin'),
(2, 'diner', '12345', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `produk_madu`
--
ALTER TABLE `produk_madu`
  ADD PRIMARY KEY (`id_madu`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `produk_madu`
--
ALTER TABLE `produk_madu`
  MODIFY `id_madu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
