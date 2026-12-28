import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

import '../../core/models/models.dart';
import '../../core/storage/secure_storage_service.dart';
import '../../core/utils/formatters.dart';

class ThermalPrinterService {
  ThermalPrinterService(this._storage);

  final LocalStorageService _storage;

  Future<bool> requestBluetoothPermissions() async {
    if (kIsWeb) return false;
    final statuses = await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
    ].request();
    return statuses.values.every((s) => s.isGranted || s.isLimited);
  }

  Future<List<BluetoothInfo>> scanPairedDevices() async {
    if (kIsWeb) return [];
    final granted = await requestBluetoothPermissions();
    if (!granted) return [];
    return PrintBluetoothThermal.pairedBluetooths;
  }

  Future<bool> connect(String macAddress) async {
    if (kIsWeb) return false;
    return PrintBluetoothThermal.connect(macPrinterAddress: macAddress);
  }

  Future<bool> isConnected() async {
    if (kIsWeb) return false;
    return PrintBluetoothThermal.connectionStatus;
  }

  /// Susun byte ESC/POS untuk struk pesanan (58mm atau 80mm).
  Future<List<int>> buildReceiptBytes({
    required OrderModel order,
    required String namaWarung,
    required String namaKasir,
    int paperWidthMm = 58,
  }) async {
    final profile = await CapabilityProfile.load();
    final paper = paperWidthMm >= 80 ? PaperSize.mm80 : PaperSize.mm58;
    final generator = Generator(paper, profile);
    final bytes = <int>[];

    bytes.addAll(generator.text(
      namaWarung,
      styles: const PosStyles(align: PosAlign.center, bold: true, height: PosTextSize.size2),
    ));
    bytes.addAll(generator.hr());
    bytes.addAll(generator.text('Order : ${order.nomorOrder}'));
    bytes.addAll(generator.text('Waktu : ${formatWibDateTime(order.waktuPesan)}'));
    bytes.addAll(generator.text('Kasir : $namaKasir'));
    bytes.addAll(generator.text('Kanal : ${labelChannel(order.orderChannel)} (${labelFulfillment(order.fulfillmentMethod)})'));
    if (order.meja != null) {
      bytes.addAll(generator.text('Meja  : ${order.meja!.nomorMeja}'));
    }
    bytes.addAll(generator.hr());

    for (final item in order.items) {
      final nama = item.menu?.namaMenu ?? 'Menu #${item.menuId}';
      final varian = item.varian != null ? ' (${item.varian!.namaVarian})' : '';
      bytes.addAll(generator.text('$nama$varian'));
      bytes.addAll(generator.row([
        PosColumn(text: '${item.qty} x ${formatRupiah(item.hargaSatuan)}', width: 7),
        PosColumn(
          text: formatRupiah(item.subtotal),
          width: 5,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]));
    }

    bytes.addAll(generator.hr());
    if (order.diskonAmount > 0) {
      bytes.addAll(generator.row([
        PosColumn(text: 'Diskon', width: 6),
        PosColumn(text: '-${formatRupiah(order.diskonAmount)}', width: 6, styles: const PosStyles(align: PosAlign.right)),
      ]));
    }
    if (order.delivery != null && order.delivery!.biayaAntar > 0) {
      bytes.addAll(generator.row([
        PosColumn(text: 'Biaya Antar', width: 6),
        PosColumn(text: formatRupiah(order.delivery!.biayaAntar), width: 6, styles: const PosStyles(align: PosAlign.right)),
      ]));
    }

    final totalBayar = (order.grossAmount - order.diskonAmount) + (order.delivery?.biayaAntar ?? 0);
    bytes.addAll(generator.row([
      PosColumn(text: 'TOTAL', width: 6, styles: const PosStyles(bold: true)),
      PosColumn(text: formatRupiah(totalBayar), width: 6, styles: const PosStyles(align: PosAlign.right, bold: true)),
    ]));

    final lastPay = order.payments.isNotEmpty ? order.payments.last : null;
    if (lastPay != null) {
      bytes.addAll(generator.text('Metode: ${lastPay.metodePembayaran.toUpperCase()} (${lastPay.statusPembayaran})'));
      if (lastPay.uangDiterima != null) {
        bytes.addAll(generator.text('Bayar : ${formatRupiah(lastPay.uangDiterima)}'));
      }
      if (lastPay.uangKembalian != null) {
        bytes.addAll(generator.text('Kembali: ${formatRupiah(lastPay.uangKembalian)}'));
      }
    }

    bytes.addAll(generator.hr());
    bytes.addAll(generator.text('Terima kasih!', styles: const PosStyles(align: PosAlign.center)));
    bytes.addAll(generator.feed(2));
    bytes.addAll(generator.cut());
    return bytes;
  }

  Future<bool> printOrderReceipt({
    required OrderModel order,
    required String namaWarung,
    required String namaKasir,
  }) async {
    if (kIsWeb) return false;
    final config = await _storage.getPrinterConfig();
    if (config.macAddress == null) return false;
    if (!await isConnected()) {
      final ok = await connect(config.macAddress!);
      if (!ok) return false;
    }
    final bytes = await buildReceiptBytes(
      order: order,
      namaWarung: namaWarung,
      namaKasir: namaKasir,
      paperWidthMm: config.paperWidthMm,
    );
    return PrintBluetoothThermal.writeBytes(bytes);
  }

  Future<bool> printTestPage({required String namaWarung}) async {
    if (kIsWeb) return false;
    final config = await _storage.getPrinterConfig();
    if (config.macAddress == null) return false;
    if (!await isConnected()) {
      final ok = await connect(config.macAddress!);
      if (!ok) return false;
    }
    final profile = await CapabilityProfile.load();
    final paper = config.paperWidthMm >= 80 ? PaperSize.mm80 : PaperSize.mm58;
    final generator = Generator(paper, profile);
    final bytes = <int>[
      ...generator.text(namaWarung, styles: const PosStyles(align: PosAlign.center, bold: true)),
      ...generator.text('TES CETAK PRINTER ${config.paperWidthMm}mm', styles: const PosStyles(align: PosAlign.center)),
      ...generator.text('Dhahariyen POS OK', styles: const PosStyles(align: PosAlign.center)),
      ...generator.feed(2),
      ...generator.cut(),
    ];
    return PrintBluetoothThermal.writeBytes(bytes);
  }
}
