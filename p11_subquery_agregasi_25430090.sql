-- =====================================================
-- Praktikum Basis Data - Modul 11: Subquery & Agregasi
-- Database : perpus_090
-- Nama     : Rico Ardiansyah
-- NPM      : 25430090
-- Kelas    : D
-- =====================================================

USE perpus_090;

-- 1. Agregasi GROUP BY & HAVING: Menghitung jumlah transaksi peminjaman per anggota
SELECT 
    a.id_anggota,
    a.nama_anggota,
    COUNT(p.id_peminjaman) AS total_pinjam
FROM anggota a
LEFT JOIN peminjaman p ON a.id_anggota = p.id_anggota
GROUP BY a.id_anggota, a.nama_anggota
HAVING COUNT(p.id_peminjaman) >= 0;

-- 2. Subquery pada WHERE: Menampilkan peminjaman dengan status tertentu atau di atas rata-rata
SELECT 
    p.id_peminjaman,
    p.no_transaksi,
    p.tgl_pinjam,
    p.status_pinjam
FROM peminjaman p
WHERE p.id_peminjaman IN (
    SELECT DISTINCT dp.id_peminjaman
    FROM detail_peminjaman dp
);

-- 3. Subquery skalar pada SELECT: Membandingkan jumlah detail buku per peminjaman dengan rata-rata
SELECT 
    dp.id_peminjaman,
    COUNT(*) AS jumlah_item,
    (
        SELECT AVG(item_cnt)
        FROM (
            SELECT COUNT(*) AS item_cnt
            FROM detail_peminjaman
            GROUP BY id_peminjaman
        ) AS sub_avg
    ) AS rata_rata_item
FROM detail_peminjaman dp
GROUP BY dp.id_peminjaman;