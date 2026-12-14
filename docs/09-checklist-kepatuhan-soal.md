# 09 · Checklist Kepatuhan terhadap Soal EAS

Setiap butir ketentuan Tugas 3, 4, dan 5 dipetakan ke **file implementasi** dan **bukti**. Centang `☑` hanya setelah butir benar-benar berjalan dan terbukti.

> Catatan: pada PDF soal, Tugas 4 menyebut "REST API dari Tugas 1". Ini hampir pasti salah ketik untuk Tugas 3 (backend). Proyek ini memakai API Tugas 3.

## Tugas 3 · Backend REST API

| No | Ketentuan | File Implementasi | Bukti | Status |
|---|---|---|---|---|
| 1 | Proyek Node.js dengan npm dan `package.json` | `backend/package.json` | `npm install` berhasil | ☑ |
| 2a | Server Express | `backend/src/app.ts`, `server.ts` | server berjalan | ☑ |
| 2b | Routing | `backend/src/routes/*` | endpoint merespons | ☑ |
| 2c | Middleware logger | `backend/src/middlewares/logger.middleware.ts` | log di terminal (`api-log-konsol.png`) | ☑ |
| 3 | GET, POST, PUT, DELETE | `routes/*` + `controllers/*` | Postman API-12 s.d. API-47 | ☑ |
| 4a | Pola MVC | `entities/` (Model), `controllers/` (Controller), respons JSON (View), `routes/`, `services/` | struktur folder | ☑ |
| 4b | Validasi input Zod | `backend/src/schemas/*`, `validate.middleware.ts` | API-05, API-19, API-20 | ☑ |
| 5 | PostgreSQL + TypeORM | `config/data-source.ts`, `entities/*` | tabel di DB (`db-tabel.png`) | ☑ |
| 6a | bcryptjs (hash password) | `controllers/auth.controller.ts` | kolom password berupa hash | ☑ |
| 6b | JWT | `utils/jwt.ts`, `middlewares/auth.middleware.ts` | API-06, API-09, API-11 | ☑ |
| 7a | Penanganan error terpusat | `middlewares/error-handler.ts`, `not-found.middleware.ts`, `utils/http-error.ts` | API-49, API-50, API-52 | ☑ |
| 7b | CORS | `app.ts` + `CORS_ORIGINS` | API-51 | ☑ |
| 7c | Perlindungan dasar SQL Injection | query berparameter TypeORM + validasi Zod | API-48 | ☑ |
| Output | Source code backend | `backend/` | | ☑ |
| Output | Database | skema + seed (`seeds/seed.ts`) | | ☑ |
| Output | Dokumentasi endpoint API | `docs/03-dokumentasi-endpoint-api.md` | | ☑ |
| Output | Hasil pengujian Postman | `docs/04-laporan-pengujian-postman.md` + koleksi | | ☑ |

## Tugas 4 · Frontend Svelte dan Integrasi API

| No | Ketentuan | File Implementasi | Bukti | Status |
|---|---|---|---|---|
| 1 | Komponen Svelte (script, markup, style) | `src/lib/components/*.svelte` | kode + tampilan | ☑ |
| 2a | Reaktivitas `$state` | `routes/buku/+page.svelte`, `lib/auth.svelte.ts`, form | demo form/pencarian | ☑ |
| 2b | Reaktivitas `$derived` | pencarian/filter, penanda terlambat, total (mis. `BookForm`, katalog, dashboard) | kode | ☑ |
| 3a | Props | `BookCard.svelte`, `StatusBadge.svelte`, `Pagination.svelte`, dll (`$props()`) | kode | ☑ |
| 3b | Event handler | tombol/form (`onclick`, `onsubmit`) | demo | ☑ |
| 3c | Conditional rendering | `{#if}` pada layout (menu per peran), loading/error | `web-12`, `web-13` | ☑ |
| 3d | List rendering | `{#each ... (key)}` pada katalog, tabel | `web-03` | ☑ |
| 4 | Form dan validasi sisi klien | `lib/utils/validasi.ts`, `BookForm`, `login`, `register` | `web-07` | ☑ |
| 5a | Routing SvelteKit | `src/routes/**` | struktur folder | ☑ |
| 5b | Layout | `routes/+layout.svelte`, `+layout.ts` | header sekali tampil | ☑ |
| 6 | Fetch dan async/await | `lib/api.ts` (`request()`), semua halaman | Network tab | ☑ |
| 7 | CRUD lengkap | `buku`, `anggota`, `peminjaman` | `web-14` s.d. `web-24` | ☑ |
| 8a | Loading state | `memuat`, `Skeleton.svelte` | `web-02` | ☑ |
| 8b | Error state | `galat...`, `ApiError`, `+error.svelte` | `web-06` | ☑ |
| 8c | Simpan token JWT | `lib/auth.svelte.ts` (localStorage) | `web-10` | ☑ |
| 8d | Route guard | `lib/guards.ts` dipakai pada `+page.ts` terproteksi | `web-11` | ☑ |
| 8e | Logout | `logout()` di `auth.svelte.ts` | `web-29` | ☑ |
| Output | Aplikasi web dapat digunakan | `frontend/` | demo | ☑ |
| Output | Source code frontend | `frontend/` | | ☑ |
| Output | Dokumentasi tangkapan layar | `docs/06-dokumentasi-tangkapan-layar.md` + `docs/screenshots/` | | ☐ |

## Tugas 5 · Aplikasi Hybrid

| No | Ketentuan | File/Bagian | Bukti | Status |
|---|---|---|---|---|
| 1 | Desain database perpustakaan (PostgreSQL) | `docs/02-rancangan-database.md`, `entities/*` | ERD + `db-relasi.png` | ☑ |
| 2 | API buku, anggota, peminjaman | `backend/src/routes/*` | Postman | ☑ |
| 3 | Frontend SvelteKit | `frontend/` | demo | ☑ |
| 4 | CRUD buku, anggota, peminjaman | halaman `buku`, `anggota`, `peminjaman` | `web-14` s.d. `web-24` | ☑ |
| 5a | Autentikasi | `/auth/*`, `login`, `register` | demo | ☑ |
| 5b | **Otorisasi** (admin vs mahasiswa) | `role.middleware.ts`, guard peran, data milik sendiri | API-22, API-30, API-41, API-46, FN-13 | ☑ |
| 6 | Integrasi Capacitor | `capacitor.config.ts`, folder `android/` (dihasilkan) | `apk-01` | ☑ |
| 7 | Build APK Android | `docs/07-panduan-capacitor-apk.md` | file `.apk` | ☐ |
| 8 | Minimal satu fitur native (kamera/geolokasi) | `lib/native/kamera.ts`, `CameraButton.svelte` | `apk-05` s.d. `apk-08` | ☐ |
| 9 | Pengujian fungsional | `docs/05-laporan-pengujian-fungsional.md` | laporan terisi | ☐ |
| Output | Aplikasi web | | | ☑ |
| Output | File APK | `app-debug.apk` | | ☐ |
| Output | Source code lengkap | seluruh repo (tanpa `node_modules`) | | ☐ |
| Output | Laporan pengujian | dokumen 04 dan 05 | | ☐ |

## Paket Pengumpulan

Isi akhir yang dikumpulkan (sesuaikan format dengan instruksi dosen saat EAS):

- [ ] Source code backend dan frontend (tanpa `node_modules`, tanpa `.env` asli; sertakan `.env.example`)
- [ ] Skema/seed database atau dump SQL
- [ ] File APK
- [ ] `docs/` lengkap termasuk `screenshots/`
- [ ] Koleksi Postman
- [ ] Format dan cara pengumpulan dikonfirmasi ke dosen (tidak tertulis di soal)
