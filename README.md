# Dhahariyen — Backend & Database (Laravel + MySQL 8)

Backend bersama sistem POS & pemesanan mandiri QR meja **Dhahariyen** untuk aplikasi Flutter penjual (`mobile/`) dan web pelanggan (`backend/` Blade).

## Struktur Workspace
- `backend/` — Proyek Laravel (API `/api/v1`, database MySQL 8, scheduler, tes, serta Web Pelanggan QR Meja `/m/{kode_qr}` berbasis Blade + Tailwind Vite + Alpine.js)
- `mobile/` — Aplikasi Flutter penjual (4 role: owner, kasir, dapur, kurir; offline-first Drift SQLite; printer ESC/POS). Lihat `mobile/README.md`.
- `design/stitch_warungku_pos_app/` — 19 layar HTML acuan tampilan
- `docs/ERD_Transfortal.jpeg` — Sumber kebenaran skema 18 tabel ERD
- `docs/usecase.jpeg` — Sumber kebenaran cakupan fitur
- `docs/openapi.yaml` — Kontrak OpenAPI 3.0.3 untuk client Flutter

## Prasyarat di Laragon (Windows)
- **PHP 8.3+** (sudah terpasang di `C:\laragon\bin\php\php-8.3.37-Win32-vs16-x64`; pilih versi ini di menu Laragon -> PHP -> Version)
- **MySQL 8.0**
- **Composer 2.x**
- **Node.js 18+ & npm** (untuk aset Blade/Vite)

## Langkah Instalasi di Laragon

1. **Aktifkan PHP 8.3 di Laragon**
   - Buka Laragon -> klik kanan -> **PHP -> Version -> php-8.3.37-Win32-vs16-x64**.
   - Pastikan ekstensi `pdo_mysql`, `mbstring`, `openssl`, `fileinfo`, `gd`, `intl`, `zip` aktif.

2. **Siapkan Database MySQL 8**
   - Jalankan MySQL di Laragon (atau gunakan port `3307` jika port `3306` dipakai service `MySQL80`).
   - Buat database `warungku` dan `warungku_testing`:
     ```sql
     CREATE DATABASE IF NOT EXISTS warungku CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
     CREATE DATABASE IF NOT EXISTS warungku_testing CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
     ```

3. **Konfigurasi `.env` di `backend/`**
   Sesuaikan `DB_HOST`, `DB_PORT`, `DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD`, dan `APP_URL`:
   ```env
   APP_NAME=Dhahariyen
   APP_URL=http://localhost:8000
   APP_TIMEZONE=Asia/Jakarta

   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3307
   DB_DATABASE=warungku
   DB_USERNAME=root
   DB_PASSWORD=
   ```

4. **Instal Dependensi, Storage Link, & Seed Data Demo**
   ```powershell
   cd backend
   composer install
   php artisan key:generate
   php artisan storage:link
   php artisan migrate:fresh --seed
   ```

5. **Jalankan Server Lokal**
   ```powershell
   php artisan serve --host=0.0.0.0 --port=8000
   ```
   *(Atau arahkan Document Root Virtual Host Laragon ke `backend/public`.)*

6. **Jalankan Scheduler Harian (Rekomendasi Menu)**
   ```powershell
   php artisan warungku:generate-rekomendasi
   # atau jalankan scheduler Laravel:
   php artisan schedule:work
   ```

7. **Jalankan Feature Tests**
   ```powershell
   php artisan test
   ```

## Akun Demo (`DemoWarungSeeder`)
Semua akun demo memakai PIN **`123456`**:
| Nama | Role | No HP (Login) |
|---|---|---|
| Bu Sari | `owner` | `081234567890` |
| Mbak Rina | `kasir` | `085790123344` |
| Mas Adi | `dapur` | `081377889900` |
| Mas Budi | `kurir` | `081911223344` |

## Catatan EXTENSION di Luar ERD
Semua tambahan di migration ditandai komentar `// EXTENSION`:
- Tabel `warung_settings` (profil tunggal warung, status buka/tutup, QRIS, pengaturan pesan antar)
- Tabel `jam_operasional` (jadwal 7 hari warung)
- Kolom `payments.klaim_bayar_at` (penanda klaim pembayaran QRIS oleh pelanggan sebelum verifikasi kasir)
- Kolom `orders.public_token` (token 32 karakter akses status & nota tanpa login)
