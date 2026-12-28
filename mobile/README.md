# WarungKu POS — Aplikasi Flutter Penjual

Aplikasi Android/mobile WarungKu untuk penjual dengan 4 peran (`owner`, `kasir`, `dapur`, `kurir`), terhubung ke backend Laravel (`/api/v1`) berdasarkan kontrak `docs/openapi.yaml`.

## Prasyarat
- Flutter stable (teruji di Flutter 3.47.6 / Dart 3.13.5)
- Backend WarungKu berjalan (`php artisan serve --host=0.0.0.0 --port=8000`)
- Untuk build APK Android: Android SDK (Android Studio / Command-line Tools)

## Cara Menjalankan

1. **Instal dependensi & generate kode (Freezed / Drift)**
   ```powershell
   cd mobile
   flutter pub get
   dart run build_runner build
   ```

2. **Arahkan ke URL Backend**
   - **Android Emulator**: default sudah mengarah ke `http://10.0.2.2:8000/api/v1`.
   - **Perangkat fisik Android (Wi-Fi lokal)**: kirim `--dart-define`:
     ```powershell
     flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8000/api/v1
     ```
   - **Ubah langsung di aplikasi**: ketuk ikon server (kanan atas) pada halaman Login untuk mengatur Base URL tanpa build ulang.

3. **Build APK Debug (memerlukan Android SDK)**
   ```powershell
   flutter build apk --debug --dart-define=API_BASE_URL=http://192.168.1.10:8000/api/v1
   ```

4. **Analisis & Pengujian**
   ```powershell
   flutter analyze
   flutter test
   flutter test integration_test/app_flow_test.dart
   ```

## Akun Demo (PIN `123456`)
- Pemilik (`owner`): `081234567890`
- Kasir (`kasir`): `085790123344`
- Dapur (`dapur`): `081377889900`
- Kurir (`kurir`): `081911223344`
