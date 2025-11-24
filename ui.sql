-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 20 Nov 2025 pada 14.38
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
-- Database: `ui`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL,
  `ip` varchar(50) DEFAULT NULL,
  `attempts` int(11) DEFAULT 0,
  `last_attempt` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `lokasi_penyimpanan`
--

CREATE TABLE `lokasi_penyimpanan` (
  `id_lokasi` int(11) NOT NULL,
  `kode_lokasi` varchar(20) DEFAULT NULL,
  `zona` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `lokasi_penyimpanan`
--

INSERT INTO `lokasi_penyimpanan` (`id_lokasi`, `kode_lokasi`, `zona`) VALUES
(1, 'Rak-A1', 'Gudang-A'),
(2, 'Rak-A2', 'Gudang-A'),
(3, 'Rak-A3', 'Gudang-A'),
(4, 'Rak-A4', 'Gudang-A'),
(5, 'RAK-A5', 'Gudang-A');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penempatan_barang`
--

CREATE TABLE `penempatan_barang` (
  `id_penempatan` int(11) NOT NULL,
  `id_penerimaan` int(11) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL,
  `waktu_masuk` datetime DEFAULT NULL,
  `waktu_keluar` datetime DEFAULT NULL,
  `status_penempatan` enum('MASUK','KELUAR') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penempatan_barang`
--

INSERT INTO `penempatan_barang` (`id_penempatan`, `id_penerimaan`, `id_lokasi`, `waktu_masuk`, `waktu_keluar`, `status_penempatan`) VALUES
(1, 3, 2, '2025-11-16 10:56:49', NULL, 'MASUK'),
(2, 4, 1, '2025-11-16 10:57:57', NULL, 'MASUK'),
(7, 8, 4, '2025-11-17 08:34:56', '2025-11-20 08:34:56', ''),
(8, 9, 2, '2025-11-17 09:34:20', '2025-11-20 09:34:20', ''),
(9, 11, 1, '2025-11-18 01:28:49', '2025-11-21 01:28:49', 'MASUK'),
(10, 10, 3, '2025-11-18 01:28:56', '2025-11-21 01:28:56', 'MASUK'),
(11, 13, 1, '2025-11-18 01:55:13', '2025-11-21 01:55:13', ''),
(12, 12, 1, '2025-11-18 01:55:47', '2025-11-21 01:55:47', 'MASUK'),
(13, 15, 5, '2025-11-20 19:43:06', '2025-11-23 19:43:06', 'MASUK');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penerima`
--

CREATE TABLE `penerima` (
  `id_penerima` int(11) NOT NULL,
  `nama_penerima` varchar(100) DEFAULT NULL,
  `no_hp_penerima` varchar(20) DEFAULT NULL,
  `alamat_penerima` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penerima`
--

INSERT INTO `penerima` (`id_penerima`, `nama_penerima`, `no_hp_penerima`, `alamat_penerima`) VALUES
(3, 'Imam Solehudin', '083822244926', 'Bandung'),
(4, 'Imam Solehudin', '083822244926', 'Bandung'),
(5, 'Fajar Arianto', '082311833500', 'Karawang'),
(6, 'Fajar Arianto', '082311833500', 'Karawang'),
(7, 'Fajar Arianto', '082311833500', 'Karawang'),
(8, 'Fajar Arianto', '082311833500', 'Karawang'),
(9, 'Salsabila', '089512420001', 'Purwakarta'),
(10, 'Salsabila', '081211111111', 'Purwakarta'),
(11, 'Salsabila', '081211111111', 'Purwakarta'),
(12, 'Denny', '081211111111', 'Bandung'),
(13, 'Deny', '081211111111', 'Bandung'),
(14, 'Imam Solehudin', '081211111111', 'Bandung'),
(15, 'Egi', '08121111111', 'Purwakarta');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penerimaan`
--

CREATE TABLE `penerimaan` (
  `id_penerimaan` int(11) NOT NULL,
  `no_resi` varchar(50) DEFAULT NULL,
  `id_pengirim` int(11) DEFAULT NULL,
  `id_penerima` int(11) DEFAULT NULL,
  `tgl_diterima` datetime DEFAULT NULL,
  `nama_barang` text DEFAULT NULL,
  `jenis_barang` text DEFAULT NULL,
  `kategori_barang` text DEFAULT NULL,
  `berat` decimal(10,2) DEFAULT NULL,
  `harga_pengiriman` decimal(10,2) DEFAULT NULL,
  `nilai_barang` decimal(15,2) DEFAULT NULL,
  `status_penerimaan` enum('DITERIMA','DIKEMAS','DIKIRIM','SELESAI') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penerimaan`
--

INSERT INTO `penerimaan` (`id_penerimaan`, `no_resi`, `id_pengirim`, `id_penerima`, `tgl_diterima`, `nama_barang`, `jenis_barang`, `kategori_barang`, `berat`, `harga_pengiriman`, `nilai_barang`, `status_penerimaan`) VALUES
(3, 'RESI202511150001', 3, 3, '2025-11-16 05:01:11', NULL, NULL, NULL, 1.00, NULL, 150000.00, 'DITERIMA'),
(4, 'RESI202511150002', 4, 4, '2025-11-16 05:06:35', NULL, NULL, NULL, 1.00, NULL, 150000.00, 'DITERIMA'),
(8, 'RESI202511170001', 8, 8, '2025-11-17 08:34:14', NULL, NULL, NULL, 1.50, NULL, 175000.00, 'DITERIMA'),
(9, 'RESI202511170002', 9, 9, '2025-11-17 09:33:17', NULL, NULL, NULL, 1.00, NULL, 100000.00, 'DITERIMA'),
(10, 'RESI202511170003', 10, 10, '2025-11-18 01:22:14', 'Parfum', 'Lainnya', 'Cairan', 0.50, 10000.00, 25000.00, ''),
(11, 'RESI202511170004', 11, 11, '2025-11-18 01:28:20', 'HP Infinix', 'Elektronik', 'Fragile', 0.50, 10000.00, 1500000.00, 'DITERIMA'),
(12, 'RESI202511170005', 12, 12, '2025-11-18 01:40:23', 'Lemari Napoleon', 'Lainnya', 'Mudah Terbakar', 5.00, 50000.00, 750000.00, 'DITERIMA'),
(13, 'RESI202511170006', 13, 13, '2025-11-18 01:44:52', 'Kerajinan Tangan', 'Lainnya', 'Mudah Terbakar', 1.00, 10000.00, 45000.00, 'DITERIMA'),
(14, 'RESI202511180001', 14, 14, '2025-11-18 07:19:51', 'Buku', 'Lainnya', 'Standar', 0.20, 10000.00, 25000.00, 'DITERIMA'),
(15, 'RESI202511200001', 15, 15, '2025-11-20 19:42:27', 'HP', 'Elektronik', 'Standar', 1.00, 10000.00, 1000000.00, 'DITERIMA');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengirim`
--

CREATE TABLE `pengirim` (
  `id_pengirim` int(11) NOT NULL,
  `nama_pengirim` varchar(100) DEFAULT NULL,
  `no_hp_pengirim` varchar(20) DEFAULT NULL,
  `alamat_pengirim` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengirim`
--

INSERT INTO `pengirim` (`id_pengirim`, `nama_pengirim`, `no_hp_pengirim`, `alamat_pengirim`) VALUES
(1, 'arix', '08', 'tes'),
(2, 'Fajar Arianto', '082311833500', 'Karawang'),
(3, 'Fajar Arianto', '082311833500', 'Karawang'),
(4, 'Denny Imam Safardan', '081573776029', 'Bandung'),
(5, 'Salsabila', '0895630456609', 'Purwakarta'),
(6, 'Salsabila Khoerunisa', '0895630456609', 'Purwakarta'),
(7, 'Salsabila', '0895', 'Purwakarta'),
(8, 'Salsabila', '089512420001', 'Purwakarta'),
(9, 'Imam Solehudin', '083822244926', 'Bandung'),
(10, 'Mila', '081211111111', 'Cimahi'),
(11, 'Egi', '081211111111', 'Purwakarta'),
(12, 'Fuad', '081211111111', 'Bandung'),
(13, 'Beatrice', '081211111111', 'Kalimantan'),
(14, 'Beatrice', '081211111111', 'Kalimantan'),
(15, 'Fuad', '08121111111', 'Bandung');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$YLjbN53rYnOf0LdBB9k6jeOsCnKBfxJK8glQ6YginZEh9fW2TH4n6', 'admin', '2025-11-15 10:50:20');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `lokasi_penyimpanan`
--
ALTER TABLE `lokasi_penyimpanan`
  ADD PRIMARY KEY (`id_lokasi`);

--
-- Indeks untuk tabel `penempatan_barang`
--
ALTER TABLE `penempatan_barang`
  ADD PRIMARY KEY (`id_penempatan`),
  ADD KEY `fk_penempatan_penerimaan` (`id_penerimaan`),
  ADD KEY `fk_penempatan_lokasi` (`id_lokasi`);

--
-- Indeks untuk tabel `penerima`
--
ALTER TABLE `penerima`
  ADD PRIMARY KEY (`id_penerima`);

--
-- Indeks untuk tabel `penerimaan`
--
ALTER TABLE `penerimaan`
  ADD PRIMARY KEY (`id_penerimaan`),
  ADD KEY `fk_penerimaan_pengirim` (`id_pengirim`),
  ADD KEY `fk_penerimaan_penerima` (`id_penerima`);

--
-- Indeks untuk tabel `pengirim`
--
ALTER TABLE `pengirim`
  ADD PRIMARY KEY (`id_pengirim`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `lokasi_penyimpanan`
--
ALTER TABLE `lokasi_penyimpanan`
  MODIFY `id_lokasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `penempatan_barang`
--
ALTER TABLE `penempatan_barang`
  MODIFY `id_penempatan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `penerima`
--
ALTER TABLE `penerima`
  MODIFY `id_penerima` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `penerimaan`
--
ALTER TABLE `penerimaan`
  MODIFY `id_penerimaan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `pengirim`
--
ALTER TABLE `pengirim`
  MODIFY `id_pengirim` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `penempatan_barang`
--
ALTER TABLE `penempatan_barang`
  ADD CONSTRAINT `fk_penempatan_lokasi` FOREIGN KEY (`id_lokasi`) REFERENCES `lokasi_penyimpanan` (`id_lokasi`),
  ADD CONSTRAINT `fk_penempatan_penerimaan` FOREIGN KEY (`id_penerimaan`) REFERENCES `penerimaan` (`id_penerimaan`);

--
-- Ketidakleluasaan untuk tabel `penerimaan`
--
ALTER TABLE `penerimaan`
  ADD CONSTRAINT `fk_penerimaan_penerima` FOREIGN KEY (`id_penerima`) REFERENCES `penerima` (`id_penerima`),
  ADD CONSTRAINT `fk_penerimaan_pengirim` FOREIGN KEY (`id_pengirim`) REFERENCES `pengirim` (`id_pengirim`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
