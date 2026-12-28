import 'package:flutter/material.dart';

import '../../core/models/models.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    this.onTap,
    this.onPrimaryAction,
    this.isBusy = false,
  });

  final OrderModel order;
  final VoidCallback? onTap;
  final void Function(String nextStatus)? onPrimaryAction;
  final bool isBusy;

  ({String label, String nextStatus})? get _nextAction {
    return switch (order.orderStatus) {
      'pending' => (label: 'Terima Pesanan', nextStatus: 'accepted'),
      'accepted' => (label: 'Mulai Masak', nextStatus: 'preparing'),
      'preparing' => (label: 'Tandai Siap', nextStatus: 'ready'),
      'ready' => (label: 'Selesaikan', nextStatus: 'completed'),
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final lastPay = order.payments.isNotEmpty ? order.payments.last : null;
    final isPaid = lastPay != null &&
        (lastPay.statusPembayaran == 'paid' || lastPay.statusPembayaran == 'settled');
    final isWaitingVerify = lastPay != null &&
        lastPay.statusPembayaran == 'unpaid' &&
        lastPay.klaimBayarAt != null;

    final totalBayar = (order.grossAmount - order.diskonAmount) + (order.delivery?.biayaAntar ?? 0);
    final action = _nextAction;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        order.nomorOrder,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        formatWibTime(order.waktuPesan),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ],
                  ),
                  OrderStatusChip(status: order.orderStatus),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  BadgePill(label: labelChannel(order.orderChannel), icon: Icons.store_mall_directory_outlined),
                  BadgePill(
                    label: order.meja != null
                        ? '${labelFulfillment(order.fulfillmentMethod)} • ${order.meja!.nomorMeja}'
                        : labelFulfillment(order.fulfillmentMethod),
                  ),
                  if (isPaid)
                    const BadgePill(
                      label: 'Lunas',
                      backgroundColor: AppColors.statusReadyBg,
                      foregroundColor: AppColors.statusReadyText,
                      icon: Icons.check_circle_outline,
                    )
                  else if (isWaitingVerify)
                    const BadgePill(
                      label: 'Menunggu verifikasi',
                      backgroundColor: AppColors.statusPreparingBg,
                      foregroundColor: AppColors.statusPreparingText,
                      icon: Icons.qr_code_2,
                    )
                  else
                    const BadgePill(
                      label: 'Belum bayar',
                      backgroundColor: AppColors.statusCancelledBg,
                      foregroundColor: AppColors.statusCancelledText,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              ...order.items.take(3).map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(
                      '${item.qty}x ${item.menu?.namaMenu ?? 'Menu #${item.menuId}'}${item.varian != null ? ' (${item.varian!.namaVarian})' : ''}',
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )),
              if (order.items.length > 3)
                Text(
                  '+${order.items.length - 3} menu lainnya',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              const Divider(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    formatRupiah(totalBayar),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: cs.primary,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  if (action != null && onPrimaryAction != null)
                    FilledButton(
                      onPressed: isBusy ? null : () => onPrimaryAction!(action.nextStatus),
                      child: isBusy
                          ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                          : Text(action.label),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
