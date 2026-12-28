import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';
import '../pembayaran/pembayaran_sheet.dart';
import '../printer/nota_share.dart';
import '../printer/printer_service.dart';

class DetailPesananScreen extends ConsumerStatefulWidget {
  const DetailPesananScreen({super.key, required this.orderId});

  final int orderId;

  @override
  ConsumerState<DetailPesananScreen> createState() => _DetailPesananScreenState();
}

class _DetailPesananScreenState extends ConsumerState<DetailPesananScreen> {
  OrderModel? _order;
  bool _loading = true;
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final order = await ref.read(apiClientProvider).getOrderDetail(widget.orderId);
      if (mounted) setState(() { _order = order; _loading = false; });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _cancelOrder() async {
    final ctrl = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Batalkan Pesanan'),
        content: TextField(
          controller: ctrl,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Alasan Pembatalan (Wajib)',
            hintText: 'Contoh: Stok bahan habis atau permintaan pelanggan',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Kembali')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error),
            onPressed: () {
              if (ctrl.text.trim().length < 3) return;
              Navigator.pop(ctx, ctrl.text.trim());
            },
            child: const Text('Batalkan'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (reason == null || !mounted) return;

    setState(() => _busy = true);
    try {
      final updated = await ref.read(apiClientProvider).cancelOrder(widget.orderId, reason);
      if (mounted) setState(() { _order = updated; _busy = false; });
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  Future<void> _printReceipt(OrderModel order) async {
    final auth = ref.read(authProvider);
    final storage = ref.read(localStorageProvider);
    final ok = await ThermalPrinterService(storage).printOrderReceipt(
      order: order,
      namaWarung: auth.warung?.namaWarung ?? 'Dhahariyen',
      namaKasir: auth.user?.nama ?? 'Kasir',
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? 'Struk berhasil dikirim ke printer.'
              : 'Printer Bluetooth belum terhubung. Atur di menu Printer Struk.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final order = _order;

    return Scaffold(
      appBar: AppBar(
        title: Text(order?.nomorOrder ?? 'Detail Pesanan'),
        actions: [
          if (order != null)
            IconButton(
              tooltip: 'Cetak Struk',
              onPressed: () => _printReceipt(order),
              icon: const Icon(Icons.print_outlined),
            ),
        ],
      ),
      body: _loading
          ? const SkeletonList(itemCount: 3)
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // Header Status & Meta
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    order!.nomorOrder,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  OrderStatusChip(status: order.orderStatus),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text('Waktu pesan: ${formatWibDateTime(order.waktuPesan)}'),
                              if (order.waktuSelesaiDapur != null)
                                Text('Selesai dapur: ${formatWibDateTime(order.waktuSelesaiDapur)}'),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  BadgePill(label: labelChannel(order.orderChannel)),
                                  BadgePill(label: labelFulfillment(order.fulfillmentMethod)),
                                  if (order.meja != null) BadgePill(label: order.meja!.nomorMeja),
                                  if (order.externalOrderRef != null) BadgePill(label: 'Ref: ${order.externalOrderRef}'),
                                ],
                              ),
                              if (order.pelanggan != null) ...[
                                const Divider(height: 20),
                                Text('Pelanggan: ${order.pelanggan!.namaPelanggan}',
                                    style: const TextStyle(fontWeight: FontWeight.w600)),
                                if (order.pelanggan!.noTelepon != null)
                                  Text('Telepon: ${order.pelanggan!.noTelepon}'),
                              ],
                              if (order.catatanUmum != null && order.catatanUmum!.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text('Catatan: ${order.catatanUmum}', style: TextStyle(color: cs.onSurfaceVariant)),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Pengantaran bila self_delivery
                      if (order.delivery != null) ...[
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Pengantaran',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                                    BadgePill(label: labelDeliveryStatus(order.delivery!.deliveryStatus)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text('Alamat: ${order.delivery!.alamatPengantaran}'),
                                Text('HP Penerima: ${order.delivery!.noHpPenerima}'),
                                Text('Biaya Antar: ${formatRupiah(order.delivery!.biayaAntar)}'),
                                if (order.delivery!.kurir != null)
                                  Text('Kurir Internal: ${order.delivery!.kurir!.nama}')
                                else if (order.delivery!.namaKurirEksternal != null)
                                  Text('Kurir Eksternal: ${order.delivery!.namaKurirEksternal}'),
                                const SizedBox(height: 10),
                                OutlinedButton.icon(
                                  onPressed: () => context.push('/pengantaran'),
                                  icon: const Icon(Icons.delivery_dining_outlined),
                                  label: const Text('Kelola Pengantaran'),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      // Daftar Item
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Rincian Pesanan',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                              const SizedBox(height: 10),
                              ...order.items.map((item) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                '${item.qty}x ${item.menu?.namaMenu ?? 'Menu #${item.menuId}'}',
                                                style: const TextStyle(fontWeight: FontWeight.w600),
                                              ),
                                              if (item.varian != null)
                                                Text(item.varian!.namaVarian,
                                                    style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                                              if (item.catatanItem != null && item.catatanItem!.isNotEmpty)
                                                Text('Catatan: ${item.catatanItem}',
                                                    style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                                            ],
                                          ),
                                        ),
                                        Text(formatRupiah(item.subtotal),
                                            style: const TextStyle(fontWeight: FontWeight.w600)),
                                      ],
                                    ),
                                  )),
                              const Divider(height: 20),
                              _SummaryRow('Subtotal', formatRupiah(order.grossAmount)),
                              if (order.diskonAmount > 0)
                                _SummaryRow('Diskon', '-${formatRupiah(order.diskonAmount)}'),
                              if (order.platformFee > 0)
                                _SummaryRow('Potongan Platform', '-${formatRupiah(order.platformFee)}'),
                              if (order.delivery != null && order.delivery!.biayaAntar > 0)
                                _SummaryRow('Biaya Antar', formatRupiah(order.delivery!.biayaAntar)),
                              const SizedBox(height: 6),
                              _SummaryRow(
                                'Total Tagihan',
                                formatRupiah((order.grossAmount - order.diskonAmount) +
                                    (order.delivery?.biayaAntar ?? 0)),
                                bold: true,
                                valueColor: cs.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (order.payments.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Builder(
                          builder: (context) {
                            final latestPayment = order.payments.last;
                            final statusLabel = switch (latestPayment.statusPembayaran) {
                              'paid' || 'settled' => 'Lunas',
                              _ when latestPayment.klaimBayarAt != null => 'Menunggu Verifikasi',
                              _ => 'Belum Bayar',
                            };
                            return Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Pembayaran',
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                                        ),
                                        BadgePill(label: statusLabel),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text('Metode: ${latestPayment.metodePembayaran.toUpperCase()}'),
                                    if (latestPayment.referensiPembayaran != null &&
                                        latestPayment.referensiPembayaran!.isNotEmpty)
                                      Text('Referensi: ${latestPayment.referensiPembayaran}'),
                                    if (latestPayment.buktiPembayaranUrl != null &&
                                        latestPayment.buktiPembayaranUrl!.isNotEmpty) ...[
                                      const SizedBox(height: 10),
                                      GestureDetector(
                                        onTap: () => showImagePreviewDialog(
                                          context,
                                          title: 'Bukti Pembayaran ${order.nomorOrder}',
                                          imageSource: latestPayment.buktiPembayaranUrl!,
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: WarungImage(
                                            source: latestPayment.buktiPembayaranUrl!,
                                            height: 160,
                                            width: double.infinity,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      OutlinedButton.icon(
                                        onPressed: () => showImagePreviewDialog(
                                          context,
                                          title: 'Bukti Pembayaran ${order.nomorOrder}',
                                          imageSource: latestPayment.buktiPembayaranUrl!,
                                        ),
                                        icon: const Icon(Icons.visibility_outlined),
                                        label: const Text('Cek Bukti Pembayaran'),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                      const SizedBox(height: 16),

                      // Tombol Aksi
                      if (order.orderStatus != 'cancelled') ...[
                        FilledButton.icon(
                          onPressed: _busy
                              ? null
                              : () => showModalBottomSheet<void>(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (_) => PembayaranSheet(order: order, onCompleted: _load),
                                  ),
                          icon: const Icon(Icons.payments_outlined),
                          label: Text(
                            order.payments.any((p) => p.statusPembayaran == 'unpaid' && p.klaimBayarAt != null)
                                ? 'Verifikasi QRIS / Bayar'
                                : 'Bayar / Pembayaran',
                          ),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: () => _printReceipt(order),
                          icon: const Icon(Icons.print_outlined),
                          label: const Text('Cetak Struk'),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: () => kirimNota(
                            context,
                            order,
                            ref.read(authProvider).warung?.namaWarung ?? 'Dhahariyen',
                          ),
                          icon: const Icon(Icons.send_outlined),
                          label: const Text('Kirim Nota (opsional)'),
                        ),
                      ],
                      if (['pending', 'accepted', 'preparing'].contains(order.orderStatus)) ...[
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.alertRed,
                            side: const BorderSide(color: AppColors.alertRed),
                          ),
                          onPressed: _busy ? null : _cancelOrder,
                          icon: const Icon(Icons.cancel_outlined),
                          label: const Text('Batalkan Pesanan'),
                        ),
                      ],
                    ],
                  ),
                ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow(this.label, this.value, {this.bold = false, this.valueColor});

  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
              color: valueColor,
              fontSize: bold ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
