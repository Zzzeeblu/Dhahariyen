import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';
import '../printer/printer_service.dart';
import 'order_card.dart';

class PesananScreen extends ConsumerStatefulWidget {
  const PesananScreen({super.key});

  @override
  ConsumerState<PesananScreen> createState() => _PesananScreenState();
}

class _PesananScreenState extends ConsumerState<PesananScreen> {
  static const _statusFilters = <({String key, String label})>[
    (key: 'semua', label: 'Semua'),
    (key: 'pending', label: 'Baru'),
    (key: 'preparing', label: 'Dimasak'),
    (key: 'ready', label: 'Siap'),
    (key: 'completed', label: 'Selesai'),
    (key: 'cancelled', label: 'Batal'),
  ];

  String _selectedFilter = 'semua';
  List<OrderModel> _orders = [];
  bool _loading = true;
  String? _error;
  final Set<int> _knownOrderIds = {};
  final Set<int> _busyOrderIds = {};
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    _fetchOrders(initial: true);
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) => _fetchOrders(silent: true));
    ref.read(offlineSyncServiceProvider).startListening(
      onSynced: (count) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$count pesanan offline berhasil dikirim ke server.')),
        );
        _fetchOrders(silent: true);
      },
    );
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }

  Future<void> _fetchOrders({bool initial = false, bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }

    try {
      final res = await ref.read(apiClientProvider).getOrders();
      if (!mounted) return;

      if (!initial && _knownOrderIds.isNotEmpty) {
        final newOrders = res.orders.where(
          (o) => !_knownOrderIds.contains(o.orderId) && o.orderStatus == 'pending',
        );
        for (final o in newOrders) {
          ref.read(orderNotifierProvider).notifyNewOrder(
                nomorOrder: o.nomorOrder,
                summary: '${labelChannel(o.orderChannel)} • ${formatRupiah(o.grossAmount)}',
              );
        }
      }
      _knownOrderIds
        ..clear()
        ..addAll(res.orders.map((e) => e.orderId));

      setState(() {
        _orders = res.orders;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      if (!silent) {
        setState(() {
          _loading = false;
          _error = e.toString();
        });
      }
    }
  }

  /// Optimistic UI transition dengan rollback otomatis bila API menolak.
  Future<void> _transitionOptimistic(OrderModel order, String nextStatus) async {
    final idx = _orders.indexWhere((o) => o.orderId == order.orderId);
    if (idx == -1) return;

    final previous = _orders[idx];
    setState(() {
      _busyOrderIds.add(order.orderId);
      _orders = List<OrderModel>.from(_orders)..[idx] = previous.copyWith(orderStatus: nextStatus);
    });

    try {
      final updated = await ref.read(apiClientProvider).transitionOrder(order.orderId, nextStatus);
      if (!mounted) return;
      setState(() {
        final currentIdx = _orders.indexWhere((o) => o.orderId == order.orderId);
        if (currentIdx != -1) {
          _orders = List<OrderModel>.from(_orders)..[currentIdx] = updated;
        }
        _busyOrderIds.remove(order.orderId);
      });

      // Cetak otomatis saat pesanan diterima jika pengaturan printer aktif
      if (nextStatus == 'accepted') {
        final storage = ref.read(localStorageProvider);
        final cfg = await storage.getPrinterConfig();
        if (cfg.autoPrintOnAccept && cfg.macAddress != null) {
          final auth = ref.read(authProvider);
          await ThermalPrinterService(storage).printOrderReceipt(
            order: updated,
            namaWarung: auth.warung?.namaWarung ?? 'Dhahariyen',
            namaKasir: auth.user?.nama ?? 'Kasir',
          );
        }
      }
    } catch (e) {
      if (!mounted) return;
      // Rollback ke status sebelumnya
      setState(() {
        final currentIdx = _orders.indexWhere((o) => o.orderId == order.orderId);
        if (currentIdx != -1) {
          _orders = List<OrderModel>.from(_orders)..[currentIdx] = previous;
        }
        _busyOrderIds.remove(order.orderId);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengubah status: $e')),
      );
    }
  }

  List<OrderModel> get _filteredOrders {
    if (_selectedFilter == 'semua') return _orders;
    if (_selectedFilter == 'preparing') {
      return _orders.where((o) => o.orderStatus == 'accepted' || o.orderStatus == 'preparing').toList();
    }
    return _orders.where((o) => o.orderStatus == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final pendingOffline = ref.watch(pendingOfflineOrdersProvider).valueOrNull ?? [];
    final cs = Theme.of(context).colorScheme;

    final activeCount = _orders
        .where((o) => ['pending', 'accepted', 'preparing', 'ready'].contains(o.orderStatus))
        .length;
    final todayStr = DateTime.now().toIso8601String().substring(0, 10);
    final omzetToday = _orders
        .where((o) =>
            o.orderStatus != 'cancelled' &&
            o.waktuPesan != null &&
            o.waktuPesan!.toIso8601String().startsWith(todayStr))
        .fold<double>(0, (sum, o) => sum + o.grossAmount);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dhahariyen', style: TextStyle(fontSize: 12, color: cs.primary, fontWeight: FontWeight.w600)),
            Text(auth.warung?.namaWarung ?? 'Pesanan', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: BadgePill(
              label: (auth.warung?.isOpen ?? true) ? 'Buka' : 'Tutup',
              backgroundColor: (auth.warung?.isOpen ?? true)
                  ? AppColors.statusReadyBg
                  : AppColors.statusCancelledBg,
              foregroundColor: (auth.warung?.isOpen ?? true)
                  ? AppColors.statusReadyText
                  : AppColors.statusCancelledText,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await context.push('/pesanan/tambah');
          _fetchOrders(silent: true);
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah Pesanan'),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(offlineSyncServiceProvider).syncAll();
          await _fetchOrders();
        },
        child: CustomScrollView(
          slivers: [
            // Ringkasan Aktif & Omzet Hari Ini
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Pesanan Aktif', style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
                              const SizedBox(height: 4),
                              Text(
                                '$activeCount pesanan',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Omzet Hari Ini', style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
                              const SizedBox(height: 4),
                              Text(
                                formatRupiah(omzetToday),
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      color: cs.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Antrean Offline Belum Terkirim
            if (pendingOffline.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Card(
                    color: AppColors.statusPreparingBg,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              BadgePill(
                                label: '${pendingOffline.length} Belum terkirim',
                                backgroundColor: Colors.white,
                                foregroundColor: AppColors.statusPreparingText,
                                icon: Icons.cloud_upload_outlined,
                              ),
                              TextButton.icon(
                                onPressed: () async {
                                  final synced = await ref.read(offlineSyncServiceProvider).syncAll();
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          synced > 0
                                              ? '$synced pesanan terkirim.'
                                              : 'Masih belum dapat mengirim pesanan offline.',
                                        ),
                                      ),
                                    );
                                    if (synced > 0) _fetchOrders(silent: true);
                                  }
                                },
                                icon: const Icon(Icons.sync, size: 18),
                                label: const Text('Kirim Ulang'),
                              ),
                            ],
                          ),
                          ...pendingOffline.map((p) => Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  '• ${labelChannel(p.orderChannel)} • ${p.summaryText} (${formatRupiah(p.estimatedTotal)})',
                                  style: const TextStyle(color: AppColors.statusPreparingText, fontSize: 13),
                                ),
                              )),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

            // Filter Chips
            SliverToBoxAdapter(
              child: SizedBox(
                height: 52,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  scrollDirection: Axis.horizontal,
                  itemCount: _statusFilters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final f = _statusFilters[i];
                    return FilterChip(
                      selected: _selectedFilter == f.key,
                      label: Text(f.label),
                      onSelected: (_) => setState(() => _selectedFilter = f.key),
                    );
                  },
                ),
              ),
            ),

            // Daftar Pesanan
            if (_loading)
              const SliverFillRemaining(child: SkeletonList())
            else if (_error != null)
              SliverFillRemaining(
                child: ErrorStateView(message: _error!, onRetry: _fetchOrders),
              )
            else if (_filteredOrders.isEmpty)
              const SliverFillRemaining(
                child: EmptyStateView(
                  icon: Icons.receipt_long_outlined,
                  title: 'Belum ada pesanan',
                  subtitle: 'Pesanan masuk dari QR Meja atau Kasir akan muncul di sini otomatis.',
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                sliver: SliverList.separated(
                  itemCount: _filteredOrders.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) {
                    final order = _filteredOrders[i];
                    return OrderCard(
                      order: order,
                      isBusy: _busyOrderIds.contains(order.orderId),
                      onTap: () async {
                        await context.push('/pesanan/${order.orderId}');
                        _fetchOrders(silent: true);
                      },
                      onPrimaryAction: (next) => _transitionOptimistic(order, next),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
