-- ============================================================================
-- Rancangan Database Perpustakaan Universitas (PostgreSQL)
-- Tugas 5 · Aplikasi Hybrid — Ketentuan 1: Desain Database PostgreSQL
--
-- Catatan:
--   1. Skema ini selaras 100% dengan entity TypeORM di `backend/src/entities/`.
--   2. Dapat dijalankan langsung di pgAdmin 4 (Query Tool) pada database
--      `perpustakaan` yang masih kosong, atau digunakan untuk dokumentasi DDL.
--   3. Untuk melihat diagram relasi (ERD) di pgAdmin 4:
--      Klik kanan database `perpustakaan` -> pilih "ERD For Database".
-- ============================================================================-- ============================================================================
-- Rancangan Database Perpustakaan Universitas (PostgreSQL)
-- Tugas 5 · Aplikasi Hybrid — Ketentuan 1: Desain Database PostgreSQL
--
-- Catatan:
--   1. Skema ini selaras 100% dengan entity TypeORM di `backend/src/entities/`.
--   2. Dapat dijalankan langsung di pgAdmin 4 (Query Tool) pada database
--      `perpustakaan` yang masih kosong, atau digunakan untuk dokumentasi DDL.
--   3. Untuk melihat diagram relasi (ERD) di pgAdmin 4:
--      Klik kanan database `perpustakaan` -> pilih "ERD For Database".
-- ============================================================================

-- Tipe ENUM untuk peran anggota dan status peminjaman
DO $$ BEGIN
  CREATE TYPE public.anggota_role_enum AS ENUM ('admin', 'mahasiswa');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.peminjaman_status_enum AS ENUM ('dipinjam', 'dikembalikan');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- ----------------------------------------------------------------------------
-- 1. Tabel `anggota`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.anggota (
  id          SERIAL PRIMARY KEY,
  nama        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  role        public.anggota_role_enum NOT NULL DEFAULT 'mahasiswa',
  nim         VARCHAR(20) UNIQUE,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- 2. Tabel `buku`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.buku (
  id          SERIAL PRIMARY KEY,
  judul       VARCHAR(200) NOT NULL,
  penulis     VARCHAR(150) NOT NULL,
  isbn        VARCHAR(20) NOT NULL UNIQUE,
  kategori    VARCHAR(60) NOT NULL DEFAULT 'Umum',
  stok        INTEGER NOT NULL,
  sampul      TEXT,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
  CONSTRAINT "CHK_buku_stok_nonnegatif" CHECK (stok >= 0)
);

CREATE INDEX IF NOT EXISTS "IDX_buku_judul"    ON public.buku (judul);
CREATE INDEX IF NOT EXISTS "IDX_buku_kategori" ON public.buku (kategori);

-- ----------------------------------------------------------------------------
-- 3. Tabel `peminjaman`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.peminjaman (
  id                  SERIAL PRIMARY KEY,
  "anggotaId"         INTEGER NOT NULL,
  "bukuId"            INTEGER NOT NULL,
  "tanggalPinjam"     DATE NOT NULL,
  "tanggalJatuhTempo" DATE NOT NULL,
  "tanggalKembali"    DATE,
  status              public.peminjaman_status_enum NOT NULL DEFAULT 'dipinjam',
  denda               INTEGER NOT NULL DEFAULT 0,
  CONSTRAINT "FK_peminjaman_anggota"
    FOREIGN KEY ("anggotaId") REFERENCES public.anggota(id) ON DELETE RESTRICT,
  CONSTRAINT "FK_peminjaman_buku"
    FOREIGN KEY ("bukuId") REFERENCES public.buku(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS "IDX_peminjaman_anggota_status" ON public.peminjaman ("anggotaId", status);
CREATE INDEX IF NOT EXISTS "IDX_peminjaman_buku"           ON public.peminjaman ("bukuId");

-- Tipe ENUM untuk peran anggota dan status peminjaman
DO $$ BEGIN
  CREATE TYPE public.anggota_role_enum AS ENUM ('admin', 'mahasiswa');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.peminjaman_status_enum AS ENUM ('dipinjam', 'dikembalikan');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- ----------------------------------------------------------------------------
-- 1. Tabel `anggota`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.anggota (
  id          SERIAL PRIMARY KEY,
  nama        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  role        public.anggota_role_enum NOT NULL DEFAULT 'mahasiswa',
  nim         VARCHAR(20) UNIQUE,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- 2. Tabel `buku`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.buku (
  id          SERIAL PRIMARY KEY,
  judul       VARCHAR(200) NOT NULL,
  penulis     VARCHAR(150) NOT NULL,
  isbn        VARCHAR(20) NOT NULL UNIQUE,
  kategori    VARCHAR(60) NOT NULL DEFAULT 'Umum',
  stok        INTEGER NOT NULL,
  sampul      TEXT,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
  CONSTRAINT "CHK_buku_stok_nonnegatif" CHECK (stok >= 0)
);

CREATE INDEX IF NOT EXISTS "IDX_buku_judul"    ON public.buku (judul);
CREATE INDEX IF NOT EXISTS "IDX_buku_kategori" ON public.buku (kategori);

-- ----------------------------------------------------------------------------
-- 3. Tabel `peminjaman`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.peminjaman (
  id                  SERIAL PRIMARY KEY,
  "anggotaId"         INTEGER NOT NULL,
  "bukuId"            INTEGER NOT NULL,
  "tanggalPinjam"     DATE NOT NULL,
  "tanggalJatuhTempo" DATE NOT NULL,
  "tanggalKembali"    DATE,
  status              public.peminjaman_status_enum NOT NULL DEFAULT 'dipinjam',
  denda               INTEGER NOT NULL DEFAULT 0,
  CONSTRAINT "FK_peminjaman_anggota"
    FOREIGN KEY ("anggotaId") REFERENCES public.anggota(id) ON DELETE RESTRICT,
  CONSTRAINT "FK_peminjaman_buku"
    FOREIGN KEY ("bukuId") REFERENCES public.buku(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS "IDX_peminjaman_anggota_status" ON public.peminjaman ("anggotaId", status);
CREATE INDEX IF NOT EXISTS "IDX_peminjaman_buku"           ON public.peminjaman ("bukuId");
-- ============================================================================
-- Rancangan Database Perpustakaan Universitas (PostgreSQL)
-- Tugas 5 · Aplikasi Hybrid — Ketentuan 1: Desain Database PostgreSQL
--
-- Catatan:
--   1. Skema ini selaras 100% dengan entity TypeORM di `backend/src/entities/`.
--   2. Dapat dijalankan langsung di pgAdmin 4 (Query Tool) pada database
--      `perpustakaan` yang masih kosong, atau digunakan untuk dokumentasi DDL.
--   3. Untuk melihat diagram relasi (ERD) di pgAdmin 4:
--      Klik kanan database `perpustakaan` -> pilih "ERD For Database".
-- ============================================================================

-- Tipe ENUM untuk peran anggota dan status peminjaman
DO $$ BEGIN
  CREATE TYPE public.anggota_role_enum AS ENUM ('admin', 'mahasiswa');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.peminjaman_status_enum AS ENUM ('dipinjam', 'dikembalikan');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- ----------------------------------------------------------------------------
-- 1. Tabel `anggota`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.anggota (
  id          SERIAL PRIMARY KEY,
  nama        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  role        public.anggota_role_enum NOT NULL DEFAULT 'mahasiswa',
  nim         VARCHAR(20) UNIQUE,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- 2. Tabel `buku`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.buku (
  id          SERIAL PRIMARY KEY,
  judul       VARCHAR(200) NOT NULL,
  penulis     VARCHAR(150) NOT NULL,
  isbn        VARCHAR(20) NOT NULL UNIQUE,
  kategori    VARCHAR(60) NOT NULL DEFAULT 'Umum',
  stok        INTEGER NOT NULL,
  sampul      TEXT,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
  CONSTRAINT "CHK_buku_stok_nonnegatif" CHECK (stok >= 0)
);

CREATE INDEX IF NOT EXISTS "IDX_buku_judul"    ON public.buku (judul);
CREATE INDEX IF NOT EXISTS "IDX_buku_kategori" ON public.buku (kategori);

-- ----------------------------------------------------------------------------
-- 3. Tabel `peminjaman`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.peminjaman (
  id                  SERIAL PRIMARY KEY,
  "anggotaId"         INTEGER NOT NULL,
  "bukuId"            INTEGER NOT NULL,
  "tanggalPinjam"     DATE NOT NULL,
  "tanggalJatuhTempo" DATE NOT NULL,
  "tanggalKembali"    DATE,
  status              public.peminjaman_status_enum NOT NULL DEFAULT 'dipinjam',
  denda               INTEGER NOT NULL DEFAULT 0,
  CONSTRAINT "FK_peminjaman_anggota"
    FOREIGN KEY ("anggotaId") REFERENCES public.anggota(id) ON DELETE RESTRICT,
  CONSTRAINT "FK_peminjaman_buku"
    FOREIGN KEY ("bukuId") REFERENCES public.buku(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS "IDX_peminjaman_anggota_status" ON public.peminjaman ("anggotaId", status);
CREATE INDEX IF NOT EXISTS "IDX_peminjaman_buku"           ON public.peminjaman ("bukuId");

-- Tipe ENUM untuk peran anggota dan status peminjaman
DO $$ BEGIN
  CREATE TYPE public.anggota_role_enum AS ENUM ('admin', 'mahasiswa');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.peminjaman_status_enum AS ENUM ('dipinjam', 'dikembalikan');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- ----------------------------------------------------------------------------
-- 1. Tabel `anggota`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.anggota (
  id          SERIAL PRIMARY KEY,
  nama        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  role        public.anggota_role_enum NOT NULL DEFAULT 'mahasiswa',
  nim         VARCHAR(20) UNIQUE,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- 2. Tabel `buku`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.buku (
  id          SERIAL PRIMARY KEY,
  judul       VARCHAR(200) NOT NULL,
  penulis     VARCHAR(150) NOT NULL,
  isbn        VARCHAR(20) NOT NULL UNIQUE,
  kategori    VARCHAR(60) NOT NULL DEFAULT 'Umum',
  stok        INTEGER NOT NULL,
  sampul      TEXT,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
  CONSTRAINT "CHK_buku_stok_nonnegatif" CHECK (stok >= 0)
);

CREATE INDEX IF NOT EXISTS "IDX_buku_judul"    ON public.buku (judul);
CREATE INDEX IF NOT EXISTS "IDX_buku_kategori" ON public.buku (kategori);

-- ----------------------------------------------------------------------------
-- 3. Tabel `peminjaman`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.peminjaman (
  id                  SERIAL PRIMARY KEY,
  "anggotaId"         INTEGER NOT NULL,
  "bukuId"            INTEGER NOT NULL,
  "tanggalPinjam"     DATE NOT NULL,
  "tanggalJatuhTempo" DATE NOT NULL,
  "tanggalKembali"    DATE,
  status              public.peminjaman_status_enum NOT NULL DEFAULT 'dipinjam',
  denda               INTEGER NOT NULL DEFAULT 0,
  CONSTRAINT "FK_peminjaman_anggota"
    FOREIGN KEY ("anggotaId") REFERENCES public.anggota(id) ON DELETE RESTRICT,
  CONSTRAINT "FK_peminjaman_buku"
    FOREIGN KEY ("bukuId") REFERENCES public.buku(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS "IDX_peminjaman_anggota_status" ON public.peminjaman ("anggotaId", status);
CREATE INDEX IF NOT EXISTS "IDX_peminjaman_buku"           ON public.peminjaman ("bukuId");


-- Tipe ENUM untuk peran anggota dan status peminjaman
DO $$ BEGIN
  CREATE TYPE public.anggota_role_enum AS ENUM ('admin', 'mahasiswa');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.peminjaman_status_enum AS ENUM ('dipinjam', 'dikembalikan');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- ----------------------------------------------------------------------------
-- 1. Tabel `anggota`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.anggota (
  id          SERIAL PRIMARY KEY,
  nama        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  role        public.anggota_role_enum NOT NULL DEFAULT 'mahasiswa',
  nim         VARCHAR(20) UNIQUE,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- 2. Tabel `buku`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.buku (
  id          SERIAL PRIMARY KEY,
  judul       VARCHAR(200) NOT NULL,
  penulis     VARCHAR(150) NOT NULL,
  isbn        VARCHAR(20) NOT NULL UNIQUE,
  kategori    VARCHAR(60) NOT NULL DEFAULT 'Umum',
  stok        INTEGER NOT NULL,
  sampul      TEXT,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
  CONSTRAINT "CHK_buku_stok_nonnegatif" CHECK (stok >= 0)
);

CREATE INDEX IF NOT EXISTS "IDX_buku_judul"    ON public.buku (judul);
CREATE INDEX IF NOT EXISTS "IDX_buku_kategori" ON public.buku (kategori);

-- ----------------------------------------------------------------------------
-- 3. Tabel `peminjaman`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.peminjaman (
  id                  SERIAL PRIMARY KEY,
  "anggotaId"         INTEGER NOT NULL,
  "bukuId"            INTEGER NOT NULL,
  "tanggalPinjam"     DATE NOT NULL,
  "tanggalJatuhTempo" DATE NOT NULL,
  "tanggalKembali"    DATE,
  status              public.peminjaman_status_enum NOT NULL DEFAULT 'dipinjam',
  denda               INTEGER NOT NULL DEFAULT 0,
  CONSTRAINT "FK_peminjaman_anggota"
    FOREIGN KEY ("anggotaId") REFERENCES public.anggota(id) ON DELETE RESTRICT,
  CONSTRAINT "FK_peminjaman_buku"
    FOREIGN KEY ("bukuId") REFERENCES public.buku(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS "IDX_peminjaman_anggota_status" ON public.peminjaman ("anggotaId", status);
CREATE INDEX IF NOT EXISTS "IDX_peminjaman_buku"           ON public.peminjaman ("bukuId");

-- Tipe ENUM untuk peran anggota dan status peminjaman
DO $$ BEGIN
  CREATE TYPE public.anggota_role_enum AS ENUM ('admin', 'mahasiswa');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.peminjaman_status_enum AS ENUM ('dipinjam', 'dikembalikan');
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- ----------------------------------------------------------------------------
-- 1. Tabel `anggota`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.anggota (
  id          SERIAL PRIMARY KEY,
  nama        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  role        public.anggota_role_enum NOT NULL DEFAULT 'mahasiswa',
  nim         VARCHAR(20) UNIQUE,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- 2. Tabel `buku`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.buku (
  id          SERIAL PRIMARY KEY,
  judul       VARCHAR(200) NOT NULL,
  penulis     VARCHAR(150) NOT NULL,
  isbn        VARCHAR(20) NOT NULL UNIQUE,
  kategori    VARCHAR(60) NOT NULL DEFAULT 'Umum',
  stok        INTEGER NOT NULL,
  sampul      TEXT,
  "createdAt" TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
  CONSTRAINT "CHK_buku_stok_nonnegatif" CHECK (stok >= 0)
);

CREATE INDEX IF NOT EXISTS "IDX_buku_judul"    ON public.buku (judul);
CREATE INDEX IF NOT EXISTS "IDX_buku_kategori" ON public.buku (kategori);

-- ----------------------------------------------------------------------------
-- 3. Tabel `peminjaman`
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.peminjaman (
  id                  SERIAL PRIMARY KEY,
  "anggotaId"         INTEGER NOT NULL,
  "bukuId"            INTEGER NOT NULL,
  "tanggalPinjam"     DATE NOT NULL,
  "tanggalJatuhTempo" DATE NOT NULL,
  "tanggalKembali"    DATE,
  status              public.peminjaman_status_enum NOT NULL DEFAULT 'dipinjam',
  denda               INTEGER NOT NULL DEFAULT 0,
  CONSTRAINT "FK_peminjaman_anggota"
    FOREIGN KEY ("anggotaId") REFERENCES public.anggota(id) ON DELETE RESTRICT,
  CONSTRAINT "FK_peminjaman_buku"
    FOREIGN KEY ("bukuId") REFERENCES public.buku(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS "IDX_peminjaman_anggota_status" ON public.peminjaman ("anggotaId", status);
CREATE INDEX IF NOT EXISTS "IDX_peminjaman_buku"           ON public.peminjaman ("bukuId");
