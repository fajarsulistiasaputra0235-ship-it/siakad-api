-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 29, 2026 at 08:17 AM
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
-- Database: `db_siakad_lp3i`
--

-- --------------------------------------------------------

--
-- Table structure for table `bimbingan_kki`
--

CREATE TABLE `bimbingan_kki` (
  `id` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama_pembimbing` varchar(100) DEFAULT 'Belum Ditentukan',
  `tanggal_bimbingan` date NOT NULL,
  `catatan` text NOT NULL,
  `status_verifikasi` enum('Pending','Verified') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bimbingan_kki`
--

INSERT INTO `bimbingan_kki` (`id`, `nim`, `nama_pembimbing`, `tanggal_bimbingan`, `catatan`, `status_verifikasi`, `created_at`) VALUES
(1, '202407053', 'Belum Ditentukan', '2026-04-28', 'ingin mengajukn tgl bimbingn', 'Pending', '2026-04-28 14:55:54'),
(2, '202407053', 'Belum Ditentukan', '2026-04-28', 'ingin mengajukn tgl bimbingn', 'Pending', '2026-04-28 15:02:50'),
(3, '202407053', 'Belum Ditentukan', '2026-04-28', 'ingin megajukan bimbingan\n', 'Pending', '2026-04-28 15:24:12');

-- --------------------------------------------------------

--
-- Table structure for table `biodata_mahasiswa`
--

CREATE TABLE `biodata_mahasiswa` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `prodi` varchar(50) DEFAULT 'Manajemen Informatika',
  `semester` int(11) DEFAULT 4
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `biodata_mahasiswa`
--

INSERT INTO `biodata_mahasiswa` (`id`, `user_id`, `nama_lengkap`, `prodi`, `semester`) VALUES
(1, 1, 'Fajar Sulistia Saputra', 'Manajemen Informatika', 4);

-- --------------------------------------------------------

--
-- Table structure for table `daftar_sidang`
--

CREATE TABLE `daftar_sidang` (
  `id_daftar` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `prodi` varchar(50) NOT NULL,
  `dosen_pembimbing` varchar(100) DEFAULT NULL,
  `judul_ta` text NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `asal_sekolah` varchar(100) DEFAULT NULL,
  `perusahaan` varchar(100) DEFAULT NULL,
  `jabatan` varchar(100) DEFAULT NULL,
  `alamat_sekarang` text DEFAULT NULL,
  `alamat_orang_tua` text DEFAULT NULL,
  `file_ijazah` varchar(255) DEFAULT NULL,
  `file_transkip` varchar(255) DEFAULT NULL,
  `file_akte` varchar(255) DEFAULT NULL,
  `file_kk` varchar(255) DEFAULT NULL,
  `file_kkn` varchar(255) DEFAULT NULL,
  `file_seminar` varchar(255) DEFAULT NULL,
  `file_pkkmb` varchar(255) DEFAULT NULL,
  `status_sidang` enum('Pending','Validated','Rejected') DEFAULT 'Pending',
  `tgl_daftar` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `daftar_sidang`
--

INSERT INTO `daftar_sidang` (`id_daftar`, `nim`, `nama`, `prodi`, `dosen_pembimbing`, `judul_ta`, `no_hp`, `asal_sekolah`, `perusahaan`, `jabatan`, `alamat_sekarang`, `alamat_orang_tua`, `file_ijazah`, `file_transkip`, `file_akte`, `file_kk`, `file_kkn`, `file_seminar`, `file_pkkmb`, `status_sidang`, `tgl_daftar`) VALUES
(1, '202407053', 'FAJAR SULISTIA SAPUTRA', 'MI', NULL, 'analisis penggunaan AI untuk programmer ', '081573044356', 'SMKN # KUNINGAN', 'XL Smart', 'AE', 'Sedong, Cirebon', 'Sedong, Cirebon', '1777308758277-354794407.pdf', '1777308758283-265069162.pdf', '1777308758291-994374025.pdf', '1777308758293-849849152.pdf', '1777308758299-317834790.pdf', '1777308758300-918526219.pdf', '1777308758302-398968084.pdf', 'Pending', '2026-04-27 16:52:38'),
(2, '202407053', 'FAJAR SULISTIA SAPUTRA', 'MI', NULL, 'analisis', '081573044356', 'SMKN # KUNINGAN', 'XL Smart', 'AE', 'sedong', 'sedong', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', '2026-04-27 17:01:53'),
(3, '202407053', 'FAJAR SULISTIA SAPUTRA', 'MI', '', 'analisis', '081573044356', 'SMKN # KUNINGAN', 'XL Smart', 'AE', 'sedong', 'sedong', '1777309646256-312445008.pdf', NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', '2026-04-27 17:07:26'),
(4, '202407053', 'FAJAR SULISTIA SAPUTRA', 'MI', '', 'analisis', '081573044356', 'SMKN # KUNINGAN', 'XL Smart', 'AE', 'Sedong, Cirebon', 'Sedong, Cirebon', '1777384004723-604436830.pdf', NULL, NULL, NULL, NULL, NULL, NULL, 'Validated', '2026-04-28 13:46:44'),
(5, '202407053', 'FAJAR SULISTIA SAPUTRA', 'MI', 'Pak azhar', 'Analisis', '081573044356', 'SMKN # KUNINGAN', 'XL Smart', 'AE', 'Sedong, Cirebon', 'Sedong, Cirebon', '1777385309802-857409604.pdf', NULL, NULL, NULL, NULL, NULL, NULL, 'Validated', '2026-04-28 14:08:29'),
(6, '202407053', 'FAJAR SULISTIA SAPUTRA', 'MI', 'Pak azhar', 'analisis', '081573044356', 'Sedong, Cirebon', 'XL Smart', 'AE', 'Sedong, Cirebon', 'Sedong, Cirebon', '1777385633647-608786338.pdf', NULL, NULL, NULL, NULL, NULL, NULL, 'Validated', '2026-04-28 14:13:53'),
(7, '202407053', 'FAJAR SULISTIA SAPUTRA', 'MI', 'Pak azhar', 'analisis', '081573044356', 'Sedong, Cirebon', 'XL Smart', 'AE', 'Sedong, Cirebon', 'Sedong, Cirebon', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', '2026-04-28 14:38:29'),
(8, '202407053', 'FAJAR SULISTIA SAPUTRA', 'MI', 'Pak azhar', 'analisis', '081573044356', 'Sedong, Cirebon', 'XL Smart', 'AE', 'Sedong, Cirebon', 'Sedong, Cirebon', 'ijazah-1777387175699-257614383.pdf', 'transkip-1777387175704-201995232.pdf', 'akte-1777387175705-668630940.pdf', 'kk-1777387175707-265912397.pdf', 'kkn-1777387175708-845613029.pdf', 'seminar-1777387175712-349848005.pdf', 'pkkmb-1777387175713-859469577.pdf', 'Validated', '2026-04-28 14:39:35');

-- --------------------------------------------------------

--
-- Table structure for table `ebook`
--

CREATE TABLE `ebook` (
  `id` int(11) NOT NULL,
  `no` int(11) NOT NULL,
  `semester` int(11) NOT NULL,
  `matkul` varchar(255) NOT NULL,
  `nama_file` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ebook`
--

INSERT INTO `ebook` (`id`, `no`, `semester`, `matkul`, `nama_file`, `created_at`) VALUES
(1, 1, 1, 'Bahasa Indonesia', 'Ebook_B_Indo.pdf', '2026-04-24 07:12:09'),
(2, 2, 1, 'English I', 'Ebook_English1.pdf', '2026-04-24 07:12:09'),
(3, 3, 1, 'Aplikasi Komputer-1', 'Ebook_Apkom1.pdf', '2026-04-24 07:12:09'),
(4, 4, 1, 'Aplikasi Komputer-2', 'Ebook_Apkom2.pdf', '2026-04-24 07:12:09'),
(5, 5, 1, 'Algoritma dan Pemrograman', 'Ebook_Algo.pdf', '2026-04-24 07:12:09'),
(6, 6, 1, 'Pengenalan Web', 'Ebook_Web.pdf', '2026-04-24 07:12:09'),
(7, 7, 1, 'Dasar-dasar Komputer', 'Ebook_Daskom.pdf', '2026-04-24 07:12:09'),
(8, 8, 1, 'Personality Development', 'Ebook_Personality.pdf', '2026-04-24 07:12:09');

-- --------------------------------------------------------

--
-- Table structure for table `file_pendukung`
--

CREATE TABLE `file_pendukung` (
  `id` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama_dokumen` varchar(100) NOT NULL,
  `update_ke` varchar(100) NOT NULL,
  `nama_file` varchar(255) DEFAULT NULL,
  `status` enum('Sudah Upload','Belum') DEFAULT 'Belum',
  `tgl_upload` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `file_pendukung`
--

INSERT INTO `file_pendukung` (`id`, `nim`, `nama_dokumen`, `update_ke`, `nama_file`, `status`, `tgl_upload`, `created_at`) VALUES
(1, '202407053', 'KTP', 'NIK & Alamat', '1777016817267-53665159.pdf', 'Sudah Upload', '2026-04-24', '2026-04-24 07:44:06'),
(2, '202407053', 'Kartu Keluarga', 'Data Orang Tua', NULL, 'Belum', NULL, '2026-04-24 07:44:06'),
(3, '202407053', 'Ijazah Terakhir', 'Data Pendidikan', NULL, 'Belum', NULL, '2026-04-24 07:44:06'),
(4, '202407053', 'Akte Kelahiran', 'Tempat/Tgl Lahir', NULL, 'Belum', NULL, '2026-04-24 07:44:06');

-- --------------------------------------------------------

--
-- Table structure for table `ikm`
--

CREATE TABLE `ikm` (
  `id` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `tanggal` date NOT NULL,
  `semester` varchar(10) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `kegiatan` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `peringkat` varchar(50) DEFAULT NULL,
  `lampiran_pdf` varchar(255) DEFAULT NULL,
  `lampiran_foto` text DEFAULT NULL,
  `status` enum('Proses','Valid','Ditolak') DEFAULT 'Proses',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ikm`
--

INSERT INTO `ikm` (`id`, `nim`, `nama`, `tanggal`, `semester`, `kategori`, `kegiatan`, `deskripsi`, `peringkat`, `lampiran_pdf`, `lampiran_foto`, `status`, `created_at`) VALUES
(1, '202407053', 'FAJAR SULISTIA SAPUTRA', '2026-04-24', '4', 'Organisasi', 'Ketua', 'memimpin kegiatan turnament badminthon semua angkatan', 'Tidak Ada', '1777014091430-32656455.pdf', '1777014091438-819250589.jpeg', 'Valid', '2026-04-24 07:01:31'),
(2, '202407053', 'FAJAR SULISTIA SAPUTRA', '2026-04-07', '3', 'Prestasi', 'Juara 1', 'juara bikin web', 'Juara 1', NULL, NULL, 'Proses', '2026-04-24 07:09:16'),
(3, '202407053', 'FAJAR SULISTIA SAPUTRA', '2026-04-22', '4', 'Organisasi', 'Ketua', 'ketua badminton', 'Tidak Ada', '1777435002483-337488083.pdf', '1777435002488-126325863.jpeg', 'Proses', '2026-04-29 03:56:42'),
(4, '202407053', 'FAJAR SULISTIA SAPUTRA', '2026-04-22', '4', 'Prestasi', 'Juara 1', 'juara melukis', 'Juara 1', NULL, NULL, 'Proses', '2026-04-29 04:00:26');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal`
--

CREATE TABLE `jadwal` (
  `id_jadwal` int(11) NOT NULL,
  `kode_mk` varchar(20) DEFAULT NULL,
  `hari` varchar(20) DEFAULT NULL,
  `jam` varchar(50) DEFAULT NULL,
  `ruangan` varchar(20) DEFAULT NULL,
  `dosen` varchar(100) DEFAULT NULL,
  `tanggal_ujian` date DEFAULT NULL,
  `tipe_jadwal` enum('Kuliah','UTS','UAS') DEFAULT 'Kuliah',
  `semester` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jadwal`
--

INSERT INTO `jadwal` (`id_jadwal`, `kode_mk`, `hari`, `jam`, `ruangan`, `dosen`, `tanggal_ujian`, `tipe_jadwal`, `semester`) VALUES
(1, 'MI401', 'Senin', '08:00 - 10:30', 'Lab 1', 'Dosen A', NULL, 'Kuliah', 4),
(2, 'MI401', 'Rabu', '09:00 - 11:00', 'Online', 'Dosen A', NULL, 'UTS', 4),
(3, 'MI401', 'Jumat', '08:00 - 10:00', 'Lab 2', 'Dosen A', NULL, 'UAS', 4);

-- --------------------------------------------------------

--
-- Table structure for table `jawaban_ujian`
--

CREATE TABLE `jawaban_ujian` (
  `id` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `kode_mk` varchar(20) NOT NULL,
  `semester` int(11) NOT NULL,
  `tipe_ujian` enum('UTS','UAS') NOT NULL,
  `nama_file` varchar(255) NOT NULL,
  `path_file` varchar(255) NOT NULL,
  `tgl_upload` datetime DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT 'Tersimpan'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jawaban_ujian`
--

INSERT INTO `jawaban_ujian` (`id`, `nim`, `kode_mk`, `semester`, `tipe_ujian`, `nama_file`, `path_file`, `tgl_upload`, `status`) VALUES
(2, '202407053', 'MI401', 4, 'UTS', 'UTS React Native.pdf', 'undefined-undefined-1776848373544.pdf', '2026-04-22 15:59:33', 'Tersimpan');

-- --------------------------------------------------------

--
-- Table structure for table `kehadiran`
--

CREATE TABLE `kehadiran` (
  `id_presensi` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `kode_mk` varchar(20) DEFAULT NULL,
  `total_pertemuan` int(11) DEFAULT 14,
  `hadir` int(11) DEFAULT 0,
  `izin` int(11) DEFAULT 0,
  `sakit` int(11) DEFAULT 0,
  `alfa` int(11) DEFAULT 0,
  `poin_keaktifan` int(11) DEFAULT 0,
  `semester` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kehadiran`
--

INSERT INTO `kehadiran` (`id_presensi`, `nim`, `kode_mk`, `total_pertemuan`, `hadir`, `izin`, `sakit`, `alfa`, `poin_keaktifan`, `semester`) VALUES
(1, '202407053', 'MI401', 14, 12, 0, 0, 0, 90, 4);

-- --------------------------------------------------------

--
-- Table structure for table `kki`
--

CREATE TABLE `kki` (
  `id_kki` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `perusahaan` varchar(100) DEFAULT NULL,
  `pembimbing` varchar(100) DEFAULT NULL,
  `status_laporan` enum('Belum','Proses','Selesai') DEFAULT 'Belum',
  `nilai_perusahaan` int(11) DEFAULT NULL,
  `sertifikat_path` varchar(255) DEFAULT NULL,
  `tgl_sidap_kki` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kki_reports`
--

CREATE TABLE `kki_reports` (
  `id_kki` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama_perusahaan` varchar(100) DEFAULT NULL,
  `alamat_perusahaan` text DEFAULT NULL,
  `pembimbing_lapangan` varchar(100) DEFAULT NULL,
  `no_hp_wa` varchar(20) DEFAULT NULL,
  `posisi_magang` varchar(100) DEFAULT NULL,
  `tanggal_mulai` date DEFAULT NULL,
  `file_kki1` varchar(255) DEFAULT NULL,
  `file_kki2` varchar(255) DEFAULT NULL,
  `file_kki3` varchar(255) DEFAULT NULL,
  `file_kki4` varchar(255) DEFAULT NULL,
  `file_kki5` varchar(255) DEFAULT NULL,
  `file_kki6` varchar(255) DEFAULT NULL,
  `file_laporan_akhir` varchar(255) DEFAULT NULL,
  `status_kki` enum('Belum Selesai','Selesai') DEFAULT 'Belum Selesai',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kki_reports`
--

INSERT INTO `kki_reports` (`id_kki`, `nim`, `nama_perusahaan`, `alamat_perusahaan`, `pembimbing_lapangan`, `no_hp_wa`, `posisi_magang`, `tanggal_mulai`, `file_kki1`, `file_kki2`, `file_kki3`, `file_kki4`, `file_kki5`, `file_kki6`, `file_laporan_akhir`, `status_kki`, `updated_at`) VALUES
(1, '202407053', 'BPS SE 26', 'bps cirebon', 'spv', '081573044356', 'bps', '2026-05-01', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Belum Selesai', '2026-04-28 15:54:26');

-- --------------------------------------------------------

--
-- Table structure for table `matakuliah`
--

CREATE TABLE `matakuliah` (
  `id` int(11) NOT NULL,
  `kode_mk` varchar(20) NOT NULL,
  `nama_mk` varchar(100) NOT NULL,
  `sks` int(11) NOT NULL,
  `semester` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matakuliah`
--

INSERT INTO `matakuliah` (`id`, `kode_mk`, `nama_mk`, `sks`, `semester`) VALUES
(1, 'MI401', 'React Native', 3, 4),
(2, 'MI402', 'Web Programming II', 3, 4),
(3, 'MI403', 'Database Management', 3, 4);

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id_nilai` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `kode_mk` varchar(20) DEFAULT NULL,
  `angka` int(11) DEFAULT NULL,
  `huruf` varchar(2) DEFAULT NULL,
  `semester` int(11) DEFAULT NULL,
  `kategori` enum('Reguler','Perbaikan') DEFAULT 'Reguler',
  `tahun_akademik` varchar(10) DEFAULT NULL,
  `status_ujian` enum('Lulus','Tidak Lulus') DEFAULT 'Lulus'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nilai`
--

INSERT INTO `nilai` (`id_nilai`, `nim`, `kode_mk`, `angka`, `huruf`, `semester`, `kategori`, `tahun_akademik`, `status_ujian`) VALUES
(1, '202407053', 'MI401', 85, 'A', 4, 'Reguler', NULL, 'Lulus');

-- --------------------------------------------------------

--
-- Table structure for table `panduan`
--

CREATE TABLE `panduan` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `kategori` varchar(100) NOT NULL,
  `nama_file` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `panduan`
--

INSERT INTO `panduan` (`id`, `judul`, `kategori`, `nama_file`, `created_at`) VALUES
(1, 'Buku Pedoman Akademik 2025/2026', 'Umum', 'Pedoman_Akademik_2025.pdf', '2026-04-24 07:36:40'),
(2, 'Panduan Penulisan Tugas Akhir (D3)', 'Akademik', 'Panduan_TA_D3.pdf', '2026-04-24 07:36:40'),
(3, 'Kode Etik & Tata Tertib Mahasiswa', 'Peraturan', 'Kode_Etik.pdf', '2026-04-24 07:36:40'),
(4, 'Panduan Penggunaan SIAKAD New Generation', 'Sistem', 'Panduan_SIAKAD.pdf', '2026-04-24 07:36:40'),
(5, 'Formulir Pengajuan Beasiswa Internal', 'Beasiswa', 'Formulir_Beasiswa.pdf', '2026-04-24 07:36:40');

-- --------------------------------------------------------

--
-- Table structure for table `sertifikat_digital`
--

CREATE TABLE `sertifikat_digital` (
  `id_dl` int(11) NOT NULL,
  `nim` varchar(15) NOT NULL,
  `nama_sertifikat` varchar(255) NOT NULL,
  `file_sertifikat` varchar(255) NOT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `tgl_upload` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sertifikat_digital`
--

INSERT INTO `sertifikat_digital` (`id_dl`, `nim`, `nama_sertifikat`, `file_sertifikat`, `status`, `tgl_upload`) VALUES
(1, '202407053', 'FajarAlpukatCorel.pdf', 'file-1777439425615-235244528.pdf', 'Pending', '2026-04-29 05:10:25');

-- --------------------------------------------------------

--
-- Table structure for table `surat_mahasiswa`
--

CREATE TABLE `surat_mahasiswa` (
  `id` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `jenis_surat` varchar(255) NOT NULL,
  `alasan` text DEFAULT NULL,
  `status` enum('Proses','Selesai','Ditolak') DEFAULT 'Proses',
  `nama_file` varchar(255) DEFAULT NULL,
  `tgl_pengajuan` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `surat_mahasiswa`
--

INSERT INTO `surat_mahasiswa` (`id`, `nim`, `jenis_surat`, `alasan`, `status`, `nama_file`, `tgl_pengajuan`, `created_at`) VALUES
(1, '202407053', 'Surat Keterangan Aktif Kuliah', '-', 'Selesai', NULL, '2026-04-10', '2026-04-24 07:49:40'),
(2, '202407053', 'Surat Pengantar KKI/Magang', '-', 'Proses', NULL, '2026-04-14', '2026-04-24 07:49:40'),
(3, '202407053', 'Surat Keterangan Mahasiswa Aktif', 'untk apply intern', 'Proses', NULL, '2026-04-24', '2026-04-24 07:54:03');

-- --------------------------------------------------------

--
-- Table structure for table `tugas_akhir`
--

CREATE TABLE `tugas_akhir` (
  `id_ta` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `judul_ta` text DEFAULT NULL,
  `pembimbing_1` varchar(100) DEFAULT NULL,
  `pembimbing_2` varchar(100) DEFAULT NULL,
  `status_proposal` enum('Pending','Disetujui','Ditolak') DEFAULT 'Pending',
  `progres_bimbingan` int(11) DEFAULT 0,
  `tgl_sidang` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nim` varchar(15) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('mahasiswa','admin') DEFAULT 'mahasiswa',
  `nama` varchar(100) NOT NULL,
  `prodi` varchar(50) NOT NULL,
  `semester` int(2) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `nik` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `noHp` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nim`, `password`, `role`, `nama`, `prodi`, `semester`, `foto`, `nik`, `alamat`, `noHp`, `email`) VALUES
(1, '202401001', '123456', 'mahasiswa', '', '', 0, NULL, NULL, NULL, NULL, NULL),
(2, '202407053', '123456', 'mahasiswa', 'Fajar sulistia saputra', 'Manajemen Informatika', 4, '1776199550174.jpeg', '3209090203050003', 'Windujaya, Sedong, Cirebon', '081573044356', 'fajarsulistiasaputra0235@gmail.com');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bimbingan_kki`
--
ALTER TABLE `bimbingan_kki`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `biodata_mahasiswa`
--
ALTER TABLE `biodata_mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `daftar_sidang`
--
ALTER TABLE `daftar_sidang`
  ADD PRIMARY KEY (`id_daftar`);

--
-- Indexes for table `ebook`
--
ALTER TABLE `ebook`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `file_pendukung`
--
ALTER TABLE `file_pendukung`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ikm`
--
ALTER TABLE `ikm`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD PRIMARY KEY (`id_jadwal`),
  ADD KEY `kode_mk` (`kode_mk`);

--
-- Indexes for table `jawaban_ujian`
--
ALTER TABLE `jawaban_ujian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kehadiran`
--
ALTER TABLE `kehadiran`
  ADD PRIMARY KEY (`id_presensi`),
  ADD KEY `kode_mk` (`kode_mk`);

--
-- Indexes for table `kki`
--
ALTER TABLE `kki`
  ADD PRIMARY KEY (`id_kki`);

--
-- Indexes for table `kki_reports`
--
ALTER TABLE `kki_reports`
  ADD PRIMARY KEY (`id_kki`);

--
-- Indexes for table `matakuliah`
--
ALTER TABLE `matakuliah`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_mk` (`kode_mk`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `kode_mk` (`kode_mk`);

--
-- Indexes for table `panduan`
--
ALTER TABLE `panduan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sertifikat_digital`
--
ALTER TABLE `sertifikat_digital`
  ADD PRIMARY KEY (`id_dl`);

--
-- Indexes for table `surat_mahasiswa`
--
ALTER TABLE `surat_mahasiswa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tugas_akhir`
--
ALTER TABLE `tugas_akhir`
  ADD PRIMARY KEY (`id_ta`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nim` (`nim`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bimbingan_kki`
--
ALTER TABLE `bimbingan_kki`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `biodata_mahasiswa`
--
ALTER TABLE `biodata_mahasiswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `daftar_sidang`
--
ALTER TABLE `daftar_sidang`
  MODIFY `id_daftar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `ebook`
--
ALTER TABLE `ebook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `file_pendukung`
--
ALTER TABLE `file_pendukung`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ikm`
--
ALTER TABLE `ikm`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jadwal`
--
ALTER TABLE `jadwal`
  MODIFY `id_jadwal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `jawaban_ujian`
--
ALTER TABLE `jawaban_ujian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `kehadiran`
--
ALTER TABLE `kehadiran`
  MODIFY `id_presensi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kki`
--
ALTER TABLE `kki`
  MODIFY `id_kki` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kki_reports`
--
ALTER TABLE `kki_reports`
  MODIFY `id_kki` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `matakuliah`
--
ALTER TABLE `matakuliah`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id_nilai` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `panduan`
--
ALTER TABLE `panduan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `sertifikat_digital`
--
ALTER TABLE `sertifikat_digital`
  MODIFY `id_dl` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `surat_mahasiswa`
--
ALTER TABLE `surat_mahasiswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tugas_akhir`
--
ALTER TABLE `tugas_akhir`
  MODIFY `id_ta` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `biodata_mahasiswa`
--
ALTER TABLE `biodata_mahasiswa`
  ADD CONSTRAINT `biodata_mahasiswa_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD CONSTRAINT `jadwal_ibfk_1` FOREIGN KEY (`kode_mk`) REFERENCES `matakuliah` (`kode_mk`) ON DELETE CASCADE;

--
-- Constraints for table `kehadiran`
--
ALTER TABLE `kehadiran`
  ADD CONSTRAINT `kehadiran_ibfk_1` FOREIGN KEY (`kode_mk`) REFERENCES `matakuliah` (`kode_mk`) ON DELETE CASCADE;

--
-- Constraints for table `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `nilai_ibfk_1` FOREIGN KEY (`kode_mk`) REFERENCES `matakuliah` (`kode_mk`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
