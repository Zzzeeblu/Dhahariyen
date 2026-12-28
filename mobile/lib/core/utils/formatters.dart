import 'package:intl/intl.dart';

final _rupiahFormatter = NumberFormat.decimalPattern('id_ID');

/// Format angka ke format mata uang Indonesia: "Rp 56.000"
String formatRupiah(num? value) {
  final n = (value ?? 0).round();
  final sign = n < 0 ? '-' : '';
  return '${sign}Rp ${_rupiahFormatter.format(n.abs())}';
}

/// Konversi DateTime ke WIB (UTC+7) secara deterministik
DateTime toWib(DateTime dt) {
  return dt.toUtc().add(const Duration(hours: 7));
}

String formatWibTime(DateTime? dt) {
  if (dt == null) return '-';
  final wib = toWib(dt);
  return '${DateFormat('HH:mm').format(wib)} WIB';
}

String formatWibDateTime(DateTime? dt) {
  if (dt == null) return '-';
  final wib = toWib(dt);
  return '${DateFormat('dd MMM yyyy, HH:mm').format(wib)} WIB';
}

String formatDateOnly(DateTime? dt) {
  if (dt == null) return '-';
  final wib = toWib(dt);
  return DateFormat('dd MMM yyyy').format(wib);
}

String labelOrderStatus(String status) {
  return switch (status) {
    'pending' => 'Baru',
    'accepted' => 'Diterima',
    'preparing' => 'Dimasak',
    'ready' => 'Siap',
    'completed' => 'Selesai',
    'cancelled' => 'Batal',
    _ => status,
  };
}

String labelChannel(String channel) {
  return switch (channel) {
    'qr_meja' => 'QR Meja',
    'kasir_pos' => 'Kasir',
    'whatsapp' => 'WhatsApp',
    'telepon' => 'Telepon',
    'gofood' => 'GoFood',
    'grabfood' => 'GrabFood',
    'shopeefood' => 'ShopeeFood',
    _ => channel,
  };
}

String labelFulfillment(String method) {
  return switch (method) {
    'dine_in' => 'Makan di tempat',
    'takeaway' => 'Bungkus',
    'self_delivery' => 'Antar sendiri',
    'platform_delivery' => 'Kurir platform',
    _ => method,
  };
}

String labelDeliveryStatus(String status) {
  return switch (status) {
    'waiting_courier' => 'Menunggu kurir',
    'assigned' => 'Kurir ditugaskan',
    'picked_up' => 'Diambil kurir',
    'on_the_way' => 'Dalam perjalanan',
    'delivered' => 'Sudah terkirim',
    'failed' => 'Gagal kirim',
    _ => status,
  };
}

String labelHari(int hari) {
  const days = {
    1: 'Senin',
    2: 'Selasa',
    3: 'Rabu',
    4: 'Kamis',
    5: 'Jumat',
    6: 'Sabtu',
    7: 'Minggu',
  };
  return days[hari] ?? 'Hari $hari';
}

String labelRole(String role) {
  return switch (role) {
    'owner' => 'Pemilik',
    'kasir' => 'Kasir',
    'dapur' => 'Dapur',
    'kurir' => 'Kurir',
    _ => role,
  };
}
