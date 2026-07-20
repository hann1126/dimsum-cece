# 🥟 Dimsum Cece — Sistem Informasi Pemesanan UMKM

Aplikasi web berbasis PHP Native (MVC) untuk manajemen pemesanan, katalog produk, dan laporan keuangan UMKM **Dimsum Cece**, Pekanbaru, Riau.

---

## 📋 Daftar Isi

- [Fitur Utama](#-fitur-utama)
- [Teknologi yang Digunakan](#-teknologi-yang-digunakan)
- [Struktur Proyek](#-struktur-proyek)
- [Prasyarat](#-prasyarat)
- [Instalasi](#-instalasi)
- [Konfigurasi](#-konfigurasi)
- [Akun Default](#-akun-default)
- [Screenshot](#-screenshot)
- [Lisensi](#-lisensi)

---

## ✨ Fitur Utama

### 👤 Pelanggan
| Fitur | Keterangan |
|---|---|
| Katalog Produk | Tampil produk dengan filter pencarian, badge terlaris & stok menipis |
| Keranjang Belanja | Tambah, kurangi, dan hapus item — berbasis PHP Session |
| Checkout | Pilih tanggal & jam pengambilan, metode pembayaran, catatan pesanan |
| Riwayat Pesanan | Pantau status pesanan real-time, upload bukti pembayaran |
| Profil UMKM | Informasi toko, galeri menu, jam operasional, kontak WhatsApp |

### 🔐 Admin
| Fitur | Keterangan |
|---|---|
| Kelola Produk | CRUD produk dengan upload foto, toggle status tersedia, tandai terlaris |
| Kelola Pesanan | Update status pesanan (Menunggu → Diproses → Siap Diambil → Selesai) |
| Cetak Laporan | Filter rentang tanggal (hari ini / minggu / bulan / custom), ekspor PDF |
| Proteksi Halaman | Middleware role-based: hanya `admin` yang bisa akses panel |

---

## 🛠 Teknologi yang Digunakan

| Layer | Teknologi |
|---|---|
| Backend | PHP 8.x — arsitektur MVC Native (tanpa framework) |
| Database | MySQL / MariaDB via PDO (Prepared Statements) |
| Frontend | Bootstrap 5, FontAwesome 5, Google Fonts (Raleway & Open Sans) |
| Template | Fruitables (customer) · Dashmin (admin) |
| Server | Apache + XAMPP |

---

## 📁 Struktur Proyek

```
dimsum-cece/
├── admin/                      # Aset UI template admin (Dashmin)
│   └── dashmin-1.0.0/
│       ├── css/
│       └── js/
│
├── app/                        # Inti aplikasi MVC
│   ├── config/
│   │   ├── Config.example.php  # Template konfigurasi URL (salin → Config.php)
│   │   └── Database.example.php# Template koneksi DB (salin → Database.php)
│   ├── controllers/
│   │   ├── AuthController.php  # Login & logout
│   │   ├── HomeController.php  # Halaman pelanggan (katalog, keranjang, checkout)
│   │   ├── PesananController.php# Manajemen pesanan & cetak laporan
│   │   └── ProdukController.php# CRUD produk
│   ├── models/
│   │   ├── KategoriModel.php
│   │   ├── ProdukModel.php
│   │   └── UserModel.php
│   └── views/
│       ├── admin/              # View panel admin
│       │   ├── daftar_produk.php
│       │   ├── tambah_produk.php
│       │   ├── edit_produk.php
│       │   ├── pesanan.php
│       │   ├── filter_laporan.php
│       │   └── cetak_laporan.php
│       └── customer/           # View halaman pelanggan
│           ├── _navbar.php     # Partial: navbar (di-include semua halaman)
│           ├── _footer.php     # Partial: footer (di-include semua halaman)
│           ├── home.php
│           ├── keranjang.php
│           ├── checkout.php
│           ├── riwayat.php
│           ├── profil.php
│           ├── login.php
│           └── register.php
│
├── database/
│   └── dimsum_cece.sql         # Schema + seed data database
│
├── fruitables-1.0.0/           # Aset UI template customer (Fruitables)
│   ├── css/
│   ├── img/
│   └── js/
│
├── public/                     # Document root web server
│   ├── index.php               # Front controller / router
│   ├── .htaccess               # URL rewriting
│   └── uploads/                # Upload foto produk & bukti pembayaran
│
└── README.md
```

---

## 📦 Prasyarat

Pastikan sudah terinstal:

- **XAMPP** (Apache + MySQL/MariaDB + PHP ≥ 8.0)  
  → [https://www.apachefriends.org/download.html](https://www.apachefriends.org/download.html)
- **Git**  
  → [https://git-scm.com/downloads](https://git-scm.com/downloads)
- Browser modern (Chrome / Firefox / Edge)

---

## 🚀 Instalasi

### 1. Clone repositori

```bash
# Masuk ke folder htdocs XAMPP
cd C:/xampp/htdocs

# Clone proyek
git clone https://github.com/username/dimsum-cece.git
```

### 2. Buat file konfigurasi

```bash
cd dimsum-cece

# Salin template konfigurasi
cp app/config/Config.example.php app/config/Config.php
cp app/config/Database.example.php app/config/Database.php
```

### 3. Import database

1. Buka **phpMyAdmin** → `http://localhost/phpmyadmin`
2. Buat database baru bernama `dimsum_cece`
3. Klik tab **Import** → pilih file `database/dimsum_cece.sql` → klik **Go**

### 4. Buat folder uploads

Folder `public/uploads/` sudah ada (berisi `.gitkeep`). Pastikan dapat ditulis oleh web server.

### 5. Jalankan aplikasi

Buka browser dan akses:

```
http://localhost/dimsum-cece/public
```

---

## ⚙️ Konfigurasi

### `app/config/Config.php`

```php
// Sesuaikan jika nama folder berbeda
define('BASEURL', 'http://localhost/dimsum-cece/public');
```

### `app/config/Database.php`

```php
private $host     = "localhost";
private $db_name  = "dimsum_cece";  // Nama database yang sudah dibuat
private $username = "root";          // Username MySQL
private $password = "";              // Password MySQL (kosong untuk XAMPP default)
```

---

## 🔑 Akun Default

Setelah import database, tersedia akun berikut:

| Role | Username | Password |
|---|---|---|
| Admin | `admin` | `admin123` |

> ⚠️ **Penting:** Segera ganti password default setelah pertama kali login di lingkungan produksi.

Akun pelanggan dibuat melalui halaman **Register** (`/auth/register`).

---

## 🗺 Alur Penggunaan

### Pelanggan
```
Register / Login → Lihat Katalog → Tambah ke Keranjang
→ Ubah Jumlah / Hapus → Checkout (pilih slot waktu)
→ Upload Bukti Pembayaran → Pantau Status di Riwayat Pesanan
```

### Admin
```
Login Admin → Kelola Produk (CRUD + toggle status)
→ Kelola Pesanan (update status tiap order)
→ Cetak Laporan (pilih rentang tanggal → pratinjau → print/PDF)
```

---

## 🗄 Skema Database

```
users           — Data akun pelanggan & admin
kategori        — Kategori produk
produk          — Data menu dimsum
pesanan         — Header transaksi pesanan pelanggan
detail_pesanan  — Rincian produk per pesanan
pembayaran      — Bukti transfer pembayaran
```

---

## 📝 Catatan Pengembangan

- Arsitektur **MVC Native PHP** tanpa framework — cocok untuk pembelajaran.
- Semua query database menggunakan **PDO Prepared Statements** untuk mencegah SQL Injection.
- **CSRF token** diterapkan pada form tambah produk, edit produk, dan keranjang belanja.
- Foto produk dan bukti pembayaran disimpan di `public/uploads/` — **tidak di-track oleh Git**.
- File konfigurasi (`Config.php`, `Database.php`) juga **tidak di-track** untuk keamanan kredensial.

---

## 📄 Lisensi

Proyek ini dikembangkan untuk keperluan akademis dan UMKM lokal.  
Template frontend menggunakan lisensi masing-masing:
- **Fruitables** — [HTML Codex](https://htmlcodex.com) / [ThemeWagon](https://themewagon.com)
- **Dashmin** — [HTML Codex](https://htmlcodex.com)

---

> Dibuat dengan ❤️ untuk **Dimsum Cece** — Pekanbaru, Riau 🥟
