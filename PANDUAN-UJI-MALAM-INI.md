# Panduan Uji Malam Ini

Urutannya sengaja dari yang paling aman ke yang paling berisiko. Jika satu tahap macet, tahap sebelumnya tetap sudah memberi bukti bahwa aplikasi bekerja.

| Tahap | Tujuan | Perkiraan waktu | Butuh |
|---|---|---|---|
| A | Backend hidup | 10 menit | Node.js, PostgreSQL |
| B | Web jalan di laptop | 10 menit | A |
| C | Web jalan di **ponsel** (lewat browser) | 10 menit | A, B, Wi-Fi sama |
| D | Build APK | 20-40 menit (unduhan Gradle pertama) | Android Studio, internet |
| E | Uji APK di ponsel | 15 menit | D |

Perintah di bawah memakai gaya Windows (CMD/PowerShell). Di Linux/macOS ganti `copy` dengan `cp`.

---

## Tahap A · Backend

**Prasyarat:** `node -v` harus 22 atau lebih. PostgreSQL berjalan. Buat database kosong (sekali saja):

```
psql -U postgres -c "CREATE DATABASE perpustakaan;"
```

(Atau lewat pgAdmin: klik kanan Databases > Create > nama `perpustakaan`.)

```
cd backend
npm install
copy .env.example .env
```

Buka `backend/.env` dan isi:

| Variabel | Isi |
|---|---|
| `DB_PASSWORD` | password PostgreSQL Anda |
| `JWT_SECRET` | string acak minimal 32 karakter. Buat dengan: `node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"` |
| `ADMIN_PASSWORD` | password admin yang Anda pilih (minimal 8 karakter) |
| `CORS_ALLOW_LAN` | `true` (agar ponsel di Wi-Fi yang sama bisa mengakses; untuk uji tahap C) |

Lalu:

```
npm run seed
npm run dev
```

**Berhasil bila:**
- Terminal menampilkan `[db] Terhubung ke PostgreSQL ...` dan `Perpustakaan API berjalan`.
- Di bawahnya ada baris **alamat untuk ponsel**, mis. `http://192.168.1.5:3000/api`. **Catat alamat itu**, dipakai di tahap C dan E.
- Browser `http://localhost:3000/api/health` menampilkan `"success":true`.

Saat Windows memunculkan jendela **Windows Defender Firewall** untuk Node.js, centang **Private networks** lalu **Allow access**. Tanpa ini ponsel tidak bisa terhubung.

Akun hasil seed:

| Peran | Email | Password |
|---|---|---|
| Admin | `admin@perpus.test` | `ADMIN_PASSWORD` Anda |
| Mahasiswa | `mahasiswa1@perpus.test` ... `mahasiswa5@perpus.test` | `Mahasiswa123` |

> Setiap kali ingin mengulang dari data bersih (misalnya sebelum latihan demo): hentikan server (Ctrl+C), jalankan `npm run seed`, lalu `npm run dev`.

---

## Tahap B · Web di laptop

Terminal baru:

```
cd frontend
npm install
npm run dev
```

`frontend/.env` dibuat otomatis. Buka `http://localhost:5173`.

**Uji cepat (10 menit), centang satu per satu:**

1. Beranda tampil dengan buku. Cari "Clean" lalu buka detailnya.
2. Masuk sebagai **admin** > masuk ke **Dashboard** (angka tampil).
3. **Buku** > Tambah buku baru (isi semua kolom, stok 3) > muncul di daftar.
4. Ubah buku itu (stok jadi 5) > hapus buku itu > ada konfirmasi dan hilang dari daftar.
5. **Peminjaman** > catat pinjam (anggota Ahmad Fauzi + buku "SQL untuk Pemula" yang stok 0) > **harus ditolak** dengan pesan stok habis.
6. Catat pinjam dengan buku yang stoknya ada > stok berkurang 1. Kembalikan > stok bertambah 1.
7. Peminjaman nomor 5 bertanda **terlambat** dengan denda berjalan.
8. **Keluar**, lalu masuk sebagai **mahasiswa1** > menu **Riwayat** hanya memuat pinjamannya. Coba buka `/anggota` langsung di address bar > Anda dialihkan dan halaman admin tidak tampil.

Bila ada yang tidak sesuai, catat langkah dan pesan galatnya.

---

## Tahap C · Web di ponsel (belum APK)

Tahap ini membuktikan jaringan, firewall, dan CORS benar **sebelum** repot dengan APK.

1. Laptop dan ponsel di **Wi-Fi yang sama**. (Wi-Fi kampus/kafe sering memisahkan perangkat; bila gagal, pakai hotspot ponsel lain dan sambungkan laptop ke situ.)
2. Di ponsel, buka Chrome: `http://IP-LAPTOP:3000/api/health` (IP dari baris "alamat untuk ponsel" tadi). Harus tampil `"success":true`. **Jika ini gagal, APK pasti gagal juga**; periksa firewall dan Wi-Fi.
3. Hentikan `npm run dev` frontend, jalankan agar bisa diakses dari luar:
   ```
   npm run dev -- --host
   ```
4. Di ponsel buka `http://IP-LAPTOP:5173`.
5. Di layar **Masuk**, buka **Pengaturan server**, ketik `IP-LAPTOP:3000`, tekan **Uji koneksi** (harus hijau "Terhubung"), lalu **Simpan**.
6. Masuk sebagai admin, tambah buku dengan tombol foto (ponsel akan membuka kamera). Foto muncul sebagai sampul di kartu buku.

---

## Tahap D · Build APK

**Prasyarat:** Android Studio versi terbaru (yang membawa JDK 21 dan Android SDK). Proyek memakai Android Gradle Plugin 8.13, Gradle 8.14.3 (diunduh otomatis), compileSdk 36, minSdk 24.

```
cd frontend
npm install
npm run cap:sync
npm run cap:open
```

`npm run cap:sync` membangun web lalu menyalinnya ke proyek Android. `npm run cap:open` membuka Android Studio.

Di Android Studio:

1. Tunggu **Gradle sync** selesai (pertama kali lama karena mengunduh; butuh internet).
2. Menu **Build > Build Bundle(s) / APK(s) > Build APK(s)**.
3. Setelah selesai, klik **locate** di notifikasi. Berkas: `frontend/android/app/build/outputs/apk/debug/app-debug.apk`.
4. Pasang ke ponsel: kirim `app-debug.apk` (kabel/WhatsApp/Drive), buka di ponsel, izinkan **Install dari sumber tidak dikenal**. Atau sambungkan USB (USB debugging aktif) dan tekan **Run** di Android Studio.

Bila Gradle gagal karena JDK: **File > Settings > Build, Execution, Deployment > Build Tools > Gradle > Gradle JDK** pilih `jbr-21` (JetBrains Runtime bawaan).

---

## Tahap E · Uji APK di ponsel

Backend harus tetap hidup (tahap A) dan laptop-ponsel satu Wi-Fi.

1. Buka aplikasi **Perpustakaan Universitas**. Layar awal tampil.
2. Buka layar **Masuk**. Panel **Pengaturan server** terbuka otomatis dengan peringatan "masih localhost". Itu **normal** pada pemasangan pertama.
3. Ketik `IP-LAPTOP:3000`, **Uji koneksi** (hijau), **Simpan**.
4. Beranda dan **Buku** memuat katalog.
5. Masuk sebagai admin > **Buku** > Tambah > **Ambil Foto**:
   - Kamera sistem terbuka. **Tidak ada dialog izin kamera**: itu perilaku normal plugin ini (kamera sistem dibuka lewat intent).
   - Ambil foto > pratinjau tampil > isi data > Simpan > sampul tampil di kartu buku.
   - Coba juga **batal** saat kamera terbuka > kembali tanpa foto dan tanpa crash.
6. Tombol **Back** Android: di halaman dalam kembali ke halaman sebelumnya, tidak menutup aplikasi tiba-tiba.
7. Tampilan: tidak ada scroll ke samping, tombol nyaman ditekan.
8. Masuk sebagai mahasiswa1 > **Riwayat** hanya miliknya.

Catat hasil nyata ke `docs/05` kolom **APK** (FN-41 sampai FN-48) dan ambil tangkapan layar untuk `docs/06`. **Jangan menulis hasil yang tidak terjadi.**

---

## Jika Ada Masalah

| Gejala | Penyebab paling mungkin | Tindakan |
|---|---|---|
| `npm run dev` backend: "variabel belum diisi" | `.env` backend belum lengkap | isi `DB_PASSWORD`, `JWT_SECRET` (>= 32 karakter), `ADMIN_PASSWORD` |
| Backend: gagal terhubung database | PostgreSQL mati / password salah / database belum dibuat | nyalakan PostgreSQL, cek `DB_PASSWORD`, `CREATE DATABASE perpustakaan;` |
| Web: "Tidak dapat terhubung ke server" | backend mati atau alamat salah | cek `http://localhost:3000/api/health`; di layar Masuk > Pengaturan server > Uji koneksi |
| Ponsel tidak bisa buka `http://IP:3000/api/health` | firewall, Wi-Fi memisahkan perangkat, IP salah | izinkan Node.js di Private networks; coba hotspot; cek IP dengan `ipconfig` |
| Uji koneksi merah padahal health terbuka di browser ponsel | CORS memblokir | di `backend/.env` set `CORS_ALLOW_LAN=true` lalu restart backend (untuk APK, origin `http://localhost` sudah ada di bawaan) |
| Layar putih di APK | build web tidak tersalin | `npm run cap:sync` ulang lalu build ulang APK; `chrome://inspect` untuk konsol |
| APK menampilkan versi lama | lupa sinkron | `npm run cap:sync`, build APK ulang, pasang ulang |
| Gradle gagal | JDK/SDK/internet | Gradle JDK = jbr-21, pastikan internet, **Sync Project with Gradle Files** |
| Foto ditolak server | ukuran/format | aplikasi sudah memperkecil foto; ambil ulang |
| Login 401 "sesi berakhir" setelah restart `seed` | token lama milik data lama | keluar, masuk lagi |

## Setelah Selesai, Laporkan

```
Tahap A/B/C/D/E : berhasil / gagal (di langkah ...)
Pesan galat      : (salin persis)
Perangkat        : (merk ponsel, versi Android)
Jaringan         : (Wi-Fi rumah / kampus / hotspot)
```
