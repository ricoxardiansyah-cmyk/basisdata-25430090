-- =====================================================
-- Praktikum Basis Data - Modul 10: Trigger Lanjutan
-- Nama   : Rico Ardiansyah
-- NPM    : 25430090
-- Kelas  : D
-- Kampus : Universitas Muhammadiyah Metro
-- =====================================================

USE perpus_090;

-- 1. Membuat tabel log untuk mencatat perubahan status peminjaman (Audit Trail)
CREATE TABLE IF NOT EXISTS log_peminjaman (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_peminjaman VARCHAR(20),
    aksi VARCHAR(20),
    waktu TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    keterangan TEXT
);

-- 2. Menghapus trigger lama jika sudah ada untuk menghindari duplikasi
DROP TRIGGER IF EXISTS trg_audit_peminjaman;

-- 3. Membuat Trigger AFTER UPDATE untuk mencatat perubahan status_pinjam secara otomatis
DELIMITER //

CREATE TRIGGER trg_audit_peminjaman
AFTER UPDATE ON peminjaman
FOR EACH ROW
BEGIN
    -- Memeriksa apakah terjadi perubahan pada kolom status_pinjam
    IF OLD.status_pinjam <> NEW.status_pinjam THEN
        INSERT INTO log_peminjaman (id_peminjaman, aksi, keterangan)
        VALUES (
            NEW.id_peminjaman, 
            'UPDATE STATUS', 
            CONCAT('Status berubah dari "', OLD.status_pinjam, '" menjadi "', NEW.status_pinjam, '"')
        );
    END IF;
END //

DELIMITER ;

-- =====================================================
-- 4. UJI COBA TRIGGER (Simulasi Perubahan Data)
-- =====================================================
-- Perintah update data untuk memicu trigger secara otomatis:
-- UPDATE peminjaman SET status_pinjam = 'Kembali' WHERE id_peminjaman = '1';

-- Melihat hasil pencatatan log otomatis oleh trigger:
-- SELECT * FROM log_peminjaman;