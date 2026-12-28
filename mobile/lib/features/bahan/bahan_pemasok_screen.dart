import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class BahanPemasokScreen extends ConsumerStatefulWidget {
  const BahanPemasokScreen({super.key});

  @override
  ConsumerState<BahanPemasokScreen> createState() => _BahanPemasokScreenState();
}

class _BahanPemasokScreenState extends ConsumerState<BahanPemasokScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  List<BahanBakuModel> _bahans = [];
  List<PemasokModel> _pemasoks = [];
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
      final res = await Future.wait([api.getBahan(), api.getPemasok()]);
      if (!mounted) return;
      setState(() {
        _bahans = res[0] as List<BahanBakuModel>;
        _pemasoks = res[1] as List<PemasokModel>;
        _loading = false;
      });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _showAddBahan() async {
    final namaCtrl = TextEditingController();
    final hargaCtrl = TextEditingController();
    final ambangCtrl = TextEditingController(text: '10');
    var satuan = 'gram';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          title: const Text('Tambah Bahan Baku'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: namaCtrl, decoration: const InputDecoration(labelText: 'Nama Bahan')),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: satuan,
                  decoration: const InputDecoration(labelText: 'Satuan Dasar'),
                  items: const [
                    DropdownMenuItem(value: 'gram', child: Text('gram')),
                    DropdownMenuItem(value: 'ml', child: Text('ml')),
                    DropdownMenuItem(value: 'pcs', child: Text('pcs')),
                  ],
                  onChanged: (v) => setS(() => satuan = v ?? 'gram'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: hargaCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: 'Harga per $satuan (Rp)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: ambangCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Ambang Peringatan Kenaikan (%)'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
            FilledButton(
              onPressed: () async {
                if (namaCtrl.text.trim().isEmpty) return;
                await ref.read(apiClientProvider).createBahan({
                  'nama_bahan': namaCtrl.text.trim(),
                  'satuan_dasar': satuan,
                  'harga_per_satuan_dasar': double.tryParse(hargaCtrl.text) ?? 0,
                  'ambang_kenaikan_persen': int.tryParse(ambangCtrl.text) ?? 10,
                });
                if (ctx.mounted) Navigator.pop(ctx);
                _load();
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    namaCtrl.dispose();
    hargaCtrl.dispose();
    ambangCtrl.dispose();
  }

  Future<void> _showAddPemasok() async {
    final namaCtrl = TextEditingController();
    final telpCtrl = TextEditingController();
    final alamatCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Pemasok'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: namaCtrl, decoration: const InputDecoration(labelText: 'Nama Pemasok')),
              const SizedBox(height: 10),
              TextField(controller: telpCtrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'No Telepon')),
              const SizedBox(height: 10),
              TextField(controller: alamatCtrl, decoration: const InputDecoration(labelText: 'Alamat')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              if (namaCtrl.text.trim().isEmpty) return;
              await ref.read(apiClientProvider).createPemasok({
                'nama_pemasok': namaCtrl.text.trim(),
                'no_telepon': telpCtrl.text.trim(),
                'alamat': alamatCtrl.text.trim(),
              });
              if (ctx.mounted) Navigator.pop(ctx);
              _load();
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    namaCtrl.dispose();
    telpCtrl.dispose();
    alamatCtrl.dispose();
  }

  Future<void> _showHargaHistoryAndRecord(BahanBakuModel bahan) async {
    final logs = await ref.read(apiClientProvider).getRiwayatHargaBahan(bahan.bahanId);
    if (!mounted) return;
    final hargaCtrl = TextEditingController(text: bahan.hargaPerSatuanDasar.toString());
    final qtyCtrl = TextEditingController();
    var sumber = 'belanja_internal';
    int? pemasokId = _pemasoks.isNotEmpty ? _pemasoks.first.pemasokId : null;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) {
          final reversed = logs.reversed.toList();
          return Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('${bahan.namaBahan} (${bahan.satuanDasar})',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  if (reversed.length >= 2)
                    SizedBox(
                      height: 160,
                      child: LineChart(
                        LineChartData(
                          gridData: const FlGridData(show: true),
                          titlesData: const FlTitlesData(
                            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          ),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              isCurved: true,
                              color: Theme.of(ctx).colorScheme.primary,
                              barWidth: 3,
                              spots: reversed
                                  .asMap()
                                  .entries
                                  .map((e) => FlSpot(e.key.toDouble(), e.value.hargaPerSatuanDasar))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 14),
                  const Text('Catat Harga Belanja / Pasar Baru', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'belanja_internal', label: Text('Belanja Internal')),
                      ButtonSegment(value: 'referensi_pasar', label: Text('Referensi Pasar')),
                    ],
                    selected: {sumber},
                    onSelectionChanged: (s) => setS(() => sumber = s.first),
                  ),
                  const SizedBox(height: 10),
                  if (_pemasoks.isNotEmpty)
                    DropdownButtonFormField<int?>(
                      initialValue: pemasokId,
                      decoration: const InputDecoration(labelText: 'Pemasok'),
                      items: _pemasoks
                          .map((p) => DropdownMenuItem<int?>(value: p.pemasokId, child: Text(p.namaPemasok)))
                          .toList(),
                      onChanged: (v) => setS(() => pemasokId = v),
                    ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: hargaCtrl,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(labelText: 'Harga / ${bahan.satuanDasar}'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: qtyCtrl,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(labelText: 'Qty Beli (${bahan.satuanDasar})'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: () async {
                      final h = double.tryParse(hargaCtrl.text) ?? 0;
                      if (h <= 0) return;
                      final q = double.tryParse(qtyCtrl.text);
                      final res = await ref.read(apiClientProvider).recordHargaBahan(bahan.bahanId, {
                        'sumber_harga': sumber,
                        'pemasok_id': pemasokId,
                        'harga_per_satuan_dasar': h,
                        if (q != null && q > 0) 'qty_beli': q,
                        if (q != null && q > 0) 'total_belanja': h * q,
                      });
                      if (ctx.mounted) Navigator.pop(ctx);
                      _load();
                      if (mounted) {
                        final msg = res.alerts.isNotEmpty
                            ? 'Harga dicatat! ${res.alerts.length} peringatan margin baru dibuat.'
                            : 'Harga bahan berhasil diperbarui.';
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
                      }
                    },
                    child: const Text('Simpan Harga Baru'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    hargaCtrl.dispose();
    qtyCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bahan Baku & Pemasok'),
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(text: 'Bahan Baku'),
            Tab(text: 'Pemasok'),
          ],
        ),
      ),
      // AnimatedBuilder mendengar perpindahan tab/swipe agar label & aksi FAB selalu sinkron
      floatingActionButton: AnimatedBuilder(
        animation: _tabCtrl,
        builder: (context, _) {
          final isBahan = _tabCtrl.index == 0;
          return FloatingActionButton.extended(
            key: const Key('fab_bahan_pemasok'),
            onPressed: isBahan ? _showAddBahan : _showAddPemasok,
            icon: const Icon(Icons.add),
            label: Text(isBahan ? 'Tambah Bahan' : 'Tambah Pemasok'),
          );
        },
      ),
      body: _loading
          ? const SkeletonList()
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : TabBarView(
                  controller: _tabCtrl,
                  children: [
                    RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                        itemCount: _bahans.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, i) {
                          final b = _bahans[i];
                          return Card(
                            child: ListTile(
                              title: Text(b.namaBahan, style: const TextStyle(fontWeight: FontWeight.w700)),
                              subtitle: Text(
                                '${formatRupiah(b.hargaPerSatuanDasar)} / ${b.satuanDasar} • Ambang +${b.ambangKenaikanPersen}%',
                              ),
                              trailing: FilledButton.tonal(
                                onPressed: () => _showHargaHistoryAndRecord(b),
                                child: const Text('Harga & Grafik'),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                        itemCount: _pemasoks.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, i) {
                          final p = _pemasoks[i];
                          return Card(
                            child: ListTile(
                              leading: const Icon(Icons.local_shipping_outlined),
                              title: Text(p.namaPemasok, style: const TextStyle(fontWeight: FontWeight.w700)),
                              subtitle: Text('${p.noTelepon ?? '-'} • ${p.alamat ?? '-'}'),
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
