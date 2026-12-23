-- =====================================================
-- Instalasi Bersih UTS Basis Data - perpus_090
-- Nama   : Rico Ardiansyah
-- NPM    : 25430090
-- Kelas  : D (Ilmu Komputer - UM Metro)
-- =====================================================

DROP DATABASE IF EXISTS perpus_090;
CREATE DATABASE perpus_090;
USE perpus_090;

-- 1. Tabel Master
CREATE TABLE anggota (
    id_anggota INT AUTO_INCREMENT PRIMARY KEY,
    no_anggota VARCHAR(20) NOT NULL UNIQUE,
    nim_anggota VARCHAR(20) NOT NULL,
    nama_anggota VARCHAR(100) NOT NULL,
    alamat_anggota TEXT,
    no_hp_anggota VARCHAR(20),
    status_anggota VARCHAR(20) NOT NULL DEFAULT 'Aktif',
    tgl_gabung DATE NOT NULL
);

CREATE TABLE petugas (
    id_petugas INT AUTO_INCREMENT PRIMARY KEY,
    nama_petugas VARCHAR(100) NOT NULL,
    jabatan VARCHAR(50)
);

CREATE TABLE buku (
    id_buku INT AUTO_INCREMENT PRIMARY KEY,
    kode_buku VARCHAR(30) NOT NULL UNIQUE,
    judul_buku VARCHAR(150) NOT NULL,
    penulis VARCHAR(100),
    stok INT NOT NULL DEFAULT 0
);

-- 2. Tabel Transaksi
CREATE TABLE peminjaman (
    id_peminjaman INT AUTO_INCREMENT PRIMARY KEY,
    no_transaksi VARCHAR(30) NOT NULL UNIQUE,
    id_anggota INT NOT NULL,
    id_petugas INT NOT NULL,
    tgl_pinjam DATETIME NOT NULL,
    tgl_jatuh_tempo DATE NOT NULL,
    status_pinjam VARCHAR(20) NOT NULL DEFAULT 'Dipinjam',
    CONSTRAINT fk_pinjam_anggota FOREIGN KEY (id_anggota) REFERENCES anggota(id_anggota),
    CONSTRAINT fk_pinjam_petugas FOREIGN KEY (id_petugas) REFERENCES petugas(id_petugas)
);

CREATE TABLE detail_peminjaman (
    id_detail INT AUTO_INCREMENT PRIMARY KEY,
    id_peminjaman INT NOT NULL,
    id_buku INT NOT NULL,
    jumlah INT NOT NULL DEFAULT 1,
    CONSTRAINT fk_detail_pinjam FOREIGN KEY (id_peminjaman) REFERENCES peminjaman(id_peminjaman),
    CONSTRAINT fk_detail_buku FOREIGN KEY (id_buku) REFERENCES buku(id_buku)
);

CREATE TABLE pengembalian (
    id_pengembalian INT AUTO_INCREMENT PRIMARY KEY,
    id_peminjaman INT NOT NULL,
    tgl_kembali DATE NOT NULL,
    denda DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_kembali_pinjam FOREIGN KEY (id_peminjaman) REFERENCES peminjaman(id_peminjaman)
);

-- 3. Seed Data Awal (Instalasi Bersih)
INSERT INTO anggota (no_anggota, nim_anggota, nama_anggota, alamat_anggota, no_hp_anggota, status_anggota, tgl_gabung) VALUES
('KOP-0001', '25430090', 'Kevin Maulana', 'Jl. Ki Hajar Dewantara, Metro', '081299998888', 'Aktif', '2026-08-15'),
('KOP-0002', '25430115', 'Daniel Subing', 'Jl. Mawar No. 12, Metro', '082298765432', 'Aktif', '2026-09-01'),
('KOP-0003', '25430200', 'Budi Santoso', 'Jl. Melati No. 5, Lampung Tengah', '081355557777', 'Nonaktif', '2026-01-10');

INSERT INTO petugas (nama_petugas, jabatan) VALUES
('Petugas 1', 'Admin'),
('Petugas 2', 'Pustakawan');

INSERT INTO buku (kode_buku, judul_buku, penulis, stok) VALUES
('BK-001', 'Basis Data Relasional', 'Penulis A', 5),
('BK-002', 'Struktur Data', 'Penulis B', 3),
('BK-003', 'Rekayasa Perangkat Lunak', 'Penulis C', 4);

INSERT INTO peminjaman (no_transaksi, id_anggota, id_petugas, tgl_pinjam, tgl_jatuh_tempo, status_pinjam) VALUES
('TRX-2026-001', 1, 1, '2026-10-01 09:00:00', '2026-10-08', 'Dipinjam'),
('TRX-2026-002', 2, 2, '2026-10-05 14:30:00', '2026-10-12', 'Kembali');

INSERT INTO detail_peminjaman (id_peminjaman, id_buku, jumlah) VALUES
(1, 1, 1),
(2, 2, 1);

INSERT INTO pengembalian (id_peminjaman, tgl_kembali, denda) VALUES
(2, '2026-10-11', 0.00);