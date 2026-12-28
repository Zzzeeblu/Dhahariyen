import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class LainnyaScreen extends ConsumerWidget {
  const LainnyaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final isOwner = auth.user?.role == 'owner';
    final warung = auth.warung;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Lainnya')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (isOwner && warung != null) ...[
            Card(
              child: SwitchListTile(
                title: const Text('Status Warung', style: TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(
                  warung.isOpen ? 'Sedang Buka • Menerima pesanan' : 'Sedang Tutup • Tidak terima pesanan',
                  style: TextStyle(color: warung.isOpen ? cs.primary : AppColors.statusCancelledText),
                ),
                value: warung.isOpen,
                onChanged: (next) async {
                  try {
                    final updated = await ref.read(apiClientProvider).updateWarungStatus(next);
                    ref.read(authProvider.notifier).setWarung(updated);
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  }
                },
              ),
            ),
            const SizedBox(height: 14),
          ],
          const Text('Operasional', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          _MenuTile(
            icon: Icons.point_of_sale_outlined,
            title: 'Shift Kasir',
            subtitle: auth.activeShift != null ? 'Shift sedang terbuka' : 'Buka atau tutup shift kasir',
            onTap: () => context.push('/shift'),
          ),
          _MenuTile(
            icon: Icons.delivery_dining_outlined,
            title: 'Pengantaran',
            subtitle: 'Tugaskan kurir dan pantau status kirim',
            onTap: () => context.push('/pengantaran'),
          ),
          _MenuTile(
            icon: Icons.soup_kitchen_outlined,
            title: 'Antrean Dapur',
            subtitle: 'Lihat tampilan antrean dapur',
            onTap: () => context.push('/dapur'),
          ),
          _MenuTile(
            icon: Icons.print_outlined,
            title: 'Printer Struk',
            subtitle: 'Bluetooth thermal 58mm / 80mm',
            onTap: () => context.push('/printer'),
          ),
          if (isOwner) ...[
            const SizedBox(height: 14),
            const Text('Kelola Warung (Pemilik)', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            _MenuTile(
              icon: Icons.qr_code_2,
              title: 'Kelola Meja QR',
              subtitle: 'Daftar meja dan cetak QR PDF',
              onTap: () => context.push('/meja'),
            ),
            _MenuTile(
              icon: Icons.group_outlined,
              title: 'Kasir & Staf',
              subtitle: 'Owner, Kasir, Dapur, Kurir & reset PIN',
              onTap: () => context.push('/staf'),
            ),
            _MenuTile(
              icon: Icons.schedule_outlined,
              title: 'Jam Buka Warung',
              subtitle: 'Jadwal operasional 7 hari',
              onTap: () => context.push('/warung/jam-buka'),
            ),
            _MenuTile(
              icon: Icons.qr_code_scanner_outlined,
              title: 'QRIS & Pengaturan Antar',
              subtitle: 'Unggah QRIS warung, ongkir & QR pengantaran',
              onTap: () => context.push('/warung/qris'),
            ),
            _MenuTile(
              icon: Icons.warning_amber_outlined,
              title: 'Peringatan Margin',
              subtitle: 'Pantau dampak kenaikan harga bahan',
              onTap: () => context.push('/analitik/peringatan-margin'),
            ),
          ],
          const SizedBox(height: 20),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: cs.error,
              side: BorderSide(color: cs.error),
            ),
            onPressed: () => ref.read(authProvider.notifier).logout(),
            icon: const Icon(Icons.logout),
            label: Text('Keluar (${auth.user?.nama ?? ''})'),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: ListTile(
          leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
      ),
    );
  }
}

class JamBukaScreen extends ConsumerStatefulWidget {
  const JamBukaScreen({super.key});

  @override
  ConsumerState<JamBukaScreen> createState() => _JamBukaScreenState();
}

class _JamBukaScreenState extends ConsumerState<JamBukaScreen> {
  List<JamOperasionalModel> _jadwal = [];
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final list = await ref.read(apiClientProvider).getJamOperasional();
      if (mounted) setState(() { _jadwal = list; _loading = false; });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _pickTime(int idx, bool isBuka) async {
    final item = _jadwal[idx];
    final str = isBuka ? item.jamBuka : item.jamTutup;
    final parts = str.split(':');
    final initial = TimeOfDay(hour: int.tryParse(parts[0]) ?? 8, minute: int.tryParse(parts[1]) ?? 0);
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null) return;
    final formatted = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00';
    setState(() {
      _jadwal[idx] = isBuka ? item.copyWith(jamBuka: formatted) : item.copyWith(jamTutup: formatted);
    });
  }

  void _samakanSemua() {
    if (_jadwal.isEmpty) return;
    final first = _jadwal.first;
    setState(() {
      _jadwal = _jadwal
          .map((j) => j.copyWith(jamBuka: first.jamBuka, jamTutup: first.jamTutup, isLibur: first.isLibur))
          .toList();
    });
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(apiClientProvider).updateJamOperasional(
            _jadwal
                .map((j) => {
                      'hari': j.hari,
                      'jam_buka': j.jamBuka.substring(0, 5),
                      'jam_tutup': j.jamTutup.substring(0, 5),
                      'is_libur': j.isLibur,
                    })
                .toList(),
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Jam buka berhasil disimpan.')));
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jam Buka Warung'),
        actions: [
          TextButton(onPressed: _samakanSemua, child: const Text('Samakan Semua')),
        ],
      ),
      body: _loading
          ? const SkeletonList()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ..._jadwal.asMap().entries.map((entry) {
                  final i = entry.key;
                  final j = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(labelHari(j.hari), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                                Row(
                                  children: [
                                    const Text('Libur'),
                                    Switch(
                                      value: j.isLibur,
                                      onChanged: (v) => setState(() => _jadwal[i] = j.copyWith(isLibur: v)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            if (!j.isLibur)
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () => _pickTime(i, true),
                                      child: Text('Buka: ${j.jamBuka.substring(0, 5)} WIB'),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () => _pickTime(i, false),
                                      child: Text('Tutup: ${j.jamTutup.substring(0, 5)} WIB'),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 14),
                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: const Text('Simpan Jadwal'),
                ),
              ],
            ),
    );
  }
}

class PengaturanQrisPengantaranScreen extends ConsumerStatefulWidget {
  const PengaturanQrisPengantaranScreen({super.key});

  @override
  ConsumerState<PengaturanQrisPengantaranScreen> createState() => _PengaturanQrisPengantaranScreenState();
}

class _PengaturanQrisPengantaranScreenState extends ConsumerState<PengaturanQrisPengantaranScreen> {
  bool _menerimaAntar = true;
  final _biayaCtrl = TextEditingController(text: '5000');
  bool _saving = false;
  String? _deliveryQrUrl;

  @override
  void initState() {
    super.initState();
    final w = ref.read(authProvider).warung;
    if (w != null) {
      _menerimaAntar = w.menerimaAntar;
      _biayaCtrl.text = w.biayaAntarFlat.round().toString();
      _loadDeliveryQrUrl(w.id);
    }
  }

  Future<void> _loadDeliveryQrUrl(int warungId) async {
    final baseUrl = await ref.read(localStorageProvider).getBaseUrl();
    final origin = baseUrl.replaceFirst(RegExp(r'/api/v1/?$'), '').replaceAll(RegExp(r'/$'), '');
    if (mounted) {
      setState(() => _deliveryQrUrl = '$origin/m/ANTAR-$warungId');
    }
  }

  Future<void> _printDeliveryQrPdf(String warungName, String url) async {
    final doc = pw.Document();
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a6,
        build: (_) => pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(warungName, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 6),
              pw.Text('QR Pesan Antar', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 14),
              pw.BarcodeWidget(barcode: pw.Barcode.qrCode(), data: url, width: 160, height: 160),
              pw.SizedBox(height: 10),
              pw.Text('Scan QR untuk pesan antar ke rumah', style: const pw.TextStyle(fontSize: 12)),
              pw.Text(url, style: const pw.TextStyle(fontSize: 8)),
            ],
          ),
        ),
      ),
    );
    await Printing.layoutPdf(onLayout: (_) async => doc.save());
  }

  @override
  void dispose() {
    _biayaCtrl.dispose();
    super.dispose();
  }

  Future<void> _uploadQris() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    setState(() => _saving = true);
    try {
      var uploadPath = picked.path;
      if (!kIsWeb) {
        final tmpDir = await getTemporaryDirectory();
        final targetPath = p.join(tmpDir.path, 'qris_${DateTime.now().millisecondsSinceEpoch}.jpg');
        final compressed = await FlutterImageCompress.compressAndGetFile(
          picked.path,
          targetPath,
          quality: 78,
          minWidth: 960,
          minHeight: 960,
        );
        if (compressed != null) uploadPath = compressed.path;
      }

      final updated = await ref.read(apiClientProvider).uploadQrisImage(uploadPath);
      ref.read(authProvider.notifier).setWarung(updated);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gambar QRIS warung berhasil diunggah.')),
        );
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _saveDeliverySettings() async {
    setState(() => _saving = true);
    try {
      final updated = await ref.read(apiClientProvider).updateWarung({
        'menerima_antar': _menerimaAntar,
        'biaya_antar_flat': double.tryParse(_biayaCtrl.text) ?? 0,
      });
      ref.read(authProvider.notifier).setWarung(updated);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pengaturan pengantaran disimpan.')));
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final warung = ref.watch(authProvider).warung;

    return Scaffold(
      appBar: AppBar(title: const Text('QRIS & Pengantaran')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Gambar QRIS Warung', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 8),
                  if (warung?.qrisImageUrl != null && warung!.qrisImageUrl!.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: WarungImage(
                        source: warung.qrisImageUrl!,
                        height: 220,
                        fit: BoxFit.contain,
                        fallbackIcon: Icons.qr_code_2,
                      ),
                    )
                  else
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text('Belum ada gambar QRIS diunggah.', textAlign: TextAlign.center),
                    ),
                  const SizedBox(height: 12),
                  FilledButton.tonalIcon(
                    onPressed: _saving ? null : _uploadQris,
                    icon: const Icon(Icons.upload_file_outlined),
                    label: const Text('Unggah Gambar QRIS'),
                  ),
                ],
              ),
            ),
          ),
          if (warung != null && _deliveryQrUrl != null) ...[
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('QR Pengantaran (Khusus Pesan Antar)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(
                      'QR terpisah dari QR meja. Bagikan ke WhatsApp/banner agar pembeli langsung masuk mode pesan antar.',
                      style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: SizedBox(
                        width: 190,
                        height: 190,
                        child: QrImageView(data: _deliveryQrUrl!, size: 190),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(_deliveryQrUrl!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              await Clipboard.setData(ClipboardData(text: _deliveryQrUrl!));
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Link QR Pengantaran disalin.')),
                                );
                              }
                            },
                            icon: const Icon(Icons.copy_outlined, size: 18),
                            label: const Text('Salin Link'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton.tonalIcon(
                            onPressed: () => _printDeliveryQrPdf(warung.namaWarung, _deliveryQrUrl!),
                            icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                            label: const Text('Cetak PDF'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Terima Pesanan Antar'),
                    subtitle: const Text('Aktifkan opsi pesan antar di web pelanggan QR'),
                    value: _menerimaAntar,
                    onChanged: (v) => setState(() => _menerimaAntar = v),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _biayaCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Biaya Antar Flat (Rp)', prefixText: 'Rp '),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: _saving ? null : _saveDeliverySettings,
                    child: const Text('Simpan Pengaturan Antar'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
