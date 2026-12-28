# Dhahariyen — POS & Pemesanan QR UMKM

Sistem POS dan pemesanan mandiri berbasis QR **Dhahariyen** untuk operasional warung makan/UMKM, terdiri dari aplikasi Flutter penjual (`mobile/`) dan backend Laravel + web pelanggan (`backend/`).

## Struktur Workspace
- `backend/` — Proyek Laravel (REST API `/api/v1`, Web Pelanggan QR Meja `/m/{kode_qr}` & QR Pengantaran `/m/ANTAR-{id}` berbasis Blade + Tailwind + Alpine.js, serta konfigurasi deploy Docker/Vercel).
- `mobile/` — Aplikasi Android/Flutter penjual untuk 4 peran (`owner`, `kasir`, `dapur`, `kurir`), mendukung isolasi multi-warung (`Daftar Warung Baru`), bukti pembayaran wajib untuk QRIS/Transfer, laporan dana bersih, dan cetak struk/QR. Lihat `mobile/README.md`.
- `design/` — Referensi desain antarmuka.
- `docs/` — Dokumentasi ERD (`ERD_Transfortal.jpeg`), Use Case (`usecase.jpeg`), kontrak OpenAPI (`openapi.yaml`), dan panduan persiapan Supabase (`PERSIAPAN_SUPABASE.md`).

## Prasyarat Menjalankan Lokal
- PHP 8.3+ (ekstensi `pdo_pgsql` atau `pdo_mysql`, `mbstring`, `openssl`, `fileinfo`, `gd`, `intl`, `zip`)
- PostgreSQL / Supabase atau MySQL 8.0
- Composer 2.x
- Node.js 18+ & npm (hanya jika ingin membangun ulang aset Vite)

## Instalasi Backend Lokal

1. **Salin dan sesuaikan `.env`**
   Salin `backend/.env.example` menjadi `backend/.env`, lalu isi konfigurasi database lokal atau Supabase (lihat `docs/PERSIAPAN_SUPABASE.md`). Jangan pernah menaruh file `.env` asli ke repository Git.

2. **Instal dependensi, migrasi, & data contoh**
   ```powershell
   cd backend
   composer install
   php artisan key:generate
   php artisan storage:link
   php artisan migrate
   php artisan db:seed --class=DemoWarungSeeder
   ```

3. **Jalankan server lokal**
   ```powershell
   php artisan serve --host=0.0.0.0 --port=8000
   ```

4. **Jalankan scheduler & pengujian (opsional)**
   ```powershell
   php artisan warungku:generate-rekomendasi
   php artisan test
   ```

## Deployment Produksi
Backend dideploy ke Vercel menggunakan `backend/Dockerfile.vercel` dengan Root Directory `backend`, terhubung ke PostgreSQL (Supabase). Seluruh kredensial (`APP_KEY`, `DB_HOST`, `DB_USERNAME`, `DB_PASSWORD`) disimpan di **Environment Variables** Vercel, bukan di repository ini.

## Akun Demo Uji Coba (`DemoWarungSeeder`)
Penguji dapat membuat akun warung terpisah langsung melalui tombol **Daftar Warung Baru** pada halaman login aplikasi, atau menggunakan akun demo (PIN: **`123456`**):

| Nama | Role | No. HP (Login) |
|---|---|---|
| Bu Sari | `owner` | `081234567890` |
| Mbak Rina | `kasir` | `085790123344` |
| Mas Adi | `dapur` | `081377889900` |
| Mas Budi | `kurir` | `081911223344` |

## Catatan Fitur Tambahan di Luar ERD Awal
- Isolasi data multi-warung berbasis `warung_id` pada tabel operasional.
- Tabel `warung_settings` (profil warung, status buka/tutup, QRIS warung, dan pengaturan pengantaran).
- Tabel `jam_operasional` (jadwal operasional 7 hari).
- Kolom `payments.klaim_bayar_at` & `payments.bukti_pembayaran_url` (wajib unggah bukti pembayaran untuk verifikasi QRIS/Transfer).
- Kolom `orders.public_token` (token akses status pesanan & nota pelanggan tanpa login).
