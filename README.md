# Perpustakaan Universitas

Aplikasi manajemen perpustakaan universitas (web + Android) untuk **EAS Pengembangan Aplikasi Web**, mencakup **Tugas 3** (Backend REST API), **Tugas 4** (Frontend Svelte dan integrasi API), dan **Tugas 5** (Aplikasi Hybrid).

> **Status:** backend dan frontend web **selesai dan teruji** (backend: 53 kasus Postman + 59 uji tambahan; web: 117 pemeriksaan otomatis).
> Proyek Android (Capacitor) sudah disiapkan dan tersinkron, tetapi **APK belum dibuild/diuji di ponsel**: itu langkah di laptop Anda
> (lihat `PANDUAN-UJI-MALAM-INI.md` dan `docs/07-panduan-capacitor-apk.md`).

## Ringkasan

| Aspek | Pilihan |
|---|---|
| Backend | Node.js, Express, TypeScript, MVC |
| Database | PostgreSQL + TypeORM |
| Validasi | Zod |
| Keamanan | bcryptjs, JWT, middleware role, CORS, query berparameter |
| Frontend | SvelteKit 2 + Svelte 5 (runes), `adapter-static` mode SPA |
| Mobile | Capacitor → APK Android |
| Fitur native | Kamera (foto sampul buku), usulan, dapat diganti geolokasi |
| Peran | Admin, Mahasiswa |

## Peran dan Hak Akses

| Fitur | Admin | Mahasiswa | Pengunjung |
|---|---|---|---|
| Lihat katalog dan detail buku | ✅ | ✅ | ✅ |
| Tambah/ubah/hapus buku | ✅ | ❌ | ❌ |
| Kelola anggota | ✅ | ❌ | ❌ |
| Catat peminjaman/pengembalian | ✅ | ❌ | ❌ |
| Lihat peminjaman | semua | miliknya | ❌ |
| Dashboard | ✅ | ❌ | ❌ |
| Ubah profil sendiri | ✅ | ✅ | ❌ |

Otorisasi ditegakkan di **server**, bukan hanya di tampilan.

## Struktur Proyek

```text
perpustakaan-universitas/
├── backend/
│   ├── postman/
│   │   ├── Perpustakaan.postman_collection.json
│   │   └── Perpustakaan.postman_environment.json
│   ├── src/
│   │   ├── config/
│   │   │   ├── data-source.ts
│   │   │   └── env.ts
│   │   ├── controllers/
│   │   │   ├── anggota.controller.ts
│   │   │   ├── auth.controller.ts
│   │   │   ├── buku.controller.ts
│   │   │   ├── dashboard.controller.ts
│   │   │   └── peminjaman.controller.ts
│   │   ├── entities/
│   │   │   ├── Anggota.ts
│   │   │   ├── Buku.ts
│   │   │   └── Peminjaman.ts
│   │   ├── middlewares/
│   │   │   ├── auth.middleware.ts
│   │   │   ├── error-handler.ts
│   │   │   ├── logger.middleware.ts
│   │   │   ├── not-found.middleware.ts
│   │   │   ├── role.middleware.ts
│   │   │   └── validate.middleware.ts
│   │   ├── routes/
│   │   │   ├── anggota.routes.ts
│   │   │   ├── auth.routes.ts
│   │   │   ├── buku.routes.ts
│   │   │   ├── dashboard.routes.ts
│   │   │   ├── index.ts
│   │   │   └── peminjaman.routes.ts
│   │   ├── schemas/
│   │   │   ├── anggota.schema.ts
│   │   │   ├── auth.schema.ts
│   │   │   ├── buku.schema.ts
│   │   │   ├── common.schema.ts
│   │   │   └── peminjaman.schema.ts
│   │   ├── seeds/
│   │   │   └── seed.ts
│   │   ├── services/
│   │   │   └── peminjaman.service.ts
│   │   ├── types/
│   │   │   └── express.d.ts
│   │   ├── utils/
│   │   │   ├── http-error.ts
│   │   │   ├── jwt.ts
│   │   │   ├── response.ts
│   │   │   └── tanggal.ts
│   │   ├── app.ts
│   │   └── server.ts
│   ├── .env.example
│   ├── .gitignore
│   ├── package.json
│   ├── README.md
│   └── tsconfig.json
├── docs/
│   ├── screenshots/
│   │   └── .gitkeep
│   ├── 01-analisis-kebutuhan.md
│   ├── 02-rancangan-database.md
│   ├── 03-dokumentasi-endpoint-api.md
│   ├── 04-laporan-pengujian-postman.md
│   ├── 05-laporan-pengujian-fungsional.md
│   ├── 06-dokumentasi-tangkapan-layar.md
│   ├── 07-panduan-capacitor-apk.md
│   ├── 08-skenario-demo.md
│   ├── 09-checklist-kepatuhan-soal.md
│   └── README.md
├── frontend/
│   ├── src/
│   │   ├── lib/
│   │   │   ├── components/
│   │   │   │   ├── AnggotaForm.svelte
│   │   │   │   ├── BookCard.svelte
│   │   │   │   ├── BookForm.svelte
│   │   │   │   ├── BottomNav.svelte
│   │   │   │   ├── CameraButton.svelte
│   │   │   │   ├── ConfirmDialog.svelte
│   │   │   │   ├── EmptyState.svelte
│   │   │   │   ├── FormError.svelte
│   │   │   │   ├── Navbar.svelte
│   │   │   │   ├── Pagination.svelte
│   │   │   │   ├── PeminjamanForm.svelte
│   │   │   │   ├── SearchBar.svelte
│   │   │   │   ├── Skeleton.svelte
│   │   │   │   ├── StatusBadge.svelte
│   │   │   │   └── Toast.svelte
│   │   │   ├── native/
│   │   │   │   └── kamera.ts
│   │   │   ├── stores/
│   │   │   │   └── toast.svelte.ts
│   │   │   ├── utils/
│   │   │   │   ├── format.ts
│   │   │   │   └── validasi.ts
│   │   │   ├── api.ts
│   │   │   ├── auth.svelte.ts
│   │   │   ├── guards.ts
│   │   │   └── types.ts
│   │   ├── routes/
│   │   │   ├── anggota/
│   │   │   │   ├── +page.svelte
│   │   │   │   └── +page.ts
│   │   │   ├── buku/
│   │   │   │   ├── [id]/
│   │   │   │   │   ├── +page.svelte
│   │   │   │   │   └── +page.ts
│   │   │   │   ├── +page.svelte
│   │   │   │   └── +page.ts
│   │   │   ├── dashboard/
│   │   │   │   ├── +page.svelte
│   │   │   │   └── +page.ts
│   │   │   ├── login/
│   │   │   │   └── +page.svelte
│   │   │   ├── peminjaman/
│   │   │   │   ├── +page.svelte
│   │   │   │   └── +page.ts
│   │   │   ├── profil/
│   │   │   │   ├── +page.svelte
│   │   │   │   └── +page.ts
│   │   │   ├── register/
│   │   │   │   └── +page.svelte
│   │   │   ├── riwayat/
│   │   │   │   ├── +page.svelte
│   │   │   │   └── +page.ts
│   │   │   ├── +error.svelte
│   │   │   ├── +layout.svelte
│   │   │   ├── +layout.ts
│   │   │   └── +page.svelte
│   │   ├── app.css
│   │   ├── app.d.ts
│   │   └── app.html
│   ├── static/
│   │   └── .gitkeep
│   ├── .env.example
│   ├── .gitignore
│   ├── capacitor.config.ts
│   ├── package.json
│   ├── README.md
│   ├── svelte.config.js
│   ├── tsconfig.json
│   └── vite.config.ts
├── .gitignore
└── README.md
```

## Cara Menjalankan

Prasyarat: Node.js 22+, PostgreSQL berjalan dengan database kosong `perpustakaan` (`CREATE DATABASE perpustakaan;`).

Backend:

```bash
cd backend
npm install
cp .env.example .env        # Windows: copy .env.example .env  -> isi DB_PASSWORD, JWT_SECRET (>= 32 karakter), ADMIN_PASSWORD
npm run seed                # tabel + data contoh (mengosongkan data lama)
npm run dev                 # http://localhost:3000/api ; log menampilkan alamat LAN untuk ponsel
```

Frontend (`.env` dibuat otomatis dari `.env.example` bila belum ada):

```bash
cd frontend
npm install
npm run dev                 # http://localhost:5173
```

APK: lihat **`PANDUAN-UJI-MALAM-INI.md`** (langkah demi langkah) dan `docs/07-panduan-capacitor-apk.md`.
Alamat server dapat diubah **di dalam aplikasi** (layar Masuk > Pengaturan server), tanpa build ulang.

## Urutan Pengerjaan

1. **Backend:** entity, skema Zod, auth + role, CRUD, transaksi stok, seed, uji Postman
2. **Frontend:** `api.ts`, `auth.svelte.ts`, guard, komponen, halaman, umpan balik UI
3. **Capacitor:** build kosong lebih awal, fitur kamera, build APK
4. **Dokumentasi:** isi laporan uji dan tangkapan layar sambil jalan

## Dokumentasi

Lihat `docs/README.md`. Pemetaan tiap ketentuan soal ke file dan bukti ada di `docs/09-checklist-kepatuhan-soal.md`.

## Keputusan yang Masih Terbuka

Daftar lengkap di `docs/01-analisis-kebutuhan.md` bagian 6: katalog publik atau wajib login, kamera atau geolokasi, denda, hosting atau LAN untuk demo APK, dan siapa yang mencatat peminjaman.

## Catatan Pengumpulan

Jangan sertakan `node_modules`, `.env` asli, atau folder `build/`. Sertakan `.env.example`, seed/dump database, APK, `docs/`, dan koleksi Postman.
