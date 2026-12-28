import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class LaporanScreen extends ConsumerStatefulWidget {
  const LaporanScreen({super.key});

  @override
  ConsumerState<LaporanScreen> createState() => _LaporanScreenState();
}

class _LaporanScreenState extends ConsumerState<LaporanScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  String _periode = 'hari';
  Map<String, dynamic>? _ringkasan;
  Map<String, dynamic>? _danaBersih;
  Map<String, dynamic>? _menuTerlaris;
  List<KasirShiftModel> _shifts = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _load();
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final api = ref.read(apiClientProvider);
      final res = await Future.wait([
        api.getLaporanRingkasan(_periode),
        api.getLaporanDanaBersih(_periode),
        api.getLaporanMenuTerlaris(_periode),
        api.getLaporanShift(),
      ]);
      if (!mounted) return;
      setState(() {
        _ringkasan = res[0] as Map<String, dynamic>;
        _danaBersih = res[1] as Map<String, dynamic>;
        _menuTerlaris = res[2] as Map<String, dynamic>;
        _shifts = res[3] as List<KasirShiftModel>;
        _loading = false;
      });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan & Dana Bersih'),
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(text: 'Penjualan & Dana Bersih'),
            Tab(text: 'Rekap Shift'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Perkiraan Mingguan',
            onPressed: () => context.push('/analitik/perkiraan'),
            icon: const Icon(Icons.insights_outlined),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          // Tab 1: Penjualan & Dana Bersih
          RefreshIndicator(
            onRefresh: _load,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'hari', label: Text('Hari Ini')),
                    ButtonSegment(value: '7hari', label: Text('7 Hari')),
                    ButtonSegment(value: 'bulan', label: Text('Bulan')),
                  ],
                  selected: {_periode},
                  onSelectionChanged: (s) {
                    setState(() => _periode = s.first);
                    _load();
                  },
                ),
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  onPressed: () => context.push('/analitik/perkiraan'),
                  icon: const Icon(Icons.insights_outlined),
                  label: const Text('Buka Perkiraan Mingguan & Harga Bahan'),
                ),
                const SizedBox(height: 12),
                if (_loading)
                  const SizedBox(height: 300, child: SkeletonList(itemCount: 3))
                else if (_error != null)
                  ErrorStateView(message: _error!, onRetry: _load)
                else if (_ringkasan != null) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dana Bersih (Payout)', style: TextStyle(color: cs.onSurfaceVariant)),
                          const SizedBox(height: 4),
                          Text(
                            formatRupiah(_ringkasan!['total_dana_bersih'] as num?),
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: cs.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const Divider(height: 20),
                          _StatRow('Omzet Kotor (Gross)', formatRupiah(_ringkasan!['total_omzet'] as num?)),
                          _StatRow('Total Diskon', '-${formatRupiah(_ringkasan!['total_diskon'] as num?)}'),
                          _StatRow('Biaya Platform (Ojol)', '-${formatRupiah(_ringkasan!['total_platform_fee'] as num?)}'),
                          _StatRow('Total HPP Estimasi', formatRupiah(_ringkasan!['total_hpp'] as num?)),
                          _StatRow(
                            'Estimasi Laba Kotor',
                            formatRupiah(_ringkasan!['estimasi_laba_kotor'] as num?),
                            bold: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Rincian Per Kanal', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                          const SizedBox(height: 8),
                          ...((_danaBersih?['per_kanal'] as List?) ?? []).map((raw) {
                            final r = raw as Map<String, dynamic>;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(labelChannel(r['order_channel'].toString()),
                                          style: const TextStyle(fontWeight: FontWeight.w600)),
                                      Text(
                                        '${r['jumlah_pesanan']} pesanan • Fee ${formatRupiah(r['platform_fee'] as num?)}',
                                        style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                                      ),
                                    ],
                                  ),
                                  Text(formatRupiah(r['payout_amount'] as num?),
                                      style: const TextStyle(fontWeight: FontWeight.w700)),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Menu Terlaris', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                          const SizedBox(height: 8),
                          ...((_menuTerlaris?['items'] as List?) ?? []).map((raw) {
                            final r = raw as Map<String, dynamic>;
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              title: Text(r['nama_menu'].toString(), style: const TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text('Margin ${r['estimasi_margin_persen']}%'),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text('${r['total_qty']} porsi', style: const TextStyle(fontWeight: FontWeight.w700)),
                                  Text(formatRupiah(r['total_omzet'] as num?), style: const TextStyle(fontSize: 12)),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Tab 2: Rekap Shift
          RefreshIndicator(
            onRefresh: _load,
            child: _shifts.isEmpty
                ? const EmptyStateView(icon: Icons.point_of_sale_outlined, title: 'Belum ada riwayat shift')
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                    itemCount: _shifts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final s = _shifts[i];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(s.user?.nama ?? 'Kasir #${s.userId}',
                                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                                  BadgePill(label: s.statusShift.toUpperCase()),
                                ],
                              ),
                              Text('Buka: ${formatWibDateTime(s.waktuBuka)}', style: const TextStyle(fontSize: 12)),
                              if (s.waktuTutup != null)
                                Text('Tutup: ${formatWibDateTime(s.waktuTutup)}', style: const TextStyle(fontSize: 12)),
                              const Divider(height: 14),
                              _StatRow('Kas Awal', formatRupiah(s.kasAwal)),
                              _StatRow('Tunai Masuk', formatRupiah(s.totalTunaiPaid ?? 0)),
                              if (s.kasAkhirSistem != null) _StatRow('Kas Sistem', formatRupiah(s.kasAkhirSistem)),
                              if (s.kasAkhirAktual != null) _StatRow('Kas Aktual', formatRupiah(s.kasAkhirAktual)),
                              if (s.selisihKas != null) _StatRow('Selisih Kas', formatRupiah(s.selisihKas), bold: true),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow(this.label, this.val, {this.bold = false});
  final String label;
  final String val;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(val, style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w600)),
        ],
      ),
    );
  }
}
