# 08 · Skenario Demo Langsung

Dosen meminta aplikasi yang **benar-benar bisa digunakan** dan didemokan. Durasi target: 5-7 menit.

## 1. Persiapan (sebelum dosen datang)

- [ ] PostgreSQL berjalan, database terisi **seed terbaru** (jalankan ulang seed)
- [ ] Backend berjalan, `GET /api/health` OK
- [ ] Frontend web berjalan (dev atau hasil `build`)
- [ ] Dua jendela browser siap: satu untuk admin, satu untuk mahasiswa (atau jendela privat)
- [ ] APK terpasang di ponsel dan sudah diuji terhubung ke API
- [ ] Postman terbuka dengan koleksi dan environment
- [ ] DevTools siap membuka tab Application (localStorage) dan Network
- [ ] Akun demo dicatat di tempat yang mudah dilihat
- [ ] Rekaman layar cadangan sudah ada
- [ ] Baterai laptop/ponsel cukup, mode jangan ganggu aktif

## 2. Akun Demo

| Peran | Email | Kata sandi |
|---|---|---|
| Admin | `admin@perpus.test` | ditetapkan di seed |
| Mahasiswa | `mahasiswa1@perpus.test` | ditetapkan di seed |

Ganti kata sandi seed bila aplikasi sempat dipublikasikan.

## 3. Alur Demo

| No | Langkah | Yang Ditunjukkan | Poin Soal yang Terbukti |
|---|---|---|---|
| 1 | Buka beranda tanpa login, cari satu buku, buka detail | katalog, pencarian, routing | T4: komponen, props, list rendering, routing |
| 2 | Matikan backend sebentar (opsional), muat ulang | pesan galat jelas | T4: error state |
| 3 | Registrasi mahasiswa dengan form kosong lalu isi benar | validasi klien dan server | T3: Zod; T4: validasi form |
| 4 | Login sebagai mahasiswa, buka DevTools → localStorage | token JWT tersimpan | T3: JWT; T4: penyimpanan token |
| 5 | Ketik `/anggota` di address bar | dialihkan/ditolak | T4: route guard; T5: otorisasi |
| 6 | Tunjukkan menu mahasiswa vs riwayat milik sendiri | data hanya miliknya | T5: otorisasi |
| 7 | Logout, login sebagai admin | menu admin tampil | T4: conditional rendering, logout |
| 8 | Tambah buku (tunjukkan tombol "Menyimpan..." disabled), ubah, hapus | CRUD buku lengkap + feedback UI | T4: CRUD, loading state; T5: CRUD buku |
| 9 | Kirim form buku kosong | daftar galat validasi | T3: Zod, error handling |
| 10 | Catat peminjaman, tunjukkan stok berkurang; kembalikan, stok bertambah | logika stok server | T5: CRUD peminjaman |
| 11 | Coba pinjam buku stok 0 | pesan ditolak | T3: error handling |
| 12 | Tunjukkan peminjaman terlambat + denda (data seed) | nilai tambah | bonus |
| 13 | Tunjukkan dashboard admin | angka ringkasan | bonus |
| 14 | Buka Postman: jalankan beberapa request, tunjukkan 401/403 | pengujian API | T3: output Postman |
| 15 | Tunjukkan terminal backend | log middleware | T3: middleware logger |
| 16 | Beralih ke ponsel: buka APK, login, katalog termuat | hybrid terhubung ke API | T5: APK |
| 17 | Di APK, ambil foto sampul buku lalu simpan | kamera, izin, pratinjau | T5: fitur native |
| 18 | Tunjukkan database di pgAdmin/DBeaver | tabel dan relasi | T5: desain database |

## 4. Kalimat Kunci untuk Penjelasan

- "Perubahan stok dilakukan di server dalam satu transaksi, jadi konsisten siapa pun pemanggil API-nya."
- "Otorisasi dicek di server lewat middleware role, bukan hanya menyembunyikan tombol."
- "Password disimpan sebagai hash bcryptjs; token JWT dikirim lewat header Authorization."
- "Semua respons memakai envelope yang sama sehingga frontend menangani galat dengan satu pembungkus."

## 5. Jika Ada Masalah

| Masalah | Rencana Cadangan |
|---|---|
| APK tidak bisa terhubung ke API | pindah ke hotspot ponsel lain, atau tunjukkan rekaman layar APK + versi web responsif |
| Kamera bermasalah | tunjukkan fitur di emulator, atau pakai rekaman |
| Database rusak/kosong | jalankan ulang seed |
| Backend crash | restart; lihat log; tunjukkan Postman |
| Internet mati | semua lokal (tanpa hosting) tetap berjalan |
| Pertanyaan teknis sulit | tunjukkan kode relevan dan jelaskan alurnya, jujur bila belum tahu |

## 6. Kemungkinan Pertanyaan Dosen

- Mengapa stok dihitung di server dan bukan di klien?
- Apa bahaya menyimpan token di localStorage? Alternatifnya? (XSS; cookie httpOnly, Bab 12.4)
- Bagaimana mencegah SQL injection? (query berparameter lewat TypeORM + validasi Zod)
- Apa bedanya 401 dan 403?
- Mengapa `fallback: "index.html"` dan `prerender = false`? (Bab 11.3)
- Mengapa `PUBLIC_API_URL` tidak berubah setelah `.env` diganti? (disisipkan saat build)
- Bagaimana route guard bekerja, dan apakah cukup untuk keamanan? (tidak, server tetap harus memeriksa)
- Bagaimana APK terhubung ke API, dan apa itu mixed content/CORS?
