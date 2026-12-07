-- =====================================================
-- Praktikum Basis Data - Modul 10: Query Relasional (JOIN)
-- Nama   : Rico Ardiansyah
-- NPM    : 25430090
-- Kelas  : D
-- Kampus : Universitas Muhammadiyah Metro
-- =====================================================

USE perpus_090;

-- 1. Contoh INNER JOIN: Menampilkan data peminjaman beserta nama anggota yang meminjam
-- Hanya menampilkan data yang memiliki kecocokan relasi di kedua tabel
SELECT 
    p.id_peminjaman,
    p.no_transaksi,
    a.nama_anggota,
    p.tgl_pinjam,
    p.status_pinjam
FROM peminjaman p
INNER JOIN anggota a ON p.id_anggota = a.id_anggota;

-- 2. Contoh LEFT JOIN: Menampilkan seluruh data buku beserta detail peminjamannya
-- Menampilkan semua buku meskipun belum pernah dipinjam sama sekali (kasus data tanpa pasangan)
SELECT 
    b.id_buku,
    b.judul_buku,
    p.id_peminjaman,
    p.status_pinjam
FROM buku b
LEFT JOIN detail_peminjaman dp ON b.id_buku = dp.id_buku
LEFT JOIN peminjaman p ON dp.id_peminjaman = p.id_peminjaman;
