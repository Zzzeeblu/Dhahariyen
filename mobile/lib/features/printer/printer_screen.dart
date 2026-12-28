import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

import '../../core/providers.dart';
import '../../core/storage/secure_storage_service.dart';
import 'printer_service.dart';

class PrinterScreen extends ConsumerStatefulWidget {
  const PrinterScreen({super.key});

  @override
  ConsumerState<PrinterScreen> createState() => _PrinterScreenState();
}

class _PrinterScreenState extends ConsumerState<PrinterScreen> {
  PrinterConfig _config = const PrinterConfig();
  List<BluetoothInfo> _devices = [];
  bool _scanning = false;
  bool _connected = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final storage = ref.read(localStorageProvider);
    final cfg = await storage.getPrinterConfig();
    final connected = await ThermalPrinterService(storage).isConnected();
    if (mounted) {
      setState(() {
        _config = cfg;
        _connected = connected;
      });
    }
  }

  Future<void> _scan() async {
    setState(() => _scanning = true);
    final svc = ThermalPrinterService(ref.read(localStorageProvider));
    final list = await svc.scanPairedDevices();
    if (mounted) {
      setState(() {
        _devices = list;
        _scanning = false;
      });
    }
  }

  Future<void> _save(PrinterConfig next) async {
    await ref.read(localStorageProvider).savePrinterConfig(next);
    if (mounted) setState(() => _config = next);
  }

  Future<void> _connect(BluetoothInfo info) async {
    final storage = ref.read(localStorageProvider);
    final ok = await ThermalPrinterService(storage).connect(info.macAdress);
    await _save(_config.copyWith(macAddress: info.macAdress, deviceName: info.name));
    if (!mounted) return;
    setState(() => _connected = ok);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Terhubung ke ${info.name}' : 'Gagal menghubungkan ke ${info.name}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final warungName = ref.watch(authProvider).warung?.namaWarung ?? 'Dhahariyen';

    return Scaffold(
      appBar: AppBar(title: const Text('Printer Struk')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: Icon(
                Icons.print_outlined,
                color: _connected ? Theme.of(context).colorScheme.primary : null,
              ),
              title: Text(_config.deviceName ?? 'Belum ada printer dipilih'),
              subtitle: Text(
                _config.macAddress != null
                    ? '${_config.macAddress} • ${_connected ? 'Terhubung' : 'Tidak terhubung'}'
                    : 'Tekan Cari Printer Bluetooth di bawah',
              ),
              trailing: FilledButton.tonal(
                onPressed: () async {
                  final ok = await ThermalPrinterService(ref.read(localStorageProvider))
                      .printTestPage(namaWarung: warungName);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(ok ? 'Tes cetak terkirim.' : 'Printer belum terhubung.')),
                    );
                  }
                },
                child: const Text('Tes Cetak'),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Ukuran Kertas', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 58, label: Text('58 mm')),
                      ButtonSegment(value: 80, label: Text('80 mm')),
                    ],
                    selected: {_config.paperWidthMm},
                    onSelectionChanged: (s) => _save(_config.copyWith(paperWidthMm: s.first)),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Cetak otomatis saat pesanan diterima'),
                    subtitle: const Text('Struk langsung tercetak ketika kasir menekan Terima Pesanan'),
                    value: _config.autoPrintOnAccept,
                    onChanged: (v) => _save(_config.copyWith(autoPrintOnAccept: v)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _scanning ? null : _scan,
            icon: const Icon(Icons.bluetooth_searching),
            label: Text(_scanning ? 'Mencari Printer...' : 'Cari Printer Bluetooth Terpasang'),
          ),
          const SizedBox(height: 12),
          ..._devices.map((d) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: const Icon(Icons.bluetooth),
                    title: Text(d.name),
                    subtitle: Text(d.macAdress),
                    trailing: OutlinedButton(
                      onPressed: () => _connect(d),
                      child: const Text('Hubungkan'),
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
