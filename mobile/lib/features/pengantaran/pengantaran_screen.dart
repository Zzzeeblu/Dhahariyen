import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class PengantaranScreen extends ConsumerStatefulWidget {
  const PengantaranScreen({super.key});

  @override
  ConsumerState<PengantaranScreen> createState() => _PengantaranScreenState();
}

class _PengantaranScreenState extends ConsumerState<PengantaranScreen> {
  List<DeliveryModel> _deliveries = [];
  List<UserModel> _kurirs = [];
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
      final role = ref.read(authProvider).user?.role;
      final list = await api.getDeliveries();
      List<UserModel> kurirs = [];
      if (role == 'owner') {
        final allUsers = await api.getUsers();
        kurirs = allUsers.where((u) => u.role == 'kurir' && u.isActive).toList();
      }
      if (mounted) {
        setState(() {
          _deliveries = list;
          _kurirs = kurirs;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _assignDialog(DeliveryModel d) async {
    int? selectedKurirId = d.kurirUserId ?? (_kurirs.isNotEmpty ? _kurirs.first.userId : null);
    final extCtrl = TextEditingController(text: d.namaKurirEksternal ?? '');
    var useInternal = _kurirs.isNotEmpty;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          title: Text('Tugaskan Kurir — ${d.order?.nomorOrder ?? '#${d.orderId}'}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_kurirs.isNotEmpty)
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text('Internal')),
                    ButtonSegment(value: false, label: Text('Eksternal')),
                  ],
                  selected: {useInternal},
                  onSelectionChanged: (s) => setS(() => useInternal = s.first),
                ),
              const SizedBox(height: 12),
              if (useInternal && _kurirs.isNotEmpty)
                DropdownButtonFormField<int>(
                  initialValue: selectedKurirId,
                  decoration: const InputDecoration(labelText: 'Pilih Kurir Internal'),
                  items: _kurirs.map((k) => DropdownMenuItem(value: k.userId, child: Text('${k.nama} (${k.noHp})'))).toList(),
                  onChanged: (v) => setS(() => selectedKurirId = v),
                )
              else
                TextField(
                  controller: extCtrl,
                  decoration: const InputDecoration(labelText: 'Nama Kurir Eksternal / Ojol'),
                ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
            FilledButton(
              onPressed: () async {
                try {
                  await ref.read(apiClientProvider).assignDelivery(
                        d.deliveryId,
                        kurirUserId: useInternal ? selectedKurirId : null,
                        namaKurirEksternal: useInternal ? null : extCtrl.text.trim(),
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                  _load();
                } catch (e) {
                  if (ctx.mounted) {
                    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                }
              },
              child: const Text('Tugaskan'),
            ),
          ],
        ),
      ),
    );
    extCtrl.dispose();
  }

  Future<void> _changeStatus(DeliveryModel d, String nextStatus) async {
    try {
      await ref.read(apiClientProvider).updateDeliveryStatus(d.deliveryId, nextStatus);
      _load();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).user;
    final isKurirOnly = user?.role == 'kurir';
    final canAssign = user?.role == 'owner' || user?.role == 'kasir';

    return Scaffold(
      appBar: AppBar(
        title: Text(isKurirOnly ? 'Pengantaran Saya' : 'Pengelolaan Pengantaran'),
        actions: [
          if (isKurirOnly)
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
              : _deliveries.isEmpty
                  ? const EmptyStateView(
                      icon: Icons.delivery_dining_outlined,
                      title: 'Belum ada tugas pengantaran',
                      subtitle: 'Pesanan pesan antar akan tampil di sini.',
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: _deliveries.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final d = _deliveries[i];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        d.order?.nomorOrder ?? 'Order #${d.orderId}',
                                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                                      ),
                                      BadgePill(label: labelDeliveryStatus(d.deliveryStatus)),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text('Alamat: ${d.alamatPengantaran}', style: const TextStyle(fontWeight: FontWeight.w500)),
                                  Text('HP Penerima: ${d.noHpPenerima}'),
                                  Text('Biaya Antar: ${formatRupiah(d.biayaAntar)}'),
                                  if (d.kurir != null)
                                    Text('Kurir: ${d.kurir!.nama}')
                                  else if (d.namaKurirEksternal != null)
                                    Text('Kurir Eksternal: ${d.namaKurirEksternal}'),
                                  const SizedBox(height: 12),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      if (canAssign)
                                        OutlinedButton.icon(
                                          onPressed: () => _assignDialog(d),
                                          icon: const Icon(Icons.person_pin_circle_outlined, size: 18),
                                          label: const Text('Tugaskan Kurir'),
                                        ),
                                      if (d.deliveryStatus == 'assigned')
                                        FilledButton.tonal(
                                          onPressed: () => _changeStatus(d, 'picked_up'),
                                          child: const Text('Diambil'),
                                        ),
                                      if (d.deliveryStatus == 'picked_up' || d.deliveryStatus == 'assigned')
                                        FilledButton.tonal(
                                          onPressed: () => _changeStatus(d, 'on_the_way'),
                                          child: const Text('Sedang Diantar'),
                                        ),
                                      if (d.deliveryStatus != 'delivered' && d.deliveryStatus != 'failed') ...[
                                        FilledButton(
                                          onPressed: () => _changeStatus(d, 'delivered'),
                                          child: const Text('Tandai Terkirim'),
                                        ),
                                        TextButton(
                                          onPressed: () => _changeStatus(d, 'failed'),
                                          child: const Text('Gagal'),
                                        ),
                                      ],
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
