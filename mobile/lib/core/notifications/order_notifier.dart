import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Abstraksi notifikasi pesanan baru agar mudah ditambah FCM di masa depan.
abstract class OrderNotifier {
  Future<void> initialize();
  Future<void> notifyNewOrder({
    required String nomorOrder,
    required String summary,
  });
}

class LocalOrderNotifier implements OrderNotifier {
  LocalOrderNotifier();

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    try {
      const android = AndroidInitializationSettings('@mipmap/ic_launcher');
      const settings = InitializationSettings(android: android);
      await _plugin.initialize(settings);
      _initialized = true;
    } catch (_) {
      // Abaikan bila dijalankan di lingkungan tes tanpa plugin platform
    }
  }

  @override
  Future<void> notifyNewOrder({
    required String nomorOrder,
    required String summary,
  }) async {
    if (kIsWeb) return;
    await initialize();
    if (!_initialized) return;

    try {
      const androidDetails = AndroidNotificationDetails(
        'dhahariyen_orders',
        'Pesanan Baru',
        channelDescription: 'Notifikasi suara saat pesanan baru masuk di Dhahariyen',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
      );
      await _plugin.show(
        nomorOrder.hashCode,
        'Pesanan Baru $nomorOrder',
        summary,
        const NotificationDetails(android: androidDetails),
      );
    } catch (_) {}
  }
}
