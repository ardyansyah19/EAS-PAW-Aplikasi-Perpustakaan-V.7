# 01 · Analisis Kebutuhan

Aplikasi **Perpustakaan Universitas**: sistem manajemen buku, anggota, dan peminjaman yang dapat dipakai lewat web dan Android (APK, Capacitor).

## 1. Tujuan

1. Memenuhi seluruh ketentuan **Tugas 3** (backend), **Tugas 4** (frontend), dan **Tugas 5** (hybrid) pada EAS Pengembangan Aplikasi Web.
2. Menghasilkan aplikasi yang **benar-benar dapat didemokan langsung** di depan dosen.
3. Satu proyek terpadu: satu database, satu API, satu frontend, satu APK.

## 2. Aktor

| Aktor | Cara masuk | Tujuan |
|---|---|---|
| Pengunjung (belum login) | tanpa akun | melihat katalog (lihat Keputusan Terbuka K-1) |
| Mahasiswa | registrasi mandiri | mencari buku, melihat riwayat pinjam, mengubah profil |
| Admin | dibuat lewat seed | mengelola buku, anggota, peminjaman, melihat dashboard |

## 3. Kebutuhan Fungsional

| ID | Kebutuhan | Aktor | Prioritas |
|---|---|---|---|
| FR-01 | Registrasi mahasiswa (role selalu `mahasiswa`) | Pengunjung | Wajib |
| FR-02 | Login, token JWT disimpan di klien | Semua | Wajib |
| FR-03 | Logout (hapus token dan state) | Login | Wajib |
| FR-04 | Melihat daftar buku + status ketersediaan | Semua | Wajib |
| FR-05 | Mencari buku (judul/penulis/ISBN) dan filter kategori | Semua | Wajib |
| FR-06 | Melihat detail buku | Semua | Wajib |
| FR-07 | Tambah, ubah, hapus buku | Admin | Wajib |
| FR-08 | Kelola anggota (daftar, tambah, ubah, hapus) | Admin | Wajib |
| FR-09 | Catat peminjaman (stok -1) | Admin | Wajib |
| FR-10 | Catat pengembalian (stok +1) | Admin | Wajib |
| FR-11 | Daftar peminjaman (admin: semua, mahasiswa: miliknya) | Login | Wajib |
| FR-12 | Ubah profil sendiri | Login | Wajib |
| FR-13 | Ambil foto sampul buku lewat kamera (fitur native) | Admin | Wajib (Tugas 5 butir 8) |
| FR-14 | Dashboard ringkasan (total buku, anggota, pinjaman aktif, terlambat) | Admin | Nilai tambah |
| FR-15 | Denda keterlambatan otomatis | Sistem | Nilai tambah |
| FR-16 | Pagination dan pengurutan daftar | Semua | Nilai tambah |
| FR-17 | Mode gelap | Semua | Nilai tambah |

## 4. Aturan Bisnis

| ID | Aturan |
|---|---|
| BR-01 | Registrasi publik **selalu** menghasilkan role `mahasiswa`. Field `role` dari body registrasi diabaikan. Admin hanya dari seed atau dibuat admin lain. |
| BR-02 | Email unik. NIM unik (bila diisi). |
| BR-03 | Password minimal 8 karakter, disimpan sebagai hash bcryptjs, tidak pernah dikirim di respons. |
| BR-04 | Stok tidak boleh negatif (validasi Zod dan constraint database). |
| BR-05 | Buku dengan stok 0 tidak dapat dipinjam (400). |
| BR-06 | Satu mahasiswa maksimal 3 peminjaman berstatus `dipinjam`. |
| BR-07 | Mahasiswa tidak boleh memiliki dua peminjaman aktif untuk buku yang sama. |
| BR-08 | Lama pinjam 7 hari: `tanggalJatuhTempo = tanggalPinjam + 7`. |
| BR-09 | Denda Rp1.000 per hari terlambat, dihitung saat pengembalian (nilai tambah). |
| BR-10 | Peminjaman yang sudah `dikembalikan` ditolak jika dikembalikan lagi, agar stok tidak naik dua kali. |
| BR-11 | Buku yang pernah dipinjam tidak dapat dihapus (409). Anggota yang masih punya peminjaman aktif tidak dapat dihapus (409). |
| BR-12 | Perubahan stok dilakukan **hanya di server** dalam satu transaksi. |
| BR-13 | Mahasiswa hanya boleh melihat peminjaman miliknya, dicek di server dari id pada token. |

## 5. Kebutuhan Non-Fungsional

- **Keamanan:** hash password, JWT dengan masa berlaku, otorisasi role di server, CORS terkontrol, query berparameter (TypeORM), validasi Zod di setiap input, header keamanan dasar.
- **Konsistensi API:** semua respons memakai envelope yang sama (lihat `03-dokumentasi-endpoint-api.md`).
- **Kegunaan:** responsif (ponsel dan desktop), umpan balik jelas (loading, sukses, galat), target sentuh minimal 44px.
- **Ketahanan demo:** data seed siap pakai, skenario demo tertulis, rencana cadangan tersedia.

## 6. Keputusan Terbuka (perlu dikonfirmasi sebelum implementasi)

| ID | Pertanyaan | Usulan awal |
|---|---|---|
| K-1 | Katalog buku dapat dilihat tanpa login? | Ya, API `GET /buku` terbuka (sesuai Bab 12). Halaman anggota, peminjaman, riwayat, dashboard, profil dilindungi guard. |
| K-2 | Fitur native: kamera atau geolokasi? | Kamera untuk foto sampul buku. |
| K-3 | Denda ditampilkan atau tidak? | Ya bila waktu cukup (nilai tambah). |
| K-4 | Backend untuk demo APK: LAN atau hosting? | Utamakan hosting HTTPS jika sempat, LAN sebagai cadangan. |
| K-5 | Mahasiswa dapat mengajukan peminjaman sendiri? | Tidak. Admin yang mencatat, agar alur sederhana. |

## 7. Risiko

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Build APK gagal (SDK/Gradle/JDK) | Tugas 5 tidak terpenuhi | Coba build kosong lebih awal |
| APK tidak bisa menjangkau API | Demo APK gagal | Siapkan IP LAN + cleartext, atau hosting HTTPS |
| Waktu habis sebelum dokumentasi | Output tidak lengkap | Isi dokumen pengujian sambil mengerjakan |
| Fitur terlalu banyak | Fitur wajib setengah jadi | Kerjakan wajib dulu, nilai tambah belakangan |
