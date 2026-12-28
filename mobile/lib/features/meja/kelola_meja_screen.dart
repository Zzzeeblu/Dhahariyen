import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

class KelolaMejaScreen extends ConsumerStatefulWidget {
  const KelolaMejaScreen({super.key});

  @override
  ConsumerState<KelolaMejaScreen> createState() => _KelolaMejaScreenState();
}

class _KelolaMejaScreenState extends ConsumerState<KelolaMejaScreen> {
  List<MejaModel> _mejas = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final list = await ref.read(apiClientProvider).getMeja();
      if (mounted) setState(() { _mejas = list; _loading = false; });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _addMeja() async {
    final nomorCtrl = TextEditingController();
    final kapCtrl = TextEditingController(text: '4');
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Meja Baru'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nomorCtrl, decoration: const InputDecoration(labelText: 'Nomor Meja', hintText: 'Meja 13')),
            const SizedBox(height: 10),
            TextField(
              controller: kapCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Kapasitas Kursi'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              if (nomorCtrl.text.trim().isEmpty) return;
              try {
                await ref.read(apiClientProvider).createMeja({
                  'nomor_meja': nomorCtrl.text.trim(),
                  'kapasitas': int.tryParse(kapCtrl.text) ?? 4,
                });
                if (ctx.mounted) Navigator.pop(ctx);
                _load();
              } catch (e) {
                if (ctx.mounted) {
                  ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(e.toString())));
                }
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    nomorCtrl.dispose();
    kapCtrl.dispose();
  }

  Future<String> _resolveOrigin() async {
    final baseUrl = await ref.read(localStorageProvider).getBaseUrl();
    return baseUrl.replaceFirst(RegExp(r'/api/v1/?$'), '').replaceAll(RegExp(r'/$'), '');
  }

  Future<String> _resolveQrUrl(MejaModel meja) async {
    final origin = await _resolveOrigin();
    final fallback = '$origin/m/${meja.kodeQr}';
    try {
      final qrData = await ref.read(apiClientProvider).getMejaQr(meja.mejaId);
      final serverUrl = qrData['url']?.toString() ?? '';
      if (serverUrl.isNotEmpty && !serverUrl.contains('localhost') && !serverUrl.contains('127.0.0.1')) {
        return serverUrl;
      }
    } catch (_) {}
    return fallback;
  }

  Future<void> _printQrPdfFor({
    required String title,
    required String subtitle,
    required String url,
  }) async {
    final warungName = ref.read(authProvider).warung?.namaWarung ?? 'Dhahariyen';

    final doc = pw.Document();
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a6,
        build: (ctx) => pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(warungName, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 6),
              pw.Text(title, style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 14),
              pw.BarcodeWidget(
                barcode: pw.Barcode.qrCode(),
                data: url,
                width: 160,
                height: 160,
              ),
              pw.SizedBox(height: 10),
              pw.Text(subtitle, style: const pw.TextStyle(fontSize: 12)),
              pw.Text(url, style: const pw.TextStyle(fontSize: 8)),
            ],
          ),
        ),
      ),
    );
    await Printing.layoutPdf(onLayout: (_) async => doc.save());
  }

  Future<void> _showQrDialog({
    required String title,
    required String kodeQr,
    required String url,
    required String pdfSubtitle,
  }) async {
    if (!mounted) return;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('QR $title'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // SizedBox mencegah LayoutBuilder di QrImageView gagal hitung intrinsic dimensions pada AlertDialog
            SizedBox(
              width: 200,
              height: 200,
              child: QrImageView(data: url, size: 200),
            ),
            const SizedBox(height: 8),
            Text('/m/$kodeQr', style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(url, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              await Clipboard.setData(ClipboardData(text: url));
              if (ctx.mounted) Navigator.pop(ctx);
              messenger.showSnackBar(const SnackBar(content: Text('Link QR disalin.')));
            },
            child: const Text('Salin Link'),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.pop(ctx);
              _printQrPdfFor(title: title, subtitle: pdfSubtitle, url: url);
            },
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: const Text('Cetak PDF'),
          ),
        ],
      ),
    );
  }

  Future<void> _previewQr(MejaModel meja) async {
    final url = await _resolveQrUrl(meja);
    await _showQrDialog(
      title: meja.nomorMeja,
      kodeQr: meja.kodeQr,
      url: url,
      pdfSubtitle: 'Scan QR untuk pesan mandiri',
    );
  }

  Future<void> _previewDeliveryQr(WarungModel warung) async {
    final origin = await _resolveOrigin();
    final kode = 'ANTAR-${warung.id}';
    await _showQrDialog(
      title: 'Pesan Antar',
      kodeQr: kode,
      url: '$origin/m/$kode',
      pdfSubtitle: 'Scan QR untuk pesan antar ke rumah',
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final isOwner = auth.user?.role == 'owner';
    final warung = auth.warung;
    final hasDeliveryCard = warung != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Kelola Meja & QR')),
      floatingActionButton: isOwner
          ? FloatingActionButton.extended(
              onPressed: _addMeja,
              icon: const Icon(Icons.add),
              label: const Text('Tambah Meja'),
            )
          : null,
      body: _loading
          ? const SkeletonList()
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                    itemCount: _mejas.length + (hasDeliveryCard ? 1 : 0),
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      if (hasDeliveryCard && i == 0) {
                        return Card(
                          color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.45),
                          child: ListTile(
                            leading: Icon(Icons.delivery_dining_outlined, color: Theme.of(context).colorScheme.primary),
                            title: const Text('QR Pengantaran (Khusus Antar)', style: TextStyle(fontWeight: FontWeight.w700)),
                            subtitle: Text('Kode: ANTAR-${warung.id} • Terpisah dari QR meja'),
                            trailing: FilledButton.tonalIcon(
                              key: const Key('btn_qr_pengantaran'),
                              onPressed: () => _previewDeliveryQr(warung),
                              icon: const Icon(Icons.qr_code_2),
                              label: const Text('Cetak QR'),
                            ),
                          ),
                        );
                      }
                      final m = _mejas[hasDeliveryCard ? i - 1 : i];
                      final (bg, fg) = switch (m.statusMeja) {
                        'tersedia' => (AppColors.statusReadyBg, AppColors.statusReadyText),
                        'terisi' => (AppColors.statusPreparingBg, AppColors.statusPreparingText),
                        _ => (AppColors.statusCancelledBg, AppColors.statusCancelledText),
                      };
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(m.nomorMeja, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                                      Text('Kode: ${m.kodeQr} • Kapasitas ${m.kapasitas} orang',
                                          style: const TextStyle(fontSize: 13)),
                                    ],
                                  ),
                                  BadgePill(label: m.statusMeja.toUpperCase(), backgroundColor: bg, foregroundColor: fg),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      initialValue: m.statusMeja,
                                      decoration: const InputDecoration(labelText: 'Status Meja', isDense: true),
                                      items: const [
                                        DropdownMenuItem(value: 'tersedia', child: Text('Tersedia')),
                                        DropdownMenuItem(value: 'terisi', child: Text('Terisi')),
                                        DropdownMenuItem(value: 'nonaktif', child: Text('Nonaktif')),
                                      ],
                                      onChanged: (v) async {
                                        if (v == null) return;
                                        await ref.read(apiClientProvider).updateMeja(m.mejaId, {'status_meja': v});
                                        _load();
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  FilledButton.tonalIcon(
                                    onPressed: () => _previewQr(m),
                                    icon: const Icon(Icons.qr_code_2),
                                    label: const Text('Cetak QR'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
