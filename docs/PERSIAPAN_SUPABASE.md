# Persiapan Database Supabase untuk Dhahariyen

Status: **panduan persiapan**. Migrasi belum pernah dijalankan di Postgres/Supabase.

## Gambaran
- Supabase dipakai sebagai **database Postgres** saja.
- Login tetap memakai Laravel Sanctum, bukan Supabase Auth.
- Aplikasi HP dan web tetap lewat API Laravel. Jangan taruh password database atau `service_role` key di aplikasi HP.
- Satu instalasi masih untuk satu warung. Gunakan satu project (atau satu schema) per warung.

## 1. Buat project
1. Buat project di supabase.com, pilih region terdekat (misalnya Singapore).
2. Simpan password database di tempat aman.
3. Di SQL Editor jalankan:
```sql
create schema if not exists warungku;
```
Schema `public` terekspos lewat Data API Supabase, jadi tabel aplikasi ditaruh di schema terpisah. Pastikan `warungku` **tidak** ditambahkan ke "Exposed schemas".

## 2. Ubah konfigurasi
`backend/config/database.php`, bagian `pgsql`:
```php
'search_path' => env('DB_SCHEMA', 'public'),
```
`backend/.env` (salin host dan user dari tombol **Connect** > **Session pooler**):
```env
DB_CONNECTION=pgsql
DB_HOST=aws-XXXX.pooler.supabase.com
DB_PORT=5432
DB_DATABASE=postgres
DB_USERNAME=postgres.PROJECT_REF
DB_PASSWORD=isi_password
DB_SCHEMA=warungku
DB_SSLMODE=require
```
Session pooler bisa dipakai dari jaringan IPv4. PHP memerlukan ekstensi `pdo_pgsql`.

## 3. Perbaiki pencarian menu
Di Postgres, `like` membedakan huruf besar dan kecil. Di `app/Http/Controllers/Api/MenuController.php` ganti:
```php
$query->where('nama_menu', 'like', $term);
```
menjadi:
```php
$query->whereLike('nama_menu', $term);
```

## 4. Migrasi
Coba dulu di project khusus uji coba.
```bash
cd backend
php artisan config:clear
php artisan migrate
```
Data contoh (**hanya untuk uji coba**, jangan di warung asli):
```bash
php artisan db:seed --class=DemoWarungSeeder
```
Jangan jalankan `migrate:fresh` di database warung asli karena semua data terhapus.

## 5. Data lama di MySQL
Kalau sudah ada data asli, pindahkan terpisah setelah migrasi. Urutkan sesuai relasi tabel, lalu samakan ulang sequence ID.
`APP_KEY` **harus sama** dengan yang lama, karena nomor telepon dan alamat disimpan terenkripsi. Simpan cadangan `APP_KEY`.

## 6. Daftar cek sebelum dipakai
- [ ] Pesan dari QR meja sampai muncul di aplikasi penjual
- [ ] Nomor order berurutan saat dua pesanan masuk bersamaan
- [ ] Verifikasi pembayaran dan unduh nota PDF
- [ ] Laporan harian cocok dengan pesanan
- [ ] Pencarian menu dengan huruf besar/kecil
- [ ] Backup terjadwal, dan pemulihannya sudah pernah dicoba (cek fasilitas backup di paket Anda)
- [ ] `APP_DEBUG=false` dan HTTPS aktif

## Catatan
- Gambar QRIS dan menu masih disimpan di server Laravel. Kalau server tidak punya disk permanen, pindahkan ke Supabase Storage.
- Tes otomatis (`phpunit.xml`) masih memakai MySQL. Lulus di MySQL belum menjamin lulus di Postgres.

## Referensi
- https://supabase.com/docs/guides/getting-started/quickstarts/laravel
- https://supabase.com/docs/guides/database/connecting-to-postgres
