-- =====================================================
-- SQL untuk fix error: relation "accounts_eksportir" does not exist
-- Jalankan di Supabase Dashboard > SQL Editor
-- =====================================================

-- 1. Buat tabel accounts_eksportir (model Eksportir)
CREATE TABLE IF NOT EXISTS "accounts_eksportir" (
    "id" bigserial NOT NULL PRIMARY KEY,
    "profil_company" varchar(200) NOT NULL,
    "komoditas" varchar(100) NOT NULL,
    "volume" double precision NOT NULL DEFAULT 0,
    "satuan" varchar(20) NOT NULL DEFAULT 'kg',
    "tujuan_ekspor" varchar(200) NOT NULL
);

-- 2. Hapus kolom is_ekspor dari komoditas_komoditas (jika ada)
ALTER TABLE "komoditas_komoditas" DROP COLUMN IF EXISTS "is_ekspor";

-- 3. Catat migrasi ke django_migrations agar tidak dijalankan ulang
INSERT INTO django_migrations (app, name, applied)
VALUES 
    ('komoditas', '0003_komoditas_is_ekspor', NOW()),
    ('komoditas', '0004_eksportir_remove_komoditas_is_ekspor', NOW())
ON CONFLICT DO NOTHING;

-- Verifikasi tabel sudah ada
SELECT table_name FROM information_schema.tables 
WHERE table_schema = 'public' AND table_name = 'accounts_eksportir';
