# HANDOVER V.4 · Audit kesiapan, perbaikan, dan panduan uji

Melanjutkan `Hand Over V.3.md`. Aturan mutlak sebelumnya tetap berlaku: tidak mengarang hasil uji, tidak mencentang butir tanpa bukti, tidak mengubah kontrak API tanpa persetujuan pemilik. Bahasa antarmuka, galat, komentar, dan dokumen: Bahasa Indonesia. Svelte 5 runes saja.

---

## 1. Hasil Audit Kesiapan

Penilaian dibuat dengan rubrik berbobot. Angka adalah **penilaian saya berdasarkan bukti uji**, bukan ukuran baku.

| Dimensi | Bobot | Sebelum | Sesudah | Dasar |
|---|---|---|---|---|
| Backend API dan database | 25% | 100% | 100% | 53 kasus Postman (Newman) + 59 uji tambahan, semua lulus |
| Frontend web | 30% | 97% | 99% | 117 pemeriksaan otomatis lulus; sebelumnya gagal build tanpa `.env` |
| Hybrid / APK | 25% | 60% | 75% | kode dan konfigurasi siap dan tersinkron, **tetapi APK belum pernah dibuild/diuji** (dibatasi 75% karena tak terbukti) |
| Dokumentasi dan paket pengumpulan | 20% | 70% | 78% | README root usang, `.gitignore` kosong, `docs/06` tangkapan layar kosong |
| **Total** | 100% | **±83%** | **±89%** | |

Arti praktisnya:
- **Berjalan sebagai aplikasi web:** siap (±99%). Terbukti di build produksi terhadap backend dan PostgreSQL nyata.
- **Berjalan sebagai APK:** belum terbukti. Sandbox AI tidak dapat menjangkau Gradle/Maven/Google, jadi APK **tidak pernah dibuild di sini**. Sisa ±11% proyek ada di laptop dan ponsel pemilik: build APK, uji di ponsel, tangkapan layar, mengisi `docs/05` kolom APK dan `docs/06`.

## 2. Temuan dan Perbaikan

| # | Temuan | Dampak | Perbaikan | Status |
|---|---|---|---|---|
| 1 | Tanpa `frontend/.env`, `npm run dev/build/check` gagal dengan pesan membingungkan (`PUBLIC_API_URL is not exported`). Terbukti dengan menghapus `.env`. | Pemilik baru yang lupa `cp` langsung buntu | `frontend/scripts/pastikan-env.mjs` + hook `postinstall`, `predev`, `prebuild`, `precheck`, `precap:sync` membuat `.env` dari `.env.example` bila belum ada | Selesai, terbukti di instalasi bersih |
| 2 | `PUBLIC_API_URL` disisipkan saat build; di APK `localhost` menunjuk ke ponsel sendiri. IP laptop berubah tiap jaringan, sehingga tiap perubahan menuntut build ulang APK | Risiko terbesar saat uji/demo | Panel **Pengaturan server** di layar Masuk (`PengaturanServer.svelte`, `lib/utils/server.ts`, `api.ts`): ketik `IP:port`, **Uji koneksi** (`/health`), **Simpan**, **Setel ulang**; tersimpan di perangkat; di APK terbuka otomatis dengan peringatan bila masih `localhost` | Selesai; 20 pemeriksaan lulus. Peringatan khusus APK (jalur `isNativePlatform`) **belum teruji di perangkat** |
| 3 | Bug pada komponen baru: panel menutup sendiri setelah Simpan (atribut `open` dikendalikan sepihak) | UX | `bind:open` | Selesai, tertangkap dan diperbaiki oleh uji |
| 4 | `usesCleartextTraffic` hanya masuk lewat manifest pustaka `capacitor-cordova-android-plugins` yang dibuat `cap sync` (terverifikasi). Bekerja, tetapi tersirat dan rapuh | HTTP ke API LAN bergantung hal tersembunyi | Ditulis eksplisit di `AndroidManifest.xml` aplikasi | Selesai (penguatan, bukan perbaikan darurat) |
| 5 | CORS hanya menerima daftar origin tetap; uji dari browser ponsel (`http://IP:5173`) butuh edit `.env` tiap IP berubah | Menyulitkan uji tahap C | Opsi `CORS_ALLOW_LAN=true` (default `false`): mengizinkan origin localhost, 10.x, 172.16-31.x, 192.168.x saja. Terbukti: `172.32.x`, IP publik, `evil.example`, dan `192.168.1.10.evil.com` tetap diblokir | Selesai |
| 6 | Log server tidak menunjukkan alamat yang dapat dipakai ponsel | Pemilik harus mencari IP sendiri | `server.ts` mencetak alamat LAN saat menyala | Selesai |
| 7 | `.gitignore` root kosong (0 byte) | `.env`, `node_modules`, `build` bisa ikut terkirim | Diisi (termasuk artefak Android) | Selesai |
| 8 | `README.md` root menyatakan "kerangka, semua file kosong" | Menyesatkan | Diperbarui | Selesai |
| 9 | Plugin kamera Capacitor 8 tanpa izin manifest, sehingga **tidak ada dialog izin** di APK; `docs/05` FN-43/45 mengharapkan dialog | Pemilik bisa menulis hasil palsu atau mengira kamera rusak | Catatan di `docs/05` dan `docs/07` | Selesai (hanya dokumentasi; perilaku diverifikasi dari README plugin) |
| 10 | `npm audit`: 3 kerentanan (1 high) lewat `cookie` di `@sveltejs/kit` 2.70.4; perbaikan butuh SvelteKit 3 (breaking) | Rendah: aplikasi SPA statis tanpa kode server SvelteKit saat runtime | **Tidak diperbaiki**; dicatat | Terbuka (disengaja) |

## 3. Bukti Verifikasi (dijalankan di sandbox, bukan klaim)

- Backend (dijalankan **setelah** perubahan backend V.4): `tsc --noEmit` bersih; `scripts/uji-api.mjs` **59 dari 59**; koleksi Postman via Newman: 69 request, 114 assertion, **0 gagal** (API-52 dilewati otomatis karena butuh PostgreSQL dimatikan; sudah dibuktikan manual pada Fase 4).
- Frontend: `svelte-check` 0 galat, 0 peringatan; `vite build` sukses; fallback SPA (`serve -s`) menjawab 200 untuk `/buku/1`.
- Uji browser (Chromium headless, build produksi, backend + PostgreSQL nyata): `e2e-utama` 57, `e2e-kamera` 5, `e2e-tambahan` 11, `cek-ponsel` 24 (360 dan 390 px, 0 masalah), **`e2e-server` 20 (baru)** = **117 pemeriksaan, 0 gagal**.
- `npm run cap:sync` sukses; `cap doctor`: "Android looking great"; plugin terdeteksi: `@capacitor/camera@8.2.8`; `index.html` dan aset tersalin ke `android/app/src/main/assets/public`.
- Instalasi bersih (tanpa `node_modules`/`.env`/`build`): mengikuti panduan menghasilkan `.env` otomatis, `check` 0 galat, build sukses, seed sukses, login admin 200.

**Tidak terverifikasi (jangan dianggap selesai):** build APK dan kompilasi Gradle, instalasi di ponsel, kamera native, tombol Back Android, tampilan di ponsel nyata, konektivitas APK ke API lewat LAN, peringatan "localhost" di mode native, perilaku di Windows secara langsung.

## 4. Berkas yang Berubah/Ditambah (V.3 → V.4)

Baru: `PANDUAN-UJI-MALAM-INI.md`, `Hand Over V.4.md`, `frontend/scripts/pastikan-env.mjs`, `frontend/src/lib/utils/server.ts`, `frontend/src/lib/components/PengaturanServer.svelte`, `frontend/scripts-uji/e2e-server.cjs`.

Diubah: `frontend/package.json` (hook skrip), `frontend/src/lib/api.ts` (alamat server dinamis, `ujiKoneksi`), `frontend/src/routes/login/+page.svelte` (memuat panel), `frontend/android/app/src/main/AndroidManifest.xml`, `backend/src/config/env.ts`, `backend/src/app.ts`, `backend/src/server.ts`, `backend/.env.example`, `.gitignore`, `README.md`, `backend/README.md`, `frontend/README.md`, `frontend/scripts-uji/README.md`, `docs/05` (catatan), `docs/07` (4.2, 4.4, 5).

Tidak diubah: kontrak API (`docs/03`), skema database, logika bisnis, semua halaman dan komponen lain.

## 5. Sisa Pekerjaan (milik pemilik/mesin ber-SDK)

1. Jalankan `PANDUAN-UJI-MALAM-INI.md` tahap A sampai E, laporkan hasil nyata dengan format di akhir panduan.
2. Isi `docs/05` kolom **APK** (FN-41 sampai FN-48). Perhatikan catatan FN-43/45.
3. Isi `docs/06` (tangkapan layar: `api-XX.png`, `api-log-konsol.png`, `db-tabel.png`, `db-relasi.png`, `web-XX.png`, `apk-XX.png`).
4. Centang `docs/09` butir 7, 8, 9, output APK/laporan, tangkapan layar, paket pengumpulan, **hanya** setelah terbukti.
5. Tanyakan: tanggal demo, format pengumpulan, mode API demo (LAN atau HTTPS).
6. Latih skenario `docs/08` satu kali penuh di web dan APK.
7. Pengumpulan: buang `node_modules`, `.env`, `build/`, `android/app/build`; sertakan `.env.example`, seed, APK, `docs/`, koleksi Postman.

## 6. Risiko yang Masih Ada

| Risiko | Penanda | Tindakan |
|---|---|---|
| Gradle pertama kali lama/gagal | unduhan lambat, JDK salah | JDK = `jbr-21`; internet stabil; unduh sebelum hari demo |
| Jaringan ruang demo memisahkan perangkat | `/health` tidak terbuka di browser ponsel | hotspot ponsel lain; atau hosting HTTPS |
| Firewall laptop | ponsel tidak tembus | Node.js: Private networks |
| Data demo berubah | stok/pinjaman berbeda dari skenario | `npm run seed` sebelum latihan |
| `docs/09` tercentang prematur | | centang hanya dengan bukti |

## 7. Prompt Pembuka untuk AI Pelaksana Berikutnya

```
Kamu AI pelaksana lanjutan proyek "Perpustakaan Universitas" (EAS Pengembangan Aplikasi Web).
Backend dan frontend web SUDAH selesai dan teruji; audit V.4 sudah dilakukan (lihat "Hand Over V.4.md").
Baca berurutan: Hand Over V.4.md (seluruhnya), PANDUAN-UJI-MALAM-INI.md, Hand Over V.3.md, docs/09, docs/05, docs/06, docs/07.
Ringkas pemahamanmu dalam 8 poin. JANGAN mengubah backend, kontrak API, atau kode frontend yang teruji
tanpa persetujuan pemilik. JANGAN mencentang butir APK atau mengisi kolom APK tanpa hasil uji ponsel nyata dari pemilik.
JANGAN mengarang hasil uji. Bantu pemilik menjalankan panduan tahap A-E, diagnosis galatnya dari pesan nyata yang ia tempelkan,
lalu bantu mengisi docs/05, docs/06, docs/09 dari hasil nyata.
```
