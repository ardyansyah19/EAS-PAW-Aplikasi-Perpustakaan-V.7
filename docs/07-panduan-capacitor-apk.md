# 07 · Panduan Capacitor dan Build APK

Panduan ini memenuhi Tugas 5 butir 6 (integrasi Capacitor), 7 (build APK), dan 8 (fitur native). Versi paket dan JDK bisa berbeda; **cocokkan dengan dokumentasi resmi Capacitor versi yang terpasang** sebelum menjalankan.

## 1. Prasyarat

- Node.js dan npm
- Android Studio (termasuk Android SDK dan emulator/driver USB)
- JDK sesuai kebutuhan versi Capacitor/Android Gradle Plugin (Android Studio biasanya membawa JDK sendiri)
- Ponsel Android dengan **Opsi Pengembang** dan **USB debugging** aktif (atau pasang APK manual)
- Frontend sudah bisa `npm run build` tanpa galat

## 2. Syarat build frontend (dari Bab 11)

- `@sveltejs/adapter-static` dengan `fallback: "index.html"` pada `svelte.config.js`
- `export const prerender = false` pada `src/routes/+layout.ts` (mode SPA). Pertimbangkan juga `ssr = false` agar tidak ada render server.
- Hasil build ada di folder **`build/`**, dan itulah `webDir` Capacitor.
- `PUBLIC_API_URL` **disisipkan saat build**. Mengubah `.env` tidak berpengaruh sampai `npm run build` diulang, lalu `npx cap sync`.

## 3. Langkah-langkah

1. Pasang paket:
   `npm install @capacitor/core @capacitor/android @capacitor/camera`
   `npm install -D @capacitor/cli`
2. Inisialisasi (sekali): `npx cap init "Perpustakaan Universitas" com.untag.perpustakaan --web-dir=build`
3. Atur `capacitor.config.ts` (lihat bagian 4).
4. Build web: `npm run build`
5. Tambah platform (sekali): `npx cap add android`
6. Sinkronkan setiap ada perubahan web: `npx cap sync android`
7. Buka di Android Studio: `npx cap open android`
8. Tunggu Gradle sync selesai, lalu **Build → Build Bundle(s) / APK(s) → Build APK(s)**. Hasil `app-debug.apk` ada di `android/app/build/outputs/apk/debug/`.
9. Pasang ke ponsel: jalankan dari Android Studio (Run) atau salin APK dan pasang manual.

Setiap kali kode atau `PUBLIC_API_URL` berubah: **build web → sync → build ulang APK**.

## 4. Konfigurasi yang menentukan demo berhasil

### 4.1 Alamat API

`localhost` di ponsel merujuk ke ponsel itu sendiri, bukan laptop. Pilihan:

| Opsi | `PUBLIC_API_URL` | Syarat | Kelebihan/Kekurangan |
|---|---|---|---|
| A. LAN | `http://192.168.x.x:3000/api` | laptop dan ponsel satu Wi-Fi, firewall mengizinkan port, backend listen di `0.0.0.0` | cepat; **rawan** jaringan ruang ujian (client isolation) |
| B. Hosting HTTPS | `https://<domain-backend>/api` | backend + PostgreSQL di-deploy | lebih stabil; butuh waktu persiapan |
| C. Hotspot ponsel | IP laptop di hotspot ponsel lain | laptop tersambung hotspot | cadangan bila Wi-Fi bermasalah |

Cek alamat IP laptop: `ipconfig` (Windows) / `ip a` (Linux/macOS). Uji dulu dari **browser ponsel**: buka `http://IP:3000/api/health`. Bila gagal di browser ponsel, APK pasti gagal juga.

### 4.2 HTTP vs HTTPS (mixed content)

WebView Capacitor secara bawaan memakai skema `https`. Halaman `https` yang memanggil API `http` dapat **diblokir sebagai mixed content**. Untuk opsi LAN (HTTP), atur di `capacitor.config.ts`:

- `server.androidScheme` ke `http`, dan
- `server.cleartext` ke `true`

Setelah mengubahnya jalankan `npx cap sync android`. Dengan skema `http`, origin WebView menjadi `http://localhost`, sehingga **harus ada di `CORS_ORIGINS`** backend. Verifikasi origin sebenarnya lewat log atau header `Origin` pada permintaan.

Bila memakai HTTPS (opsi B), konfigurasi ini tidak diperlukan.

Catatan teknis (terverifikasi pada Capacitor 8): `server.cleartext` **tidak** langsung mengubah manifest aplikasi. `npx cap sync`
menyuntikkan `android:usesCleartextTraffic="true"` ke manifest pustaka `capacitor-cordova-android-plugins`, lalu digabung ke APK
oleh manifest merger. Agar tidak bergantung pada hal tersirat itu, atribut yang sama juga ditulis **eksplisit** di
`android/app/src/main/AndroidManifest.xml`. Untuk produksi sungguhan: pakai HTTPS dan hapus atribut ini beserta `cleartext`.

### 4.4 Pengaturan server di dalam aplikasi (tanpa build ulang)

`PUBLIC_API_URL` hanya menjadi alamat **bawaan**. Di layar **Masuk** ada panel **Pengaturan server**: ketik `IP:port`
(mis. `192.168.1.5:3000`, otomatis dirapikan menjadi `http://192.168.1.5:3000/api`), tekan **Uji koneksi** (memanggil
`/health`), lalu **Simpan**. Pilihan tersimpan di perangkat dan dipakai untuk semua permintaan berikutnya. Di APK, bila alamat
masih `localhost`, panel terbuka otomatis dengan peringatan. **Setel ulang** mengembalikan ke alamat bawaan build. Dengan fitur
ini, IP laptop yang berganti (Wi-Fi atau hotspot lain) tidak lagi mengharuskan build ulang APK.

### 4.3 CORS

Daftarkan origin berikut di backend: `http://localhost`, `https://localhost`, `capacitor://localhost` selain origin dev web. Header `Authorization` dan `Content-Type` harus diizinkan.

## 5. Fitur native: Kamera (usulan K-2)

- Paket: `@capacitor/camera`
- Dipakai di: `frontend/src/lib/native/kamera.ts` (fungsi pembungkus) dan `CameraButton.svelte` (tombol UI)
- Alur: tombol "Ambil Foto Sampul" → minta izin → buka kamera → hasil (base64/data URL) → pratinjau → ikut terkirim sebagai field `sampul` saat simpan buku
- **Perkecil gambar** (kualitas/lebar maksimum pada opsi plugin) agar body tidak terlalu besar; naikkan limit `express.json` di backend
- Di web (browser), plugin kamera memakai fallback pemilih file/kamera web. Pastikan perilaku ini tidak merusak halaman.
- Izin Android: plugin `@capacitor/camera` 8 **tidak membutuhkan izin manifest** (kecuali `saveToGallery`, yang tidak dipakai) karena membuka aplikasi kamera sistem lewat intent. Akibatnya **tidak ada dialog izin kamera** di APK; itu perilaku normal, bukan kegagalan (lihat catatan FN-43 di `docs/05`). Jangan menambah izin `CAMERA` ke manifest tanpa kebutuhan, karena justru mewajibkan alur izin runtime.
- Tangani **izin ditolak** dan **pengguna membatalkan** tanpa crash (kasus FN-43 sampai FN-45).

Alternatif bila kamera bermasalah: geolokasi memakai `@capacitor/geolocation` (misalnya menampilkan lokasi anggota saat peminjaman), dengan alur izin serupa.

## 6. Ikon dan nama aplikasi

- Nama aplikasi diatur di `capacitor.config.ts` (`appName`) dan `android/app/src/main/res/values/strings.xml`.
- Ikon dan splash: ganti di `android/app/src/main/res/` (opsional, nilai tambah tampilan).

## 7. Masalah Umum

| Gejala | Kemungkinan Penyebab | Tindakan |
|---|---|---|
| Layar putih di APK | `webDir` salah / `build/` kosong / galat JS | cek `capacitor.config.ts`, build ulang, `chrome://inspect` untuk konsol WebView |
| Katalog gagal dimuat | IP salah, firewall, CORS, mixed content | uji di browser ponsel, cek log backend, cek 4.1-4.3 |
| Perubahan tidak muncul | lupa build/sync | `npm run build && npx cap sync android`, build ulang APK |
| `PUBLIC_API_URL` lama masih dipakai | nilai disisipkan saat build | build web ulang |
| Gradle gagal | versi JDK/SDK tidak cocok | gunakan JDK bawaan Android Studio, sync ulang |
| Rute `/buku` 404 saat dimuat ulang | tidak ada fallback | pastikan `fallback: "index.html"` |
| Kamera tidak muncul | izin belum disetujui/tidak ada di manifest | cek izin aplikasi di pengaturan ponsel |

Debug WebView dari laptop: sambungkan ponsel via USB, buka `chrome://inspect` di Chrome desktop.

## 8. Checklist Sebelum Hari Demo

- [ ] APK terbaru terpasang di ponsel (bukan versi lama)
- [ ] `PUBLIC_API_URL` di APK sesuai jaringan hari itu
- [ ] Backend dan PostgreSQL hidup, seed dijalankan ulang
- [ ] `http://IP:3000/api/health` terbuka di browser ponsel
- [ ] Izin kamera sudah pernah diuji
- [ ] Cadangan: APK juga disalin ke ponsel kedua / tersimpan di cloud
