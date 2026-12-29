import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

/// Fungsi murni hitung kembalian agar mudah diverifikasi di unit/widget test.
double hitungKembalian(double tagihan, double uangDiterima) {
  return uangDiterima - tagihan;
}

class PembayaranSheet extends ConsumerStatefulWidget {
  const PembayaranSheet({
    super.key,
    required this.order,
    required this.onCompleted,
  });

  final OrderModel order;
  final VoidCallback onCompleted;

  @override
  ConsumerState<PembayaranSheet> createState() => _PembayaranSheetState();
}

class _PembayaranSheetState extends ConsumerState<PembayaranSheet> {
  String _metode = 'tunai';
  final _uangCtrl = TextEditingController();
  final _refCtrl = TextEditingController();
  String? _proofDataUri;
  bool _submitting = false;

  double get _tagihan =>
      (widget.order.grossAmount - widget.order.diskonAmount) + (widget.order.delivery?.biayaAntar ?? 0);

  double get _uangDiterima => double.tryParse(_uangCtrl.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  double get _kembalian => hitungKembalian(_tagihan, _uangDiterima);

  PaymentModel? get _pendingClaimPayment {
    for (final p in widget.order.payments.reversed) {
      if (p.statusPembayaran == 'unpaid' && p.klaimBayarAt != null) {
        return p;
      }
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _uangCtrl.text = _tagihan.round().toString();
    if (_pendingClaimPayment != null) {
      _metode = 'qris';
    }
    _syncShiftIfMissing();
  }

  Future<void> _syncShiftIfMissing() async {
    if (ref.read(authProvider).activeShift != null) return;
    try {
      final s = await ref.read(apiClientProvider).getCurrentShift();
      if (mounted && s != null) {
        ref.read(authProvider.notifier).setShift(s);
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _uangCtrl.dispose();
    _refCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickProof() async {
    final dataUri = await pickCompressedImageDataUri();
    if (mounted && dataUri != null) {
      setState(() => _proofDataUri = dataUri);
    }
  }

  Future<void> _submitPayment() async {
    if (_metode == 'tunai' && _kembalian < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Uang diterima kurang dari total tagihan.')),
      );
      return;
    }
    final existingProof = _pendingClaimPayment?.buktiPembayaranUrl;
    if (_metode != 'tunai' && _proofDataUri == null && (existingProof == null || existingProof.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bukti pembayaran wajib diunggah untuk QRIS/Transfer.')),
      );
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref.read(apiClientProvider).createPayment(widget.order.orderId, {
        'metode_pembayaran': _metode,
        if (_metode == 'tunai') 'uang_diterima': _uangDiterima,
        if (_refCtrl.text.trim().isNotEmpty) 'referensi_pembayaran': _refCtrl.text.trim(),
        if (_metode != 'tunai' && _proofDataUri != null) 'bukti_pembayaran_data_url': _proofDataUri,
        'mark_paid': true,
      });
      if (!mounted) return;
      Navigator.pop(context);
      widget.onCompleted();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pembayaran berhasil dicatat.')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _verifyClaim(PaymentModel payment) async {
    final hasProof = (payment.buktiPembayaranUrl?.isNotEmpty ?? false) || _proofDataUri != null;
    if (!hasProof) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bukti pembayaran wajib diunggah sebelum verifikasi.')),
      );
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref.read(apiClientProvider).verifyPayment(
            payment.paymentId,
            referensi: _refCtrl.text.trim(),
            buktiPembayaranDataUrl: _proofDataUri,
          );
      if (!mounted) return;
      Navigator.pop(context);
      widget.onCompleted();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pembayaran QRIS berhasil diverifikasi lunas.')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final authState = ref.watch(authProvider);
    final warung = authState.warung;
    final activeShift = authState.activeShift;
    final activeQris = warung?.qrisImageUrl;
    final claimed = _pendingClaimPayment;
    final hasClaimProof = (claimed?.buktiPembayaranUrl?.isNotEmpty ?? false) || _proofDataUri != null;
    final hasNonCashProof = _proofDataUri != null || (claimed?.buktiPembayaranUrl?.isNotEmpty ?? false);
    final canSubmitPayment = !_submitting && (_metode == 'tunai' ? activeShift != null : hasNonCashProof);
    final quickAmounts = <int>{
      _tagihan.round(),
      ((_tagihan / 10000).ceil() * 10000),
      50000,
      100000,
    }.where((v) => v >= _tagihan.round()).toList()
      ..sort();

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pembayaran ${widget.order.nomorOrder}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cs.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Tagihan', style: TextStyle(fontWeight: FontWeight.w600)),
                  Text(
                    formatRupiah(_tagihan),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: cs.primary,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ),
            if (claimed != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.statusPreparingBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BadgePill(
                      label: 'Menunggu verifikasi',
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.statusPreparingText,
                      icon: Icons.qr_code_2,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pelanggan mengklaim bayar QRIS pada ${formatWibTime(claimed.klaimBayarAt)}. Pastikan dana sudah masuk mutasi QRIS.',
                      style: const TextStyle(color: AppColors.statusPreparingText, fontSize: 13),
                    ),
                    if (claimed.buktiPembayaranUrl != null && claimed.buktiPembayaranUrl!.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () => showImagePreviewDialog(
                          context,
                          title: 'Bukti Pembayaran ${widget.order.nomorOrder}',
                          imageSource: claimed.buktiPembayaranUrl!,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: WarungImage(
                            source: claimed.buktiPembayaranUrl!,
                            height: 140,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          key: const Key('btn_cek_bukti_klaim'),
                          onPressed: () => showImagePreviewDialog(
                            context,
                            title: 'Bukti Pembayaran ${widget.order.nomorOrder}',
                            imageSource: claimed.buktiPembayaranUrl!,
                          ),
                          icon: const Icon(Icons.receipt_long_outlined),
                          label: const Text('Cek Bukti Pembayaran'),
                        ),
                      ),
                    ] else if (_proofDataUri == null) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Belum ada bukti pembayaran. Tidak dapat verifikasi sebelum bukti pembayaran diunggah.',
                        style: TextStyle(color: cs.error, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        key: const Key('btn_verify_qris'),
                        onPressed: (_submitting || !hasClaimProof) ? null : () => _verifyClaim(claimed),
                        icon: const Icon(Icons.verified_outlined),
                        label: Text(hasClaimProof ? 'Verifikasi QRIS Lunas' : 'Upload Bukti Dulu untuk Verifikasi'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 14),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'tunai', label: Text('Tunai'), icon: Icon(Icons.payments_outlined)),
                ButtonSegment(value: 'qris', label: Text('QRIS'), icon: Icon(Icons.qr_code_2)),
                ButtonSegment(value: 'transfer', label: Text('Transfer'), icon: Icon(Icons.account_balance_outlined)),
              ],
              selected: {_metode},
              onSelectionChanged: (s) => setState(() => _metode = s.first),
            ),
            const SizedBox(height: 14),
            if (_metode == 'tunai') ...[
              if (activeShift == null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.statusCancelledBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Shift kasir belum dibuka. Buka shift kasir terlebih dahulu sebelum menerima pembayaran tunai.',
                        style: TextStyle(color: AppColors.statusCancelledText, fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        key: const Key('btn_buka_shift_dari_bayar'),
                        onPressed: () {
                          final router = GoRouter.of(context);
                          Navigator.pop(context);
                          router.push('/shift');
                        },
                        icon: const Icon(Icons.point_of_sale_outlined),
                        label: const Text('Buka Shift Kasir'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                key: const Key('input_uang_diterima'),
                controller: _uangCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Uang Diterima (Rp)',
                  prefixText: 'Rp ',
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: quickAmounts.map((amt) {
                  return ActionChip(
                    label: Text(amt == _tagihan.round() ? 'Uang Pas' : formatRupiah(amt)),
                    onPressed: () {
                      _uangCtrl.text = amt.toString();
                      setState(() {});
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Kembalian', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  Text(
                    key: const Key('text_kembalian'),
                    _kembalian >= 0 ? formatRupiah(_kembalian) : 'Kurang ${formatRupiah(_kembalian.abs())}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: _kembalian >= 0 ? cs.primary : cs.error,
                    ),
                  ),
                ],
              ),
            ] else ...[
              if (_metode == 'qris' && activeQris != null && activeQris.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'QRIS Warung',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: cs.primary),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => showImagePreviewDialog(
                          context,
                          title: 'QRIS Warung',
                          imageSource: activeQris,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: WarungImage(source: activeQris, height: 150, fit: BoxFit.contain),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _refCtrl,
                decoration: const InputDecoration(
                  labelText: 'Referensi / ID Transaksi (Opsional)',
                  hintText: 'Contoh: QRIS-20261217-01',
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                key: const Key('btn_upload_bukti_bayar'),
                onPressed: _submitting ? null : _pickProof,
                icon: const Icon(Icons.upload_file_outlined),
                label: Text(_proofDataUri == null ? 'Unggah Bukti Pembayaran (Wajib)' : 'Ganti Bukti Pembayaran'),
              ),
              if (!hasNonCashProof) ...[
                const SizedBox(height: 6),
                Text(
                  'Wajib unggah bukti pembayaran sebelum menyimpan/verifikasi.',
                  style: TextStyle(color: cs.error, fontSize: 12),
                ),
              ],
              if (_proofDataUri != null) ...[
                const SizedBox(height: 8),
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    GestureDetector(
                      onTap: () => showImagePreviewDialog(
                        context,
                        title: 'Preview Bukti Pembayaran',
                        imageSource: _proofDataUri!,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: WarungImage(
                          source: _proofDataUri!,
                          height: 140,
                          width: double.infinity,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => setState(() => _proofDataUri = null),
                      icon: const Icon(Icons.close, size: 18),
                    ),
                  ],
                ),
              ],
            ],
            const SizedBox(height: 18),
            FilledButton(
              key: const Key('btn_simpan_bayar'),
              onPressed: canSubmitPayment ? _submitPayment : null,
              child: _submitting
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text('Simpan Pembayaran ${_metode.toUpperCase()}'),
            ),
          ],
        ),
      ),
    );
  }
}
