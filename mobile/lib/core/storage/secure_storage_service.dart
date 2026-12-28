import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrinterConfig {
  const PrinterConfig({
    this.macAddress,
    this.deviceName,
    this.paperWidthMm = 58,
    this.autoPrintOnAccept = false,
  });

  final String? macAddress;
  final String? deviceName;
  final int paperWidthMm; // 58 atau 80
  final bool autoPrintOnAccept;

  PrinterConfig copyWith({
    String? macAddress,
    String? deviceName,
    int? paperWidthMm,
    bool? autoPrintOnAccept,
  }) {
    return PrinterConfig(
      macAddress: macAddress ?? this.macAddress,
      deviceName: deviceName ?? this.deviceName,
      paperWidthMm: paperWidthMm ?? this.paperWidthMm,
      autoPrintOnAccept: autoPrintOnAccept ?? this.autoPrintOnAccept,
    );
  }
}

class LocalStorageService {
  LocalStorageService({FlutterSecureStorage? secure})
      : _secure = secure ?? const FlutterSecureStorage();

  final FlutterSecureStorage _secure;

  static const _keyToken = 'dhahariyen_auth_token';
  static const _keyBaseUrl = 'dhahariyen_base_url';
  static const _keyPrinterMac = 'dhahariyen_printer_mac';
  static const _keyPrinterName = 'dhahariyen_printer_name';
  static const _keyPaperWidth = 'dhahariyen_paper_width';
  static const _keyAutoPrint = 'dhahariyen_auto_print';

  static String get defaultBaseUrl {
    const envUrl = String.fromEnvironment('API_BASE_URL');
    if (envUrl.isNotEmpty) return envUrl;
    return kIsWeb ? 'http://localhost:8000/api/v1' : 'http://10.0.2.2:8000/api/v1';
  }

  Future<String?> readToken() async {
    try {
      return await _secure.read(key: _keyToken);
    } catch (_) {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_keyToken);
    }
  }

  Future<void> writeToken(String token) async {
    try {
      await _secure.write(key: _keyToken, value: token);
    } catch (_) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyToken, token);
    }
  }

  Future<void> deleteToken() async {
    try {
      await _secure.delete(key: _keyToken);
    } catch (_) {}
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyToken);
  }

  Future<String> getBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyBaseUrl) ?? defaultBaseUrl;
  }

  Future<void> setBaseUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyBaseUrl, url.trim().replaceAll(RegExp(r'/$'), ''));
  }

  Future<PrinterConfig> getPrinterConfig() async {
    final prefs = await SharedPreferences.getInstance();
    return PrinterConfig(
      macAddress: prefs.getString(_keyPrinterMac),
      deviceName: prefs.getString(_keyPrinterName),
      paperWidthMm: prefs.getInt(_keyPaperWidth) ?? 58,
      autoPrintOnAccept: prefs.getBool(_keyAutoPrint) ?? false,
    );
  }

  Future<void> savePrinterConfig(PrinterConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    if (config.macAddress != null) {
      await prefs.setString(_keyPrinterMac, config.macAddress!);
    }
    if (config.deviceName != null) {
      await prefs.setString(_keyPrinterName, config.deviceName!);
    }
    await prefs.setInt(_keyPaperWidth, config.paperWidthMm);
    await prefs.setBool(_keyAutoPrint, config.autoPrintOnAccept);
  }
}
