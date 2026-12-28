# Dhahariyen — Aplikasi Flutter Penjual

Aplikasi Android/mobile **Dhahariyen** untuk penjual UMKM dengan 4 peran (`owner`, `kasir`, `dapur`, `kurir`), terhubung ke backend Laravel (`/api/v1`) sesuai kontrak `docs/openapi.yaml`.

## Prasyarat
- Flutter stable (teruji di Flutter 3.47.6 / Dart 3.13.5)
- Backend Dhahariyen aktif (server produksi Vercel atau lokal `php artisan serve --host=0.0.0.0 --port=8000`)
- Android SDK (untuk build APK Android)

## Cara Menjalankan

1. **Instal dependensi**
   ```powershell
   cd mobile
   flutter pub get
   ```

2. **Menjalankan di perangkat / emulator**
   - **Android Emulator (backend lokal)**: default mengarah ke `http://10.0.2.2:8000/api/v1`.
   - **Server produksi / IP lokal**: kirim `--dart-define=API_BASE_URL=...`:
     ```powershell
     flutter run --dart-define=API_BASE_URL=https://dhahariyen.vercel.app/api/v1
     ```

3. **Build APK Rilis (Android arm64)**
   ```powershell
   flutter build apk --release --split-per-abi --target-platform android-arm64 --obfuscate --split-debug-info=build/debug-info --dart-define=API_BASE_URL=https://dhahariyen.vercel.app/api/v1
   ```

4. **Analisis & Pengujian**
   ```powershell
   flutter analyze
   flutter test
   ```

## Akun Demo (PIN `123456`)
Atau buat akun warung terpisah langsung melalui tombol **Daftar Warung Baru** di halaman login.
- Pemilik (`owner`): `081234567890`
- Kasir (`kasir`): `085790123344`
- Dapur (`dapur`): `081377889900`
- Kurir (`kurir`): `081911223344`
