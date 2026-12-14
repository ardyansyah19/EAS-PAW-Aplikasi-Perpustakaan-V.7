# 02 · Rancangan Database (PostgreSQL)

Tugas 5 butir 1 meminta desain database perpustakaan di PostgreSQL. Tiga tabel inti sesuai materi Bab 12: **anggota**, **buku**, **peminjaman**.

## 1. ERD

```mermaid
erDiagram
    ANGGOTA ||--o{ PEMINJAMAN : melakukan
    BUKU ||--o{ PEMINJAMAN : dipinjam

    ANGGOTA {
        int id PK
        varchar nama
        varchar email UK
        varchar password
        enum role
        varchar nim UK
        timestamp createdAt
    }
    BUKU {
        int id PK
        varchar judul
        varchar penulis
        varchar isbn UK
        varchar kategori
        int stok
        text sampul
        timestamp createdAt
    }
    PEMINJAMAN {
        int id PK
        int anggotaId FK
        int bukuId FK
        date tanggalPinjam
        date tanggalJatuhTempo
        date tanggalKembali
        enum status
        int denda
    }
```

## 2. Tabel `anggota`

| Kolom | Tipe | Constraint | Catatan |
|---|---|---|---|
| id | serial | PK | |
| nama | varchar(100) | NOT NULL | |
| email | varchar(150) | NOT NULL, UNIQUE | disimpan huruf kecil |
| password | varchar(255) | NOT NULL | hash bcryptjs, `select: false` pada entity |
| role | enum(`admin`,`mahasiswa`) | NOT NULL, default `mahasiswa` | |
| nim | varchar(20) | UNIQUE, NULL diperbolehkan | admin boleh tanpa NIM |
| createdAt | timestamp | default now | |

## 3. Tabel `buku`

| Kolom | Tipe | Constraint | Catatan |
|---|---|---|---|
| id | serial | PK | |
| judul | varchar(200) | NOT NULL | |
| penulis | varchar(150) | NOT NULL | |
| isbn | varchar(20) | NOT NULL, UNIQUE | |
| kategori | varchar(60) | NOT NULL, default `Umum` | untuk filter |
| stok | int | NOT NULL, CHECK (stok >= 0) | berubah hanya oleh server |
| sampul | text | NULL | data URL hasil kamera (base64), lihat catatan |
| createdAt | timestamp | default now | |

Catatan `sampul`: foto dari kamera disimpan sebagai data URL agar tidak perlu upload multipart. Konsekuensi: ukuran body besar, maka `express.json({ limit })` perlu dinaikkan dan foto diperkecil di klien sebelum dikirim.

## 4. Tabel `peminjaman`

| Kolom | Tipe | Constraint | Catatan |
|---|---|---|---|
| id | serial | PK | |
| anggotaId | int | FK → anggota.id, NOT NULL | ON DELETE RESTRICT |
| bukuId | int | FK → buku.id, NOT NULL | ON DELETE RESTRICT |
| tanggalPinjam | date | NOT NULL | default hari ini |
| tanggalJatuhTempo | date | NOT NULL | pinjam + 7 hari |
| tanggalKembali | date | NULL | terisi saat dikembalikan |
| status | enum(`dipinjam`,`dikembalikan`) | NOT NULL, default `dipinjam` | |
| denda | int | NOT NULL, default 0 | rupiah, dihitung saat kembali |

Status **terlambat** tidak disimpan. Ia diturunkan: `status = dipinjam` dan `hari ini > tanggalJatuhTempo`. Menyimpannya akan membuat data cepat usang.

## 5. Indeks yang disarankan

- `buku(judul)`, `buku(kategori)` untuk pencarian dan filter
- `peminjaman(anggotaId, status)` untuk batas 3 pinjaman aktif dan riwayat
- `peminjaman(bukuId)` untuk pemeriksaan hapus buku

## 6. Aturan Integritas

- Hapus buku/anggota yang masih dirujuk peminjaman → ditolak (RESTRICT), server membalas 409 dengan pesan jelas.
- Stok diubah dalam **transaksi** bersama pembuatan/pembaruan peminjaman, supaya tidak ada keadaan setengah jadi.
- Pada TypeORM, `synchronize: true` hanya untuk pengembangan. Bila waktu cukup, migrasi lebih baik.

## 7. Rencana Data Seed

| Jenis | Jumlah | Keterangan |
|---|---|---|
| Admin | 1 | `admin@perpus.test` (kata sandi ditetapkan di `.env`/seed, ganti setelah demo) |
| Mahasiswa | 5 | `mahasiswa1@perpus.test` dan seterusnya, NIM contoh |
| Buku | 20 | 4-5 kategori, 1-2 buku stok 0 untuk demo "stok habis" |
| Peminjaman | 5 | 3 aktif, 1 dikembalikan, **1 terlambat** (jatuh tempo sudah lewat) |

Seed harus **idempoten** atau didahului pengosongan tabel, supaya bisa dijalankan ulang sebelum demo.
