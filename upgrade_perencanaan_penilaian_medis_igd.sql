-- ============================================================================
-- Bagian VI. PERENCANAAN pada form Pengkajian Awal Medis IGD
-- (RMPenilaianAwalMedisIGD)
--
-- Jalankan sekali pada database `sik` SEBELUM memakai form versi baru.
-- Aman dijalankan berulang: kolom hanya ditambahkan bila belum ada.
--
-- Isi kolom `perencanaan` adalah daftar ceklis yang dipilih, dipisah koma,
-- contoh: 'Preventif,Kuratif,Rehabilitatif'
-- Pilihan yang tersedia: Preventif, Promotif, Kuratif, Rehabilitatif
--
-- PENTING: kolom sengaja diletakkan PALING AKHIR (AFTER `tata`) karena
-- INSERT pada form memakai `insert into ... values(...)` tanpa daftar kolom,
-- sehingga urutan kolom tabel harus sama dengan urutan nilai yang dikirim.
-- ============================================================================

SET @ada := (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME   = 'penilaian_medis_igd'
      AND COLUMN_NAME  = 'perencanaan'
);

SET @sql := IF(@ada = 0,
    'ALTER TABLE `penilaian_medis_igd` ADD COLUMN `perencanaan` varchar(100) NOT NULL DEFAULT '''' AFTER `tata`',
    'SELECT ''kolom perencanaan sudah ada'' AS info');

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
