import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class PerkiraanMingguanScreen extends ConsumerStatefulWidget {
  const PerkiraanMingguanScreen({super.key});

  @override
  ConsumerState<PerkiraanMingguanScreen> createState() => _PerkiraanMingguanScreenState();
}

class _PerkiraanMingguanScreenState extends ConsumerState<PerkiraanMingguanScreen> {
  Map<String, dynamic>? _forecast;
  List<Map<String, dynamic>> _hargaBahan = [];
  int _unreadAlerts = 0;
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
      final api = ref.read(apiClientProvider);
      final res = await Future.wait([
        api.getPerkiraanMingguan(),
        api.getAnalitikHargaBahan(),
        api.getPeringatanMargin(),
      ]);
      if (!mounted) return;
      final alertsRes = res[2] as ({List<PeringatanMarginModel> items, int unreadCount});
      setState(() {
        _forecast = res[0] as Map<String, dynamic>;
        _hargaBahan = res[1] as List<Map<String, dynamic>>;
        _unreadAlerts = alertsRes.unreadCount;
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
      appBar: AppBar(title: const Text('Perkiraan Mingguan')),
      body: _loading
          ? const SkeletonList()
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                    children: [
                      // Tautan cepat Peringatan Margin & Rekomendasi
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.tonalIcon(
                              onPressed: () => context.push('/analitik/peringatan-margin'),
                              icon: const Icon(Icons.warning_amber_outlined),
                              label: Text('Peringatan ($_unreadAlerts)'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton.tonalIcon(
                              onPressed: () => context.push('/analitik/rekomendasi'),
                              icon: const Icon(Icons.auto_awesome_outlined),
                              label: const Text('Rekomendasi'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Ringkasan Perkiraan
                      if (_forecast != null) ...[
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    BadgePill(label: _forecast!['label']?.toString() ?? 'Perkiraan'),
                                    Text(
                                      _forecast!['metode']?.toString() ?? 'Rata-rata 4 minggu',
                                      style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${_forecast!['total_perkiraan_porsi'] ?? 0} porsi',
                                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                        color: cs.primary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text('Periode ${_forecast!['periode_mulai']} s/d ${_forecast!['periode_selesai']}'),
                                const Divider(height: 20),
                                ...((_forecast!['items'] as List?) ?? []).map((raw) {
                                  final item = raw as Map<String, dynamic>;
                                  return ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    dense: true,
                                    title: Text(item['nama_menu'].toString(),
                                        style: const TextStyle(fontWeight: FontWeight.w600)),
                                    subtitle: Text('Rata-rata ${item['rata_rata_harian']} porsi/hari'),
                                    trailing: BadgePill(
                                      label: 'Perkiraan ${item['perkiraan_porsi_mingguan']} porsi',
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 14),

                      // Tren Harga Bahan
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Tren Harga Bahan Pangan',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                          TextButton(
                            onPressed: () => context.push('/bahan'),
                            child: const Text('Kelola & Catat'),
                          ),
                        ],
                      ),
                      ..._hargaBahan.map((b) {
                        final tren = b['status_tren']?.toString() ?? 'stabil';
                        final (bg, fg, icon) = switch (tren) {
                          'naik' => (AppColors.statusCancelledBg, AppColors.statusCancelledText, Icons.trending_up),
                          'turun' => (AppColors.statusReadyBg, AppColors.statusReadyText, Icons.trending_down),
                          _ => (AppColors.statusPendingBg, AppColors.statusPendingText, Icons.trending_flat),
                        };
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Card(
                            child: ListTile(
                              onTap: () => context.push('/bahan'),
                              title: Text(b['nama_bahan'].toString(),
                                  style: const TextStyle(fontWeight: FontWeight.w700)),
                              subtitle: Text(
                                '${formatRupiah(b['harga_terbaru'] as num?)} / ${b['satuan_dasar']}',
                              ),
                              trailing: BadgePill(
                                label: '${b['persentase_perubahan']}%',
                                backgroundColor: bg,
                                foregroundColor: fg,
                                icon: icon,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
    );
  }
}

class PeringatanMarginScreen extends ConsumerStatefulWidget {
  const PeringatanMarginScreen({super.key});

  @override
  ConsumerState<PeringatanMarginScreen> createState() => _PeringatanMarginScreenState();
}

class _PeringatanMarginScreenState extends ConsumerState<PeringatanMarginScreen> {
  List<PeringatanMarginModel> _alerts = [];
  int _unread = 0;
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
      final res = await ref.read(apiClientProvider).getPeringatanMargin();
      if (mounted) {
        setState(() {
          _alerts = res.items;
          _unread = res.unreadCount;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _updateStatus(PeringatanMarginModel alert, String status) async {
    await ref.read(apiClientProvider).updatePeringatanMargin(alert.alertId, status);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Peringatan Margin ($_unread belum dibaca)')),
      body: _loading
          ? const SkeletonList()
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : _alerts.isEmpty
                  ? const EmptyStateView(
                      icon: Icons.verified_outlined,
                      title: 'Semua margin aman',
                      subtitle: 'Belum ada kenaikan harga bahan yang melampaui ambang peringatan.',
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                        itemCount: _alerts.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, i) {
                          final a = _alerts[i];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${a.menu?.namaMenu ?? 'Menu #${a.menuId}'} • ${a.bahan?.namaBahan ?? ''}',
                                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                                        ),
                                      ),
                                      BadgePill(
                                        label: a.statusAlert.toUpperCase(),
                                        backgroundColor: a.statusAlert == 'unread'
                                            ? AppColors.statusCancelledBg
                                            : AppColors.statusReadyBg,
                                        foregroundColor: a.statusAlert == 'unread'
                                            ? AppColors.statusCancelledText
                                            : AppColors.statusReadyText,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Kenaikan bahan +${a.persentaseKenaikan}% • HPP ${formatRupiah(a.hppLama)} -> ${formatRupiah(a.hppSimulasiBaru)}',
                                  ),
                                  Text(
                                    'Margin: ${a.marginLama}% -> ${a.marginSimulasiBaru}%',
                                    style: const TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(a.rekomendasiTindakan),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      if (a.statusAlert == 'unread')
                                        OutlinedButton(
                                          onPressed: () => _updateStatus(a, 'acknowledged'),
                                          child: const Text('Tandai Dibaca'),
                                        ),
                                      const SizedBox(width: 8),
                                      if (a.statusAlert != 'resolved')
                                        FilledButton(
                                          onPressed: () => _updateStatus(a, 'resolved'),
                                          child: const Text('Tandai Selesai'),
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

class RekomendasiMenuScreen extends ConsumerStatefulWidget {
  const RekomendasiMenuScreen({super.key});

  @override
  ConsumerState<RekomendasiMenuScreen> createState() => _RekomendasiMenuScreenState();
}

class _RekomendasiMenuScreenState extends ConsumerState<RekomendasiMenuScreen> {
  List<RekomendasiModel> _items = [];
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
      final list = await ref.read(apiClientProvider).getRekomendasi();
      if (mounted) setState(() { _items = list; _loading = false; });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _apply(RekomendasiModel rec, String status, {bool buatDraf = false}) async {
    await ref.read(apiClientProvider).updateRekomendasi(rec.rekomendasiId, status, buatDrafBundling: buatDraf);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          buatDraf
              ? 'Rekomendasi diterapkan & draf paket bundling dibuat di Menu.'
              : 'Status rekomendasi diperbarui.',
        ),
      ),
    );
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rekomendasi Menu & Bundling')),
      body: _loading
          ? const SkeletonList()
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : _items.isEmpty
                  ? const EmptyStateView(
                      icon: Icons.auto_awesome_outlined,
                      title: 'Belum ada rekomendasi baru',
                      subtitle: 'Rekomendasi otomatis dihitung setiap hari dari transaksi 30 hari terakhir.',
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                        itemCount: _items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, i) {
                          final r = _items[i];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      BadgePill(label: r.jenisRekomendasi.replaceAll('_', ' ').toUpperCase()),
                                      BadgePill(label: r.status.toUpperCase()),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    r.menuPasangan != null
                                        ? '${r.menuUtama?.namaMenu ?? ''} + ${r.menuPasangan?.namaMenu ?? ''}'
                                        : (r.menuUtama?.namaMenu ?? 'Menu #${r.menuUtamaId}'),
                                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                                  ),
                                  if (r.jamPuncak != null) Text('Jam Puncak: ${r.jamPuncak}'),
                                  if (r.skorKepercayaan != null)
                                    Text('Confidence: ${(r.skorKepercayaan! * 100).toStringAsFixed(0)}%'),
                                  const SizedBox(height: 6),
                                  Text(r.deskripsiRekomendasi),
                                  if (r.status == 'baru') ...[
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: OutlinedButton(
                                            onPressed: () => _apply(r, 'diabaikan'),
                                            child: const Text('Abaikan'),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: FilledButton(
                                            onPressed: () => _apply(
                                              r,
                                              'diterapkan',
                                              buatDraf: r.jenisRekomendasi == 'bundling',
                                            ),
                                            child: Text(
                                              r.jenisRekomendasi == 'bundling' ? 'Terapkan Bundling' : 'Terapkan',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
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
