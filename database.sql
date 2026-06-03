-- ============================================================
-- UKL Basis Data (SQL) — SMK Telkom Malang 2025/2026
-- Tema  : Rental Mobil
-- Nama  : [Nama Siswa]
-- Kelas : X RPL
-- ============================================================


-- ============================================================
-- TUGAS 1 — Perencanaan Database
-- ============================================================
-- Nama Database : db_rental_mobil
--
-- Tabel-tabel   :
--   1. pelanggan   — menyimpan data pelanggan
--   2. mobil       — menyimpan data armada mobil
--   3. transaksi   — menyimpan data transaksi sewa
--
-- Relasi antar tabel :
--   - pelanggan (1) → transaksi (N) : satu pelanggan bisa
--     memiliki banyak transaksi
--   - mobil (1) → transaksi (N)     : satu mobil bisa disewa
--     dalam banyak transaksi
-- ============================================================


-- ============================================================
-- TUGAS 2 — Membuat Database
-- ============================================================
CREATE DATABASE IF NOT EXISTS db_rental_mobil;


-- ============================================================
-- TUGAS 3 — Menggunakan Database
-- ============================================================
USE db_rental_mobil;


-- ============================================================
-- TUGAS 4 — Membuat Tabel
-- ============================================================

-- Tabel pelanggan
CREATE TABLE pelanggan (
  id_pelanggan  INT           NOT NULL AUTO_INCREMENT,
  nama          VARCHAR(100)  NOT NULL,
  no_telepon    VARCHAR(20)   NOT NULL,
  alamat        TEXT          NOT NULL,
  tanggal_daftar DATE         NOT NULL,
  PRIMARY KEY (id_pelanggan)
);

-- Tabel mobil
CREATE TABLE mobil (
  id_mobil      INT           NOT NULL AUTO_INCREMENT,
  merk          VARCHAR(50)   NOT NULL,
  tipe          VARCHAR(50)   NOT NULL,
  plat_nomor    VARCHAR(15)   NOT NULL UNIQUE,
  harga_sewa    DECIMAL(10,2) NOT NULL,
  status        ENUM('tersedia','disewa','perawatan') NOT NULL DEFAULT 'tersedia',
  PRIMARY KEY (id_mobil)
);

-- Tabel transaksi (FK ke pelanggan & mobil)
CREATE TABLE transaksi (
  id_transaksi  INT           NOT NULL AUTO_INCREMENT,
  id_pelanggan  INT           NOT NULL,
  id_mobil      INT           NOT NULL,
  tanggal_mulai DATE          NOT NULL,
  tanggal_selesai DATE        NOT NULL,
  total_bayar   DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (id_transaksi),
  FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan),
  FOREIGN KEY (id_mobil)     REFERENCES mobil(id_mobil)
);


-- ============================================================
-- TUGAS 5 — Menambahkan Atribut Baru
-- Menambahkan kolom email pada tabel pelanggan
-- ============================================================
ALTER TABLE pelanggan
  ADD COLUMN email VARCHAR(100);


-- ============================================================
-- TUGAS 6 — Mengubah Tipe Data
-- Mengubah no_telepon dari VARCHAR(20) menjadi VARCHAR(15)
-- ============================================================
ALTER TABLE pelanggan
  MODIFY COLUMN no_telepon VARCHAR(15) NOT NULL;


-- ============================================================
-- TUGAS 7 — Menghapus Atribut
-- Menghapus kolom email dari tabel pelanggan
-- ============================================================
ALTER TABLE pelanggan
  DROP COLUMN email;


-- ============================================================
-- TUGAS 8 — Menambahkan Data (minimal 5 baris per tabel)
-- ============================================================

-- Data tabel pelanggan
INSERT INTO pelanggan (nama, no_telepon, alamat, tanggal_daftar) VALUES
  ('Andi Prasetyo',    '081234567890', 'Jl. Soekarno Hatta No.12, Malang',   '2025-01-10'),
  ('Budi Santoso',     '082345678901', 'Jl. Veteran No.45, Malang',           '2025-02-14'),
  ('Citra Dewi',       '083456789012', 'Jl. Kawi No.7, Malang',               '2025-03-05'),
  ('Dian Kurniawan',   '084567890123', 'Jl. Dieng No.22, Malang',             '2025-04-20'),
  ('Eka Rahmawati',    '085678901234', 'Jl. Semeru No.3, Malang',             '2025-05-11');

-- Data tabel mobil
INSERT INTO mobil (merk, tipe, plat_nomor, harga_sewa, status) VALUES
  ('Toyota',   'Avanza',    'N 1234 AB', 350000.00, 'tersedia'),
  ('Honda',    'Brio',      'N 5678 CD', 300000.00, 'tersedia'),
  ('Mitsubishi','Xpander',  'N 9012 EF', 500000.00, 'disewa'),
  ('Suzuki',   'Ertiga',    'N 3456 GH', 400000.00, 'tersedia'),
  ('Daihatsu', 'Sigra',     'N 7890 IJ', 280000.00, 'perawatan');

-- Data tabel transaksi
INSERT INTO transaksi (id_pelanggan, id_mobil, tanggal_mulai, tanggal_selesai, total_bayar) VALUES
  (1, 1, '2025-06-01', '2025-06-03', 700000.00),
  (2, 2, '2025-06-05', '2025-06-07', 600000.00),
  (3, 3, '2025-06-10', '2025-06-13', 1500000.00),
  (4, 4, '2025-06-15', '2025-06-17', 800000.00),
  (5, 1, '2025-06-20', '2025-06-22', 700000.00);


-- ============================================================
-- TUGAS 9 — Menampilkan Seluruh Data
-- Menampilkan semua data dari tabel mobil
-- ============================================================
SELECT * FROM mobil;


-- ============================================================
-- TUGAS 10 — Menampilkan Data Berdasarkan Kondisi
-- Menampilkan mobil dengan harga sewa lebih dari 350.000
-- ============================================================
SELECT * FROM mobil
WHERE harga_sewa > 350000;


-- ============================================================
-- TUGAS 11 — Mengubah Data
-- Mengubah harga sewa mobil Toyota Avanza berdasarkan id
-- ============================================================
UPDATE mobil
SET harga_sewa = 380000.00
WHERE id_mobil = 1;


-- ============================================================
-- TUGAS 12 — Menghapus Data (di 2 tabel berbeda, spesifik)
-- Menghapus 1 baris di tabel transaksi (id_transaksi = 5)
-- Menghapus 1 baris di tabel pelanggan (id_pelanggan = 5)
-- ============================================================
DELETE FROM transaksi
WHERE id_transaksi = 5;

DELETE FROM pelanggan
WHERE id_pelanggan = 5;


-- ============================================================
-- TUGAS 13 — Menampilkan Data Gabungan (JOIN)
-- Menampilkan nama pelanggan beserta data transaksinya
-- ============================================================
SELECT
  p.id_pelanggan,
  p.nama            AS nama_pelanggan,
  m.merk            AS merk_mobil,
  m.tipe            AS tipe_mobil,
  t.tanggal_mulai,
  t.tanggal_selesai,
  t.total_bayar
FROM transaksi t
JOIN pelanggan p ON t.id_pelanggan = p.id_pelanggan
JOIN mobil     m ON t.id_mobil     = m.id_mobil;


-- ============================================================
-- TUGAS 14 — Fungsi Agregat
-- Menghitung total, rata-rata, max, min, dan jumlah transaksi
-- ============================================================
SELECT
  SUM(total_bayar)  AS total_pendapatan,
  AVG(total_bayar)  AS rata_rata_bayar,
  MAX(total_bayar)  AS transaksi_terbesar,
  MIN(total_bayar)  AS transaksi_terkecil,
  COUNT(*)          AS jumlah_transaksi
FROM transaksi;


-- ============================================================
-- TUGAS 15 — ORDER BY
-- Menampilkan mobil diurutkan dari harga sewa tertinggi (DESC)
-- ============================================================
SELECT * FROM mobil
ORDER BY harga_sewa DESC;


-- ============================================================
-- TUGAS 16 — GROUP BY
-- Menghitung jumlah transaksi per pelanggan
-- ============================================================
SELECT
  p.nama            AS nama_pelanggan,
  COUNT(t.id_transaksi) AS jumlah_transaksi
FROM transaksi t
JOIN pelanggan p ON t.id_pelanggan = p.id_pelanggan
GROUP BY p.id_pelanggan, p.nama;


-- ============================================================
-- TUGAS 17 — Subquery
-- Menampilkan mobil dengan harga sewa di atas rata-rata
-- ============================================================
SELECT id_mobil, merk, tipe, plat_nomor, harga_sewa
FROM mobil
WHERE harga_sewa > (
  SELECT AVG(harga_sewa) FROM mobil
);
