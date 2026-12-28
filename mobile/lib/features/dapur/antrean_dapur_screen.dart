import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class AntreanDapurScreen extends ConsumerStatefulWidget {
  const AntreanDapurScreen({super.key});

  @override
  ConsumerState<AntreanDapurScreen> createState() => _AntreanDapurScreenState();
}

class _AntreanDapurScreenState extends ConsumerState<AntreanDapurScreen> {
  List<OrderModel> _orders = [];
  bool _loading = true;
  String? _error;
  final Set<int> _knownIds = {};
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _load(initial: true);
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => _load(silent: true));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _load({bool initial = false, bool silent = false}) async {
    if (!silent) {
      setState(() { _loading = true; _error = null; });
    }
    try {
      final res = await ref.read(apiClientProvider).getOrders();
      if (!mounted) return;
      final kitchen = res.orders
          .where((o) => ['accepted', 'preparing', 'ready'].contains(o.orderStatus))
          .toList()
        ..sort((a, b) => (a.waktuPesan ?? DateTime.now()).compareTo(b.waktuPesan ?? DateTime.now()));

      if (!initial && _knownIds.isNotEmpty) {
        for (final o in kitchen.where((o) => !_knownIds.contains(o.orderId))) {
          ref.read(orderNotifierProvider).notifyNewOrder(
                nomorOrder: o.nomorOrder,
                summary: '${o.items.length} menu masuk antrean dapur',
              );
        }
      }
      _knownIds
        ..clear()
        ..addAll(kitchen.map((e) => e.orderId));

      setState(() {
        _orders = kitchen;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (mounted && !silent) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _transition(OrderModel order, String next) async {
    final idx = _orders.indexWhere((o) => o.orderId == order.orderId);
    if (idx == -1) return;
    final prev = _orders[idx];
    setState(() => _orders = List.of(_orders)..[idx] = prev.copyWith(orderStatus: next));
    try {
      final updated = await ref.read(apiClientProvider).transitionOrder(order.orderId, next);
      if (!mounted) return;
      setState(() => _orders = List.of(_orders)..[idx] = updated);
    } catch (e) {
      if (!mounted) return;
      setState(() => _orders = List.of(_orders)..[idx] = prev);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDapurOnly = ref.watch(authProvider).user?.role == 'dapur';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Antrean Dapur'),
        actions: [
          if (isDapurOnly)
            IconButton(
              tooltip: 'Keluar',
              onPressed: () => ref.read(authProvider.notifier).logout(),
              icon: const Icon(Icons.logout),
            ),
        ],
      ),
      body: _loading
          ? const SkeletonList()
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : _orders.isEmpty
                  ? const EmptyStateView(
                      icon: Icons.soup_kitchen_outlined,
                      title: 'Antrean dapur kosong',
                      subtitle: 'Pesanan yang diterima kasir akan muncul otomatis di sini.',
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: _orders.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 14),
                        itemBuilder: (_, i) {
                          final o = _orders[i];
                          final waitMinutes = o.waktuPesan != null
                              ? DateTime.now().difference(o.waktuPesan!).inMinutes
                              : 0;
                          final isLate = waitMinutes > 15 && o.orderStatus != 'ready';

                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(
                                color: isLate ? AppColors.alertRed : Theme.of(context).colorScheme.outlineVariant,
                                width: isLate ? 2 : 1,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        o.nomorOrder,
                                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                                      ),
                                      Row(
                                        children: [
                                          if (isLate)
                                            Padding(
                                              padding: const EdgeInsets.only(right: 6),
                                              child: BadgePill(
                                                label: 'Tunggu ${waitMinutes}m',
                                                backgroundColor: AppColors.statusCancelledBg,
                                                foregroundColor: AppColors.statusCancelledText,
                                                icon: Icons.timer_outlined,
                                              ),
                                            ),
                                          OrderStatusChip(status: o.orderStatus),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '${formatWibTime(o.waktuPesan)} • ${labelFulfillment(o.fulfillmentMethod)}${o.meja != null ? ' • ${o.meja!.nomorMeja}' : ''}',
                                  ),
                                  const Divider(height: 18),
                                  ...o.items.map((item) => Padding(
                                        padding: const EdgeInsets.only(bottom: 6),
                                        child: Text(
                                          '${item.qty}x ${item.menu?.namaMenu ?? 'Menu #${item.menuId}'}${item.varian != null ? ' (${item.varian!.namaVarian})' : ''}${item.catatanItem != null ? ' — ${item.catatanItem}' : ''}',
                                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                        ),
                                      )),
                                  if (o.catatanUmum != null && o.catatanUmum!.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        'Catatan: ${o.catatanUmum}',
                                        style: const TextStyle(color: AppColors.statusPreparingText, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  const SizedBox(height: 14),
                                  if (o.orderStatus == 'accepted')
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton.icon(
                                        onPressed: () => _transition(o, 'preparing'),
                                        icon: const Icon(Icons.local_fire_department_outlined),
                                        label: const Text('Mulai Masak'),
                                      ),
                                    )
                                  else if (o.orderStatus == 'preparing')
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton.icon(
                                        onPressed: () => _transition(o, 'ready'),
                                        icon: const Icon(Icons.check_circle_outline),
                                        label: const Text('Tandai Siap'),
                                      ),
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
