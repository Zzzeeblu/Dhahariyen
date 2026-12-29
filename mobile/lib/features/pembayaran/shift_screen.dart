import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class ShiftScreen extends ConsumerStatefulWidget {
  const ShiftScreen({super.key});

  @override
  ConsumerState<ShiftScreen> createState() => _ShiftScreenState();
}

class _ShiftScreenState extends ConsumerState<ShiftScreen> {
  KasirShiftModel? _current;
  bool _loading = true;
  bool _submitting = false;
  final _kasAwalCtrl = TextEditingController(text: '200000');
  final _kasAktualCtrl = TextEditingController();
  final _catatanCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _kasAwalCtrl.dispose();
    _kasAktualCtrl.dispose();
    _catatanCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final s = await ref.read(apiClientProvider).getCurrentShift();
      if (!mounted) return;
      ref.read(authProvider.notifier).setShift(s);
      setState(() {
        _current = s;
        if (s != null) {
          _kasAktualCtrl.text = (s.kasAkhirSistemSementara ?? s.kasAwal).round().toString();
        }
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _openShift() async {
    final kasAwal = double.tryParse(_kasAwalCtrl.text) ?? -1;
    if (kasAwal < 0) return;
    setState(() => _submitting = true);
    try {
      final opened = await ref.read(apiClientProvider).openShift(kasAwal, catatan: _catatanCtrl.text.trim());
      ref.read(authProvider.notifier).setShift(opened);
      _catatanCtrl.clear();
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Shift berhasil dibuka.')));
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _closeShift() async {
    final shift = _current;
    if (shift == null) return;
    final aktual = double.tryParse(_kasAktualCtrl.text) ?? -1;
    if (aktual < 0) return;

    setState(() => _submitting = true);
    try {
      final closed = await ref.read(apiClientProvider).closeShift(
            shift.shiftId,
            aktual,
            catatan: _catatanCtrl.text.trim(),
          );
      ref.read(authProvider.notifier).setShift(null);
      _catatanCtrl.clear();
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Rekap Tutup Shift'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Kas Awal: ${formatRupiah(closed.kasAwal)}'),
              Text('Kas Sistem: ${formatRupiah(closed.kasAkhirSistem)}'),
              Text('Kas Aktual: ${formatRupiah(closed.kasAkhirAktual)}'),
              const Divider(),
              Text(
                'Selisih Kas: ${formatRupiah(closed.selisihKas)}',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ],
          ),
          actions: [
            FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('Selesai')),
          ],
        ),
      );
      await _load();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).user;
    final shift = _current;
    final sistemEst = shift?.kasAkhirSistemSementara ?? shift?.kasAwal ?? 0;
    final aktualInput = double.tryParse(_kasAktualCtrl.text) ?? 0;
    final selisihLive = aktualInput - sistemEst;

    return Scaffold(
      appBar: AppBar(title: const Text('Shift Kasir')),
      body: _loading
          ? const SkeletonList(itemCount: 2)
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (shift == null) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text('Buka Shift Baru', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
                          const SizedBox(height: 6),
                          Text('Akun aktif: ${user?.nama ?? '-'} (${user?.role ?? '-'}). Buka shift sebelum menerima pembayaran tunai di kasir.'),
                          const SizedBox(height: 14),
                          TextField(
                            controller: _kasAwalCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Modal Kas Awal (Rp)', prefixText: 'Rp '),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _catatanCtrl,
                            decoration: const InputDecoration(labelText: 'Catatan (Opsional)'),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: _submitting ? null : _openShift,
                            icon: const Icon(Icons.lock_open_outlined),
                            label: const Text('Buka Shift Sekarang'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Shift Sedang Aktif', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
                              const BadgePill(
                                label: 'OPEN',
                                backgroundColor: AppColors.statusReadyBg,
                                foregroundColor: AppColors.statusReadyText,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('Kasir: ${shift.user?.nama ?? user?.nama ?? '-'}'),
                          Text('Dibuka: ${formatWibDateTime(shift.waktuBuka)}'),
                          const Divider(height: 20),
                          _RowVal('Kas Awal', formatRupiah(shift.kasAwal)),
                          _RowVal('Penjualan Tunai (Paid)', formatRupiah(shift.totalTunaiPaid ?? 0)),
                          _RowVal('Kas Akhir Sistem', formatRupiah(sistemEst), bold: true),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text('Tutup Shift', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _kasAktualCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Uang Tunai Aktual di Laci (Rp)', prefixText: 'Rp '),
                            onChanged: (_) => setState(() {}),
                          ),
                          const SizedBox(height: 8),
                          _RowVal('Estimasi Selisih', formatRupiah(selisihLive), bold: true),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _catatanCtrl,
                            decoration: const InputDecoration(labelText: 'Catatan Tutup Shift (Opsional)'),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: _submitting ? null : _closeShift,
                            icon: const Icon(Icons.lock_outline),
                            label: const Text('Tutup Shift & Simpan Rekap'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _RowVal extends StatelessWidget {
  const _RowVal(this.k, this.v, {this.bold = false});
  final String k;
  final String v;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(k),
          Text(v, style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w600)),
        ],
      ),
    );
  }
}
