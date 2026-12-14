# 05 · Laporan Pengujian Fungsional

Output Tugas 5 meminta **laporan pengujian**, dan butir 9 meminta pengujian fungsional aplikasi. Pengujian dilakukan pada **dua platform**: web (browser) dan APK (ponsel nyata).

**Penguji:** AI pelaksana (uji otomatis Playwright) **Tanggal:** 2026-12-12/13
**Perangkat web:** Chromium headless (Playwright), desktop 1280x800 dan emulasi ponsel 360/390 px, backend + PostgreSQL 16 nyata, data seed. **Perangkat Android:** belum diuji (diisi pemilik) (versi Android: ....)

Status: `✔` lulus, `✘` gagal, `–` belum diuji. Kolom **Web** dan **APK** diisi terpisah.

## A. Autentikasi

| ID | Skenario | Hasil yang Diharapkan | Web | APK |
|---|---|---|---|---|
| FN-01 | Registrasi data valid | akun dibuat, diarahkan ke login | ✔ | – |
| FN-02 | Registrasi form kosong | validasi sisi klien muncul, tidak mengirim | ✔ | – |
| FN-03 | Registrasi email sudah ada | pesan galat dari server tampil | ✔ | – |
| FN-04 | Login benar (admin) | masuk, menu admin tampil | ✔ | – |
| FN-05 | Login benar (mahasiswa) | masuk, menu admin **tidak** tampil | ✔ | – |
| FN-06 | Login salah | pesan galat jelas, tetap di halaman login | ✔ | – |
| FN-07 | Tombol login saat mengirim | tombol disabled, label berubah | ✔ | – |
| FN-08 | Muat ulang halaman | tetap login (token di localStorage) | ✔ | – |
| FN-09 | Logout | token terhapus, menu berganti, ke /login | ✔ | – |
| FN-10 | Token kedaluwarsa | pengguna diarahkan ke login dengan pesan | ✔ | – |

## B. Route Guard dan Otorisasi

| ID | Skenario | Hasil yang Diharapkan | Web | APK |
|---|---|---|---|---|
| FN-11 | Buka /peminjaman tanpa login | diarahkan ke /login | ✔ | – |
| FN-12 | Buka /anggota tanpa login | diarahkan ke /login | ✔ | – |
| FN-13 | Mahasiswa buka /anggota | ditolak/diarahkan, tidak melihat data | ✔ | – |
| FN-14 | Mahasiswa buka /dashboard | ditolak/diarahkan | ✔ | – |
| FN-15 | Mahasiswa tidak melihat tombol tambah/ubah/hapus buku | tombol tidak tampil | ✔ | – |

## C. Katalog Buku

| ID | Skenario | Hasil yang Diharapkan | Web | APK |
|---|---|---|---|---|
| FN-16 | Buka katalog | daftar tampil, skeleton saat memuat | ✔ | – |
| FN-17 | Cari judul | hasil terfilter | ✔ | – |
| FN-18 | Filter kategori | hasil terfilter | ✔ | – |
| FN-19 | Pencarian tanpa hasil | tampilan kosong yang ramah | ✔ | – |
| FN-20 | Buka detail buku | data lengkap + status ketersediaan | ✔ | – |
| FN-21 | Buku stok 0 | badge "Habis" | ✔ | – |
| FN-22 | API mati | pesan galat jelas, bukan layar kosong | ✔ | – |

## D. CRUD Buku (Admin)

| ID | Skenario | Hasil yang Diharapkan | Web | APK |
|---|---|---|---|---|
| FN-23 | Tambah buku valid | pesan sukses, tabel/daftar terbarui | ✔ | – |
| FN-24 | Tambah buku field kosong | validasi klien + daftar galat server | ✔ | – |
| FN-25 | Ubah buku | form masuk mode ubah, tersimpan | ✔ | – |
| FN-26 | Batal ubah | form kembali ke mode tambah | ✔ | – |
| FN-27 | Hapus buku | konfirmasi dulu, lalu terhapus | ✔ | – |
| FN-28 | Hapus buku yang punya riwayat | pesan galat 409 tampil | ✔ | – |
| FN-29 | Klik ganda submit | hanya satu permintaan terkirim | ✔ | – |

## E. Anggota dan Peminjaman (Admin)

| ID | Skenario | Hasil yang Diharapkan | Web | APK |
|---|---|---|---|---|
| FN-30 | Tambah anggota | tersimpan, tampil di daftar | ✔ | – |
| FN-31 | Ubah/hapus anggota | sesuai aturan bisnis | ✔ | – |
| FN-32 | Catat peminjaman | sukses, stok buku berkurang | ✔ | – |
| FN-33 | Pinjam buku stok 0 | pesan "Stok buku habis" | ✔ | – |
| FN-34 | Kembalikan buku | status berubah, stok bertambah | ✔ | – |
| FN-35 | Kembalikan dua kali | ditolak, stok tidak berubah | – | – |
| FN-36 | Peminjaman terlambat | penanda terlambat + denda tampil | ✔ | – |
| FN-37 | Tombol hapus per baris | hanya baris yang diproses yang disabled | ✔ | – |

## F. Mahasiswa

| ID | Skenario | Hasil yang Diharapkan | Web | APK |
|---|---|---|---|---|
| FN-38 | Lihat riwayat | hanya pinjaman miliknya | ✔ | – |
| FN-39 | Ubah profil | tersimpan, nama di header terbarui | ✔ | – |

## G. Dashboard (Admin)

| ID | Skenario | Hasil yang Diharapkan | Web | APK |
|---|---|---|---|---|
| FN-40 | Buka dashboard | angka sesuai data di database | ✔ | – |

## H. Fitur Native dan APK

| ID | Skenario | Hasil yang Diharapkan | Web | APK |
|---|---|---|---|---|
| FN-41 | APK terpasang dan terbuka | halaman awal tampil | n/a | – |
| FN-42 | APK terhubung ke API | katalog termuat | n/a | – |
| FN-43 | Tombol kamera: izin diminta | dialog izin muncul | n/a | – |
| FN-44 | Izin diberikan, ambil foto | foto muncul sebagai pratinjau sampul | n/a | – |
| FN-45 | Izin ditolak | pesan jelas, aplikasi tidak crash | n/a | – |
| FN-46 | Simpan buku dengan foto | sampul tampil di kartu buku | n/a | – |
| FN-47 | Tampilan di layar ponsel | tidak ada scroll horizontal, tombol mudah ditekan | n/a | – |
| FN-48 | Tombol Back Android | perilaku wajar, tidak menutup tiba-tiba di halaman dalam | n/a | – |

> **Catatan pengujian APK (kamera):** pada Capacitor 8 + Android, kamera dibuka lewat aplikasi kamera sistem sehingga **dialog izin tidak muncul** (FN-43) dan "izin ditolak" (FN-45) praktis tidak dapat dipicu. Saat uji di ponsel, catat apa adanya: FN-43 = "tidak ada dialog izin; kamera sistem terbuka langsung" dan untuk FN-45 uji **membatalkan** pengambilan foto (kembali tanpa foto, tanpa crash). Jangan menulis hasil yang tidak terjadi.

## Ringkasan

| Total | Lulus Web | Gagal Web | Lulus APK | Gagal APK |
|---|---|---|---|---|
| 48 | 39 | 0 | 0 | 0 |

## Catatan Temuan

| No | Temuan | Platform | Perbaikan | Status |
|---|---|---|---|---|
| 1 | FN-35 (kembalikan dua kali) tidak bisa dicoba lewat UI: tombol Kembalikan hilang setelah dikembalikan. Penolakan server sudah diuji di Postman (docs/04). | Web | - | Tidak diuji di UI |
| 2 | FN-08 dibuktikan tidak langsung: setelah login, muat ulang ke rute terproteksi tidak melempar ke /login (sesi dipulihkan dari localStorage). | Web | - | Lulus |
| 3 | FN-26: batal ubah menutup form; menekan Tambah Buku membuka form kosong mode tambah. | Web | - | Lulus |
| 4 | FN-47 (ponsel) baru diperiksa lewat emulasi Chromium 360/390 px (tanpa scroll horizontal, target sentuh >= 44px). Pengujian di perangkat Android nyata menunggu pemilik. | Web | - | APK belum diuji |
| 5 | FN-41 s.d. FN-48 (APK, kamera native, tombol Back) belum diuji: sandbox tidak punya Android SDK. Jalur kamera web (pemilih berkas) sudah lulus uji otomatis. | APK | - | Menunggu pemilik |
