# 04 · Laporan Pengujian API (Postman)

Output Tugas 3 meminta **hasil pengujian menggunakan Postman**. Dokumen ini adalah templat: kolom **Hasil Aktual**, **Status**, dan **Bukti** diisi saat pengujian dijalankan.

- Koleksi: `backend/postman/Perpustakaan.postman_collection.json`
- Environment: `backend/postman/Perpustakaan.postman_environment.json`
- Variabel environment: `baseUrl`, `tokenAdmin`, `tokenMahasiswa`, `bukuId`, `anggotaId`, `peminjamanId`
- Bukti: tangkapan layar disimpan di `docs/screenshots/` dengan nama `api-XX.png` sesuai ID kasus

**Penguji:** Claude (AI pelaksana), dijalankan dengan Newman (runner CLI resmi Postman) memakai koleksi yang sama; API-52 dan API-53 diuji manual **Tanggal:** 2026-12-12 **Versi kode:** backend Fase 1-4 (belum di-commit)

Status: `✔` lulus, `✘` gagal, `–` belum diuji.

## A. Sistem dan Autentikasi

| ID | Endpoint | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| API-01 | GET /health | server hidup | 200, success true | HTTP 200; success = true | ✔ |
| API-02 | POST /auth/register | data valid | 201, tanpa password, role mahasiswa | HTTP 201; role mahasiswa, tanpa password | ✔ |
| API-03 | POST /auth/register | kirim `role: "admin"` | 201, role tetap mahasiswa | HTTP 201; role tetap mahasiswa | ✔ |
| API-04 | POST /auth/register | email sudah ada | 409 | HTTP 409; pesan menyebut email | ✔ |
| API-05 | POST /auth/register | password < 8 karakter | 400, errors per field | HTTP 400; errors per field | ✔ |
| API-06 | POST /auth/login | kredensial benar | 200, ada token dan anggota | HTTP 200; ada token & anggota (tanpa password) | ✔ |
| API-07 | POST /auth/login | password salah | 401, pesan generik | HTTP 401; pesan generik | ✔ |
| API-08 | POST /auth/login | email tidak terdaftar | 401, pesan sama dengan API-07 | HTTP 401; pesan sama dengan API-07 | ✔ |
| API-09 | GET /auth/me | token valid | 200, data pengguna | HTTP 200; data pengguna | ✔ |
| API-10 | GET /auth/me | tanpa token | 401 | HTTP 401; success = false | ✔ |
| API-11 | GET /auth/me | token rusak/kedaluwarsa | 401 | HTTP 401; success = false | ✔ |

## B. Buku

| ID | Endpoint | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| API-12 | GET /buku | tanpa token | 200, array buku | HTTP 200; array buku + meta | ✔ |
| API-13 | GET /buku?q=rest | pencarian | hanya yang cocok | HTTP 200; hanya yang cocok | ✔ |
| API-14 | GET /buku?kategori=... | filter | hanya kategori tsb | HTTP 200; hanya kategori Jaringan | ✔ |
| API-15 | GET /buku/:id | id ada | 200 | HTTP 200; id 1 | ✔ |
| API-16 | GET /buku/:id | id tidak ada | 404 | HTTP 404; success = false | ✔ |
| API-17 | GET /buku/abc | id bukan angka | 400 | HTTP 400; ada errors | ✔ |
| API-18 | POST /buku | admin, data valid | 201 | HTTP 201; id terbentuk | ✔ |
| API-19 | POST /buku | field kosong | 400 + errors | HTTP 400; errors >= 3 | ✔ |
| API-20 | POST /buku | stok negatif | 400 | HTTP 400; error di field stok | ✔ |
| API-21 | POST /buku | ISBN duplikat | 409 | HTTP 409; pesan ISBN | ✔ |
| API-22 | POST /buku | token mahasiswa | 403 | HTTP 403; success = false | ✔ |
| API-23 | POST /buku | tanpa token | 401 | HTTP 401; success = false | ✔ |
| API-24 | PUT /buku/:id | admin, data valid | 200 | HTTP 200; data berubah | ✔ |
| API-25 | PUT /buku/:id | id tidak ada | 404 | HTTP 404; success = false | ✔ |
| API-26 | DELETE /buku/:id | admin, buku tanpa riwayat | 200 + JSON | HTTP 200; success = true; balasan JSON (bukan 204); GET sesudah hapus = 404 | ✔ |
| API-27 | DELETE /buku/:id | buku punya riwayat | 409 | HTTP 409; success = false | ✔ |
| API-28 | DELETE /buku/:id | token mahasiswa | 403 | HTTP 403; success = false | ✔ |

## C. Anggota

| ID | Endpoint | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| API-29 | GET /anggota | admin | 200, tanpa field password | HTTP 200; tanpa field password/hash | ✔ |
| API-30 | GET /anggota | mahasiswa | 403 | HTTP 403; success = false | ✔ |
| API-31 | POST /anggota | admin, data valid | 201 | HTTP 201; tanpa password | ✔ |
| API-32 | PUT /anggota/:id | admin | 200 | HTTP 200; nama berubah | ✔ |
| API-33 | DELETE /anggota/:id | punya pinjaman aktif | 409 | HTTP 409; success = false | ✔ |
| API-34 | DELETE /anggota/:id | tanpa pinjaman aktif | 200 | HTTP 200; success = true | ✔ |

## D. Peminjaman dan Stok

| ID | Endpoint | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| API-35 | POST /peminjaman | data valid | 201, stok buku berkurang 1 | HTTP 201; jatuh tempo = pinjam + 7 hari; stok berkurang 1 | ✔ |
| API-36 | POST /peminjaman | anggota tidak ada | 404 | HTTP 404; success = false | ✔ |
| API-37 | POST /peminjaman | buku tidak ada | 404 | HTTP 404; success = false | ✔ |
| API-38 | POST /peminjaman | stok 0 | 400, stok tidak berubah | HTTP 400; stok tidak berubah (0) | ✔ |
| API-39 | POST /peminjaman | pinjaman aktif sudah 3 | 400 | HTTP 400; pesan batas; stok tidak berubah | ✔ |
| API-40 | POST /peminjaman | buku sama masih aktif | 400 | HTTP 400; pesan buku sama | ✔ |
| API-41 | POST /peminjaman | token mahasiswa | 403 | HTTP 403; success = false | ✔ |
| API-42 | PUT /peminjaman/:id | pengembalian valid | 200, stok bertambah 1, status dikembalikan | HTTP 200; status dikembalikan; stok bertambah 1 | ✔ |
| API-43 | PUT /peminjaman/:id | sudah dikembalikan | 400, stok **tidak** naik lagi | HTTP 400; pesan sudah dikembalikan; stok TIDAK naik lagi | ✔ |
| API-44 | PUT /peminjaman/:id | terlambat | denda terhitung benar | HTTP 200; tercatat terlambat sebelum dikembalikan; denda 3 hari = Rp3000 | ✔ |
| API-45 | GET /peminjaman | admin | semua peminjaman | HTTP 200; semua peminjaman + relasi + terlambat | ✔ |
| API-46 | GET /peminjaman | mahasiswa | hanya miliknya | HTTP 200; semua milik anggota 2 (query anggotaId diabaikan) | ✔ |
| API-47 | GET /peminjaman/:id | mahasiswa, milik orang lain | 403/404 | HTTP 403; success = false | ✔ |

## E. Keamanan dan Penanganan Error

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| API-48 | Query `q=' OR '1'='1` | tidak error SQL, hasil kosong/normal | HTTP 200; tidak error SQL, hasil kosong; tabel buku utuh | ✔ |
| API-49 | Body JSON rusak | 400 envelope, bukan halaman HTML | HTTP 400; success = false; balasan JSON, bukan HTML | ✔ |
| API-50 | Rute tidak ada | 404 envelope | HTTP 404; success = false | ✔ |
| API-51 | Origin tidak diizinkan | diblokir CORS | HTTP 200; tanpa header Access-Control-Allow-Origin; origin sah diizinkan | ✔ |
| API-52 | Galat tak terduga | 500 pesan generik, tanpa stack trace | 500 `{"success":false,"message":"Terjadi kesalahan pada server"}` saat PostgreSQL dimatikan; tanpa stack trace; detail hanya di konsol server (uji manual) | ✔ |
| API-53 | Log tiap permintaan | metode, path, status, waktu tampil di konsol | Konsol server mencetak `[waktu] GET /api/buku 500 9.6ms` dst. untuk tiap permintaan (metode, path, status, durasi) | ✔ |

## Ringkasan

| Total kasus | Lulus | Gagal | Belum diuji |
|---|---|---|---|
| 53 | 53 (52 lewat Newman, 1 manual: API-52; API-53 diverifikasi dari log konsol) | 0 | 0 |

## Catatan Temuan

| No | Temuan | Tingkat | Perbaikan | Status |
|---|---|---|---|---|
| 1 | Tidak ada kasus gagal pada 53 kasus. Newman: 69 request, 114 assertion, 0 gagal. | – | – | – |
| 2 | BR-11 (hanya pinjaman **aktif** menghalangi hapus anggota) bertabrakan dengan FK `RESTRICT` (docs/02) bagi anggota yang hanya punya riwayat. Dipilih: tetap 409, dengan pesan terpisah "memiliki riwayat peminjaman". | Rendah | Pesan 409 dibedakan; menunggu keputusan pemilik bila ingin perilaku lain | Terbuka |
| 3 | Field turunan `dendaBerjalan` ditambahkan pada respons peminjaman (denda sementara untuk yang terlambat dan belum kembali) dan `meta` pada daftar buku. Bersifat tambahan, tidak mengubah field yang sudah ada. | Info | Dicatat di docs/03 bagian 7 | Selesai |



## Metode dan Cara Mengulang

1. Pastikan PostgreSQL hidup dan `.env` terisi, lalu `npm run seed` dan `npm run dev` di `backend/`.
2. Impor `postman/Perpustakaan.postman_collection.json` dan `postman/Perpustakaan.postman_environment.json` ke Postman, isi variabel `adminPassword`, lalu jalankan **Collection Runner** (folder A sampai E, urut). Hasil yang diharapkan: seluruh uji lulus; API-52 berstatus *skipped* kecuali PostgreSQL dimatikan.
3. Alternatif CLI: `npx newman run postman/Perpustakaan.postman_collection.json -e postman/Perpustakaan.postman_environment.json --env-var adminPassword=<password admin>`.
4. Jalankan `npm run seed` lagi sebelum mengulang, karena uji mengubah data (stok, pinjaman).
5. Uji tambahan di luar 53 kasus ada di `backend/scripts/uji-api.mjs` (konkurensi stok, dashboard, pagination, whitelist `sort`, dan lain-lain): 59 uji, seluruhnya lulus.

Tangkapan layar `api-XX.png` belum ada dan perlu diambil dari Postman saat menjalankan koleksi.
