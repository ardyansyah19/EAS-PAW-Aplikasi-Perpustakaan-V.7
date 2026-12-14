# 06 · Dokumentasi Tangkapan Layar Fitur

Output Tugas 4 meminta **dokumentasi tangkapan layar fitur**. Simpan semua gambar di `docs/screenshots/` memakai nama berikut, lalu isi keterangan setiap gambar.

Panduan: ambil dari aplikasi yang berjalan dengan data seed, tampilkan seluruh jendela termasuk address bar bila di web (agar rute terlihat), dan sembunyikan data pribadi nyata.

## A. Web

| No | Nama File | Yang Harus Terlihat | Fitur/Poin Soal | Keterangan |
|---|---|---|---|---|
| 1 | `web-01-beranda.png` | beranda dengan pencarian dan daftar buku | layout, list rendering | |
| 2 | `web-02-katalog-loading.png` | skeleton/teks memuat | **loading state** | |
| 3 | `web-03-katalog.png` | katalog dengan badge status | list rendering, props | |
| 4 | `web-04-pencarian.png` | hasil pencarian/filter | reaktivitas `$state`/`$derived` | |
| 5 | `web-05-detail-buku.png` | halaman detail | routing dinamis `[id]` | |
| 6 | `web-06-error-state.png` | pesan galat saat API mati | **error state** | |
| 7 | `web-07-register-validasi.png` | validasi form registrasi | validasi sisi klien | |
| 8 | `web-08-login.png` | form login | autentikasi | |
| 9 | `web-09-login-salah.png` | pesan galat login | error state | |
| 10 | `web-10-devtools-token.png` | DevTools → Application → localStorage berisi token | **penyimpanan token JWT** | |
| 11 | `web-11-guard-redirect.png` | akses halaman terproteksi tanpa login → /login | **route guard** | |
| 12 | `web-12-menu-mahasiswa.png` | menu untuk mahasiswa | conditional rendering | |
| 13 | `web-13-menu-admin.png` | menu untuk admin | conditional rendering, otorisasi | |
| 14 | `web-14-tambah-buku.png` | form tambah buku | CRUD: Create | |
| 15 | `web-15-validasi-server.png` | daftar galat validasi dari server | penanganan galat | |
| 16 | `web-16-ubah-buku.png` | form mode ubah | CRUD: Update | |
| 17 | `web-17-hapus-konfirmasi.png` | dialog konfirmasi hapus | CRUD: Delete | |
| 18 | `web-18-pesan-sukses.png` | pesan sukses setelah aksi | feedback UI | |
| 19 | `web-19-tombol-disabled.png` | tombol "Menyimpan..." disabled | feedback UI | |
| 20 | `web-20-anggota.png` | halaman anggota (admin) | CRUD anggota | |
| 21 | `web-21-peminjaman.png` | daftar peminjaman | CRUD peminjaman | |
| 22 | `web-22-buat-peminjaman.png` | form peminjaman | Create | |
| 23 | `web-23-stok-berkurang.png` | stok sebelum dan sesudah pinjam | logika stok server | |
| 24 | `web-24-pengembalian.png` | pengembalian dan stok naik | logika stok server | |
| 25 | `web-25-terlambat-denda.png` | penanda terlambat/denda | nilai tambah | |
| 26 | `web-26-riwayat-mahasiswa.png` | riwayat milik sendiri | otorisasi data | |
| 27 | `web-27-dashboard.png` | dashboard admin | nilai tambah | |
| 28 | `web-28-profil.png` | halaman profil | FR-12 | |
| 29 | `web-29-logout.png` | setelah logout, menu berganti | logout | |
| 30 | `web-30-responsif.png` | tampilan lebar ponsel di DevTools | responsif | |

## B. Mobile (APK)

| No | Nama File | Yang Harus Terlihat | Fitur/Poin Soal |
|---|---|---|---|
| 31 | `apk-01-install.png` | APK terpasang (ikon di ponsel) | build APK |
| 32 | `apk-02-splash-beranda.png` | beranda di ponsel | hybrid |
| 33 | `apk-03-login.png` | login di ponsel | autentikasi |
| 34 | `apk-04-katalog.png` | katalog di ponsel | koneksi API |
| 35 | `apk-05-izin-kamera.png` | dialog izin kamera | **fitur native** |
| 36 | `apk-06-kamera.png` | kamera terbuka | fitur native |
| 37 | `apk-07-foto-pratinjau.png` | foto sebagai pratinjau sampul | fitur native |
| 38 | `apk-08-buku-bersampul.png` | buku dengan sampul hasil foto | fitur native |
| 39 | `apk-09-menu-bawah.png` | bottom navigation | UX mobile |

## C. Backend (pendukung)

| No | Nama File | Yang Harus Terlihat |
|---|---|---|
| 40 | `api-log-konsol.png` | log middleware di terminal |
| 41 | `db-tabel.png` | tabel PostgreSQL (pgAdmin/DBeaver/psql) |
| 42 | `db-relasi.png` | relasi antartabel |
| 43 | `postman-koleksi.png` | koleksi Postman lengkap |

Kriteria gambar siap dikumpulkan: terbaca jelas, urut sesuai nomor, setiap gambar punya keterangan satu kalimat, tidak ada data sensitif.
