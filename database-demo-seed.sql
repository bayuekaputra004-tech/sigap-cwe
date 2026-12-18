-- Data sintetis untuk pengujian lokal saja; jangan jalankan di database produksi.
-- Impor setelah database.sql pada database sigap_cwe.
-- Akun mahasiswa demo mendapat hash acak tanpa password yang diketahui.

USE sigap_cwe;

START TRANSACTION;

INSERT IGNORE INTO seragam_katalog (nama_seragam, jenis_seragam, jenis_kelamin, deskripsi)
VALUES (
  'DEMO - Seragam Contoh',
  'Demo',
  'Unisex',
  'Data sintetis untuk pengujian lokal; bukan katalog atau stok operasional.'
);

INSERT IGNORE INTO stok_seragam (id_seragam, ukuran, jumlah_stok)
SELECT katalog.id_seragam, ukuran.ukuran, 20
FROM seragam_katalog katalog
CROSS JOIN (
  SELECT 'S' AS ukuran UNION ALL
  SELECT 'M' UNION ALL
  SELECT 'L' UNION ALL
  SELECT 'XL' UNION ALL
  SELECT 'XXL' UNION ALL
  SELECT 'XXXL'
) ukuran
WHERE katalog.nama_seragam = 'DEMO - Seragam Contoh';

INSERT IGNORE INTO mahasiswa
  (nim, nama_mahasiswa, jurusan, kelas, angkatan, jenis_kelamin, password)
VALUES
  ('DEMO260001', 'Mahasiswa Demo 01', 'Program Studi Simulasi', 'DEMO-A', '2026', 'L',
   SHA2(CONCAT(UUID(), UUID()), 256)),
  ('DEMO260002', 'Mahasiswa Demo 02', 'Program Studi Simulasi', 'DEMO-A', '2026', 'P',
   SHA2(CONCAT(UUID(), UUID()), 256)),
  ('DEMO260003', 'Mahasiswa Demo 03', 'Program Studi Simulasi', 'DEMO-B', '2026', 'L',
   SHA2(CONCAT(UUID(), UUID()), 256)),
  ('DEMO260004', 'Mahasiswa Demo 04', 'Program Studi Simulasi', 'DEMO-B', '2026', 'P',
   SHA2(CONCAT(UUID(), UUID()), 256)),
  ('DEMO260005', 'Mahasiswa Demo 05', 'Program Studi Simulasi', 'DEMO-C', '2026', 'L',
   SHA2(CONCAT(UUID(), UUID()), 256));

INSERT IGNORE INTO jatah_mahasiswa
  (id_mahasiswa, id_seragam, kuota_total, kuota_terpakai, tahun_ajaran)
SELECT mahasiswa.id_mahasiswa, katalog.id_seragam, 2,
       IF(mahasiswa.nim = 'DEMO260004', 1, 0), '2026/2027'
FROM mahasiswa
CROSS JOIN seragam_katalog katalog
WHERE mahasiswa.nim IN (
    'DEMO260001', 'DEMO260002', 'DEMO260003', 'DEMO260004', 'DEMO260005'
  )
  AND katalog.nama_seragam = 'DEMO - Seragam Contoh';

INSERT IGNORE INTO transaksi_pengambilan
  (kode_booking, id_jatah, id_mahasiswa, id_stok, id_admin, jumlah_ambil,
   tanggal_pengajuan, tanggal_penyerahan, status_pengajuan, catatan_admin)
SELECT
  'DEMO-REQ-0001', jatah.id_jatah, mahasiswa.id_mahasiswa, stok.id_stok, NULL, 1,
  '2026-12-10 09:00:00', NULL, 'Menunggu', NULL
FROM mahasiswa
JOIN seragam_katalog katalog
  ON katalog.nama_seragam = 'DEMO - Seragam Contoh'
JOIN jatah_mahasiswa jatah
  ON jatah.id_mahasiswa = mahasiswa.id_mahasiswa
  AND jatah.id_seragam = katalog.id_seragam
  AND jatah.tahun_ajaran = '2026/2027'
JOIN stok_seragam stok
  ON stok.id_seragam = katalog.id_seragam AND stok.ukuran = 'M'
WHERE mahasiswa.nim = 'DEMO260001';

INSERT IGNORE INTO transaksi_pengambilan
  (kode_booking, id_jatah, id_mahasiswa, id_stok, id_admin, jumlah_ambil,
   tanggal_pengajuan, tanggal_penyerahan, status_pengajuan, catatan_admin)
SELECT
  'DEMO-REQ-0002', jatah.id_jatah, mahasiswa.id_mahasiswa, stok.id_stok, NULL, 1,
  '2026-12-11 10:00:00', NULL, 'Disetujui', NULL
FROM mahasiswa
JOIN seragam_katalog katalog
  ON katalog.nama_seragam = 'DEMO - Seragam Contoh'
JOIN jatah_mahasiswa jatah
  ON jatah.id_mahasiswa = mahasiswa.id_mahasiswa
  AND jatah.id_seragam = katalog.id_seragam
  AND jatah.tahun_ajaran = '2026/2027'
JOIN stok_seragam stok
  ON stok.id_seragam = katalog.id_seragam AND stok.ukuran = 'M'
WHERE mahasiswa.nim = 'DEMO260002';

INSERT IGNORE INTO transaksi_pengambilan
  (kode_booking, id_jatah, id_mahasiswa, id_stok, id_admin, jumlah_ambil,
   tanggal_pengajuan, tanggal_penyerahan, status_pengajuan, catatan_admin)
SELECT
  'DEMO-REQ-0003', jatah.id_jatah, mahasiswa.id_mahasiswa, stok.id_stok, NULL, 1,
  '2026-12-12 11:00:00', NULL, 'Ditolak', 'Contoh catatan penolakan demo.'
FROM mahasiswa
JOIN seragam_katalog katalog
  ON katalog.nama_seragam = 'DEMO - Seragam Contoh'
JOIN jatah_mahasiswa jatah
  ON jatah.id_mahasiswa = mahasiswa.id_mahasiswa
  AND jatah.id_seragam = katalog.id_seragam
  AND jatah.tahun_ajaran = '2026/2027'
JOIN stok_seragam stok
  ON stok.id_seragam = katalog.id_seragam AND stok.ukuran = 'M'
WHERE mahasiswa.nim = 'DEMO260003';

INSERT IGNORE INTO transaksi_pengambilan
  (kode_booking, id_jatah, id_mahasiswa, id_stok, id_admin, jumlah_ambil,
   tanggal_pengajuan, tanggal_penyerahan, status_pengajuan, catatan_admin)
SELECT
  'DEMO-REQ-0004', jatah.id_jatah, mahasiswa.id_mahasiswa, stok.id_stok, NULL, 1,
  '2026-12-13 12:00:00', '2026-12-14 13:00:00', 'Diserahkan', NULL
FROM mahasiswa
JOIN seragam_katalog katalog
  ON katalog.nama_seragam = 'DEMO - Seragam Contoh'
JOIN jatah_mahasiswa jatah
  ON jatah.id_mahasiswa = mahasiswa.id_mahasiswa
  AND jatah.id_seragam = katalog.id_seragam
  AND jatah.tahun_ajaran = '2026/2027'
JOIN stok_seragam stok
  ON stok.id_seragam = katalog.id_seragam AND stok.ukuran = 'M'
WHERE mahasiswa.nim = 'DEMO260004';

COMMIT;
