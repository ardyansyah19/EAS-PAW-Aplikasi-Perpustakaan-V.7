# 03 · Dokumentasi Endpoint API

Dokumen ini adalah **kontrak** antara frontend dan backend. Tugas 3 meminta dokumentasi endpoint sebagai output. Kolom **Status** diisi `☑` setelah endpoint selesai dan lulus uji Postman.

- **Base URL (lokal):** `http://localhost:3000/api`
- **Format data:** JSON, `Content-Type: application/json`
- **Autentikasi:** header `Authorization: Bearer <token>`

## 1. Format Respons (envelope)

Sesuai materi Bab 12, pembungkus `request()` di frontend membaca `success`, `message`, `data`, `errors`.

Sukses:

```json
{ "success": true, "message": "opsional", "data": {} }
```

Gagal (bisnis/otorisasi):

```json
{ "success": false, "message": "Stok buku habis, tidak dapat dipinjam" }
```

Gagal (validasi Zod):

```json
{
  "success": false,
  "message": "Data tidak valid",
  "errors": [ { "field": "penulis", "message": "Penulis wajib diisi" } ]
}
```

### Aturan penting agar cocok dengan `request()` di frontend

1. **DELETE harus membalas 200 + JSON**, misalnya `{ "success": true, "message": "Buku dihapus", "data": null }`. Jangan 204 tanpa isi: `request()` menganggap respons tanpa JSON sebagai galat.
2. Semua galat memakai envelope di atas, termasuk 401, 403, 404, 500, dan rute yang tidak ditemukan.
3. Pesan Zod diberi teks **bahasa Indonesia** (bawaan "Required" tidak ramah pengguna).
4. Pagination (nilai tambah): metadata ditaruh di `meta` sejajar `data`. `request()` di Bab 12 hanya mengembalikan `data`, jadi bila pagination dipakai, pembungkus perlu menyediakan akses ke `meta`.

## 2. Kode Status

| Kode | Arti | Contoh |
|---|---|---|
| 200 | OK | baca, ubah, hapus berhasil |
| 201 | Dibuat | POST berhasil |
| 400 | Permintaan tidak valid | validasi Zod gagal, stok habis, sudah dikembalikan |
| 401 | Tidak terautentikasi | token tidak ada, salah, atau kedaluwarsa; login salah |
| 403 | Dilarang | role tidak cukup, akses data milik orang lain |
| 404 | Tidak ditemukan | id tidak ada, rute tidak ada |
| 409 | Konflik | email/ISBN/NIM sudah dipakai, hapus data yang masih dirujuk |
| 500 | Galat server | galat tak terduga (pesan generik, detail hanya di log) |

## 3. Daftar Endpoint

Akses: **Publik**, **Login** (semua role), **Admin**.

### Sistem

| Metode | Path | Akses | Fungsi | Status |
|---|---|---|---|---|
| GET | `/api/health` | Publik | cek server hidup | ☑ |

### Autentikasi

| Metode | Path | Akses | Fungsi | Status |
|---|---|---|---|---|
| POST | `/api/auth/register` | Publik | registrasi mahasiswa | ☑ |
| POST | `/api/auth/login` | Publik | login, mengembalikan token | ☑ |
| GET | `/api/auth/me` | Login | data pengguna dari token | ☑ |
| PUT | `/api/auth/me` | Login | ubah nama/NIM sendiri | ☑ |

### Buku

| Metode | Path | Akses | Fungsi | Status |
|---|---|---|---|---|
| GET | `/api/buku` | Publik | daftar buku (query di bawah) | ☑ |
| GET | `/api/buku/:id` | Publik | detail buku | ☑ |
| POST | `/api/buku` | Admin | tambah buku | ☑ |
| PUT | `/api/buku/:id` | Admin | ubah buku | ☑ |
| DELETE | `/api/buku/:id` | Admin | hapus buku | ☑ |

Query `GET /api/buku`: `q` (judul/penulis/ISBN), `kategori`, `tersedia=true`, `page` (default 1), `limit` (default 10, maks 50), `sort` (`id|judul|penulis|stok`), `order` (`asc|desc`).

### Anggota

| Metode | Path | Akses | Fungsi | Status |
|---|---|---|---|---|
| GET | `/api/anggota` | Admin | daftar anggota | ☑ |
| GET | `/api/anggota/:id` | Admin | detail anggota | ☑ |
| POST | `/api/anggota` | Admin | tambah anggota | ☑ |
| PUT | `/api/anggota/:id` | Admin | ubah anggota | ☑ |
| DELETE | `/api/anggota/:id` | Admin | hapus anggota | ☑ |

### Peminjaman

| Metode | Path | Akses | Fungsi | Status |
|---|---|---|---|---|
| GET | `/api/peminjaman` | Login | admin: semua; mahasiswa: hanya miliknya | ☑ |
| GET | `/api/peminjaman/:id` | Login | detail (mahasiswa hanya miliknya) | ☑ |
| POST | `/api/peminjaman` | Admin | catat peminjaman, stok -1 | ☑ |
| PUT | `/api/peminjaman/:id` | Admin | catat pengembalian, stok +1, hitung denda | ☑ |

### Dashboard

| Metode | Path | Akses | Fungsi | Status |
|---|---|---|---|---|
| GET | `/api/dashboard/ringkasan` | Admin | angka ringkasan + buku terpopuler | ☑ |

## 4. Detail Endpoint Utama

### POST `/api/auth/register`

Body:

```json
{ "nama": "Budi Santoso", "email": "budi@perpus.test", "password": "rahasia123", "nim": "14624009xx" }
```

Aturan: `nama` 3-100 karakter, `email` valid, `password` min 8 karakter, `nim` opsional. Field `role` **diabaikan**. 201 + data anggota (tanpa password). 409 bila email/NIM sudah ada.

### POST `/api/auth/login`

Body: `{ "email": "...", "password": "..." }`

Sukses 200 (bentuk sesuai `auth.svelte.ts` Bab 12, yang membaca `data.token` dan `data.anggota`):

```json
{
  "success": true,
  "data": {
    "token": "eyJhbGciOi...",
    "anggota": { "id": 1, "nama": "Admin", "email": "admin@perpus.test", "role": "admin" }
  }
}
```

Gagal: 401 dengan pesan **sama** untuk email salah maupun password salah ("Email atau password salah"), agar tidak membocorkan email yang terdaftar.

Payload JWT: `{ sub: id, role }`. Masa berlaku diatur lewat `JWT_EXPIRES_IN`.

### POST `/api/buku` (Admin)

```json
{ "judul": "Dasar REST", "penulis": "A. Penulis", "isbn": "978-1-2345-678-9", "kategori": "Pemrograman", "stok": 3, "sampul": "data:image/jpeg;base64,..." }
```

`sampul` opsional. 201 + objek buku. 400 validasi. 409 ISBN sudah ada. 401/403 bila token tidak ada/bukan admin.

### POST `/api/peminjaman` (Admin)

```json
{ "anggotaId": 2, "bukuId": 5, "tanggalPinjam": "2026-12-11" }
```

`tanggalPinjam` opsional (default hari ini). Urutan validasi server: anggota ada (404) → buku ada (404) → stok > 0 (400) → batas 3 pinjaman aktif (400) → bukan buku yang sama yang masih aktif (400) → **transaksi**: `stok -= 1` dan simpan peminjaman. 201.

### PUT `/api/peminjaman/:id` (Admin)

Body opsional: `{ "tanggalKembali": "2026-12-15" }` (default hari ini). Urutan: peminjaman ada (404) → status masih `dipinjam` (400, "Peminjaman ini sudah dikembalikan") → **transaksi**: `status = dikembalikan`, `tanggalKembali` terisi, `denda` dihitung, `stok += 1`. 200.

### GET `/api/peminjaman`

Untuk mahasiswa, server memfilter dengan id dari token. Id **tidak pernah** diambil dari query/body. Respons memuat relasi `anggota` (id, nama) dan `buku` (id, judul), serta penanda `terlambat` yang diturunkan.

## 5. Otorisasi (ringkas)

| Pemeriksaan | Middleware | Galat |
|---|---|---|
| Token ada dan valid | `auth.middleware` | 401 |
| Role sesuai | `role.middleware('admin')` | 403 |
| Data milik sendiri | pengecekan di controller | 403/404 |

## 6. CORS

Origin yang harus diizinkan (dikonfigurasi lewat `CORS_ORIGINS`):

- `http://localhost:5173` (dev SvelteKit)
- `http://localhost`, `https://localhost`, `capacitor://localhost` (WebView Capacitor, tergantung konfigurasi `androidScheme`)
- URL frontend produksi bila di-host

Header yang diizinkan harus mencakup `Authorization` dan `Content-Type`.

## 7. Catatan Implementasi (tambahan, tidak mengubah kontrak di atas)

- `GET /api/buku` mengembalikan `data` (array) dan `meta`: `{ page, limit, total, totalPages }`. `tersedia=false` sama dengan tidak memakai filter.
- Respons peminjaman memuat `terlambat` (turunan) dan `dendaBerjalan` (denda sementara untuk pinjaman yang terlambat dan belum dikembalikan; `0` bila tidak). Nilai `denda` tetap hanya terisi saat pengembalian.
- `PUT /api/peminjaman/:id`: `tanggalKembali` tidak boleh sebelum `tanggalPinjam` (400).
- `DELETE /api/anggota/:id`: admin tidak dapat menghapus akun sendiri (400); anggota dengan pinjaman aktif ditolak (409), begitu pula anggota yang punya riwayat (409, karena FK `RESTRICT`).
- `PUT /api/anggota/:id`: admin tidak dapat mengubah role akunnya sendiri (400). `password` opsional saat ubah (kosong = tidak diganti).
- `stok` maksimal 100000. Body lebih dari 5 MB dibalas 413 dengan envelope.
- Detail respons `DELETE`: `{ "success": true, "message": "Buku dihapus", "data": null }` (200).
