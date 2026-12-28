import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/models/models.dart';
import '../../core/network/api_error.dart';
import '../../core/providers.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class _DraftCartItem {
  _DraftCartItem({
    required this.menu,
    this.varian,
  });

  final MenuItemModel menu;
  final MenuVarianModel? varian;
  int qty = 1;
  String catatan = '';

  double get unitPrice => menu.hargaDasar + (varian?.tambahanHarga ?? 0);
  double get subtotal => unitPrice * qty;
}

class TambahPesananScreen extends ConsumerStatefulWidget {
  const TambahPesananScreen({super.key, this.initialMenus});

  /// Opsional untuk injeksi menu saat pengujian widget offline.
  final List<MenuItemModel>? initialMenus;

  @override
  ConsumerState<TambahPesananScreen> createState() => _TambahPesananScreenState();
}

class _TambahPesananScreenState extends ConsumerState<TambahPesananScreen> {
  static const _channels = [
    'kasir_pos',
    'qr_meja',
    'whatsapp',
    'telepon',
    'gofood',
    'grabfood',
    'shopeefood',
  ];

  String _channel = 'kasir_pos';
  String _fulfillment = 'dine_in';
  int? _selectedMejaId;
  List<MenuItemModel> _menus = [];
  List<MejaModel> _mejas = [];
  final List<_DraftCartItem> _cart = [];
  bool _loading = true;
  bool _submitting = false;

  final _extRefCtrl = TextEditingController();
  final _platformFeeCtrl = TextEditingController(text: '0');
  final _diskonCtrl = TextEditingController(text: '0');
  final _namaPelangganCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();
  final _noHpPenerimaCtrl = TextEditingController();
  final _biayaAntarCtrl = TextEditingController(text: '5000');
  final _catatanCtrl = TextEditingController();

  bool get _isPlatformChannel => ['gofood', 'grabfood', 'shopeefood'].contains(_channel);

  double get _gross => _cart.fold(0, (s, i) => s + i.subtotal);
  double get _diskon => double.tryParse(_diskonCtrl.text) ?? 0;
  double get _biayaAntar => _fulfillment == 'self_delivery' ? (double.tryParse(_biayaAntarCtrl.text) ?? 0) : 0;
  double get _totalBayar => (_gross - _diskon).clamp(0, double.infinity) + _biayaAntar;

  @override
  void initState() {
    super.initState();
    if (widget.initialMenus != null) {
      _menus = widget.initialMenus!;
      _loading = false;
    } else {
      _loadData();
    }
  }

  @override
  void dispose() {
    _extRefCtrl.dispose();
    _platformFeeCtrl.dispose();
    _diskonCtrl.dispose();
    _namaPelangganCtrl.dispose();
    _alamatCtrl.dispose();
    _noHpPenerimaCtrl.dispose();
    _biayaAntarCtrl.dispose();
    _catatanCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final api = ref.read(apiClientProvider);
      final results = await Future.wait([api.getMenus(), api.getMeja()]);
      if (!mounted) return;
      final warung = ref.read(authProvider).warung;
      setState(() {
        _menus = (results[0] as List<MenuItemModel>).where((m) => m.isTersedia).toList();
        _mejas = (results[1] as List<MejaModel>).where((m) => m.statusMeja != 'nonaktif').toList();
        if (warung != null) {
          _biayaAntarCtrl.text = warung.biayaAntarFlat.round().toString();
        }
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _addMenuToCart(MenuItemModel menu) async {
    MenuVarianModel? chosenVarian;
    if (menu.varians.isNotEmpty) {
      chosenVarian = await showModalBottomSheet<MenuVarianModel>(
        context: context,
        builder: (ctx) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text('Pilih Varian — ${menu.namaMenu}',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
              ...menu.varians.where((v) => v.isTersedia).map(
                    (v) => ListTile(
                      title: Text(v.namaVarian),
                      trailing: Text(v.tambahanHarga > 0 ? '+${formatRupiah(v.tambahanHarga)}' : 'Gratis'),
                      onTap: () => Navigator.pop(ctx, v),
                    ),
                  ),
            ],
          ),
        ),
      );
      if (chosenVarian == null) return;
    }

    setState(() {
      final existingIdx = _cart.indexWhere(
        (c) => c.menu.menuId == menu.menuId && c.varian?.varianId == chosenVarian?.varianId,
      );
      if (existingIdx != -1) {
        _cart[existingIdx].qty++;
      } else {
        _cart.add(_DraftCartItem(menu: menu, varian: chosenVarian));
      }
    });
  }

  Future<void> _submitOrder() async {
    if (_cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih minimal satu menu terlebih dahulu.')),
      );
      return;
    }
    if (_fulfillment == 'self_delivery' &&
        (_alamatCtrl.text.trim().isEmpty || _noHpPenerimaCtrl.text.trim().isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alamat dan nomor HP penerima wajib diisi untuk Antar sendiri.')),
      );
      return;
    }

    setState(() => _submitting = true);
    final clientUuid = const Uuid().v4();
    final payload = <String, dynamic>{
      'client_order_uuid': clientUuid,
      'order_channel': _channel,
      'fulfillment_method': _fulfillment,
      if (_selectedMejaId != null && _fulfillment == 'dine_in') 'meja_id': _selectedMejaId,
      if (_isPlatformChannel && _extRefCtrl.text.trim().isNotEmpty) 'external_order_ref': _extRefCtrl.text.trim(),
      if (_isPlatformChannel) 'platform_fee': double.tryParse(_platformFeeCtrl.text) ?? 0,
      'diskon_amount': _diskon,
      if (_namaPelangganCtrl.text.trim().isNotEmpty) 'nama_pelanggan': _namaPelangganCtrl.text.trim(),
      if (_catatanCtrl.text.trim().isNotEmpty) 'catatan_umum': _catatanCtrl.text.trim(),
      if (_fulfillment == 'self_delivery') ...{
        'alamat_pengantaran': _alamatCtrl.text.trim(),
        'no_hp_penerima': _noHpPenerimaCtrl.text.trim(),
        'biaya_antar': _biayaAntar,
      },
      'items': _cart
          .map((c) => {
                'menu_id': c.menu.menuId,
                if (c.varian != null) 'varian_id': c.varian!.varianId,
                'qty': c.qty,
                if (c.catatan.isNotEmpty) 'catatan_item': c.catatan,
              })
          .toList(),
    };

    try {
      await ref.read(apiClientProvider).createOrder(payload);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesanan berhasil dibuat.')),
      );
      Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (e.isNetworkError) {
        await _saveOffline(clientUuid, payload, e.message);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
    } catch (e) {
      await _saveOffline(clientUuid, payload, e.toString());
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _saveOffline(String uuid, Map<String, dynamic> payload, String errMsg) async {
    final summary = _cart.map((c) => '${c.qty}x ${c.menu.namaMenu}').join(', ');
    await ref.read(offlineQueueDbProvider).enqueueOrder(
          clientOrderUuid: uuid,
          payload: payload,
          estimatedTotal: _totalBayar,
          orderChannel: _channel,
          fulfillmentMethod: _fulfillment,
          summaryText: summary,
          lastError: errMsg,
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Koneksi terputus. Pesanan disimpan lokal (Belum terkirim) dan akan dikirim otomatis saat online.'),
      ),
    );
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Pesanan')),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.surfaceContainerLowest,
            border: Border(top: BorderSide(color: cs.outlineVariant)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${_cart.fold<int>(0, (s, c) => s + c.qty)} item',
                        style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
                    Text(
                      formatRupiah(_totalBayar),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: cs.primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                key: const Key('btn_kirim_pesanan'),
                onPressed: _submitting ? null : _submitOrder,
                icon: const Icon(Icons.send_outlined),
                label: const Text('Simpan Pesanan'),
              ),
            ],
          ),
        ),
      ),
      body: _loading
          ? const SkeletonList()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Kanal Pesanan', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _channels.map((ch) {
                    return ChoiceChip(
                      label: Text(labelChannel(ch)),
                      selected: _channel == ch,
                      onSelected: (_) {
                        setState(() {
                          _channel = ch;
                          if (['gofood', 'grabfood', 'shopeefood'].contains(ch)) {
                            _fulfillment = 'platform_delivery';
                          } else if (_fulfillment == 'platform_delivery') {
                            _fulfillment = 'dine_in';
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                if (_isPlatformChannel) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _extRefCtrl,
                          decoration: const InputDecoration(labelText: 'Ref Order Platform', hintText: 'GF-12345'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _platformFeeCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Biaya Platform (Rp)'),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 14),
                Text('Cara Ambil', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ['dine_in', 'takeaway', 'self_delivery', if (_isPlatformChannel) 'platform_delivery']
                      .map((m) => ChoiceChip(
                            label: Text(labelFulfillment(m)),
                            selected: _fulfillment == m,
                            onSelected: (_) => setState(() => _fulfillment = m),
                          ))
                      .toList(),
                ),
                if (_fulfillment == 'dine_in' && _mejas.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int?>(
                    initialValue: _selectedMejaId,
                    decoration: const InputDecoration(labelText: 'Pilih Meja (Opsional)'),
                    items: _mejas
                        .map((m) => DropdownMenuItem<int?>(value: m.mejaId, child: Text('${m.nomorMeja} (${m.kapasitas} kursi)')))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedMejaId = v),
                  ),
                ],
                if (_fulfillment == 'self_delivery') ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: _alamatCtrl,
                    decoration: const InputDecoration(labelText: 'Alamat Pengantaran'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _noHpPenerimaCtrl,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(labelText: 'No HP Penerima'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _biayaAntarCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Biaya Antar (Rp)'),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                Text('Pilih Menu', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                ..._menus.map((menu) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          title: Text(menu.namaMenu, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(
                            menu.varians.isNotEmpty
                                ? '${formatRupiah(menu.hargaDasar)} • ${menu.varians.length} varian'
                                : formatRupiah(menu.hargaDasar),
                          ),
                          trailing: FilledButton.tonalIcon(
                            key: Key('add_menu_${menu.menuId}'),
                            onPressed: () => _addMenuToCart(menu),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('Tambah'),
                          ),
                        ),
                      ),
                    )),
                if (_cart.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text('Ringkasan Item', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Card(
                    child: Column(
                      children: _cart.asMap().entries.map((entry) {
                        final idx = entry.key;
                        final item = entry.value;
                        return ListTile(
                          title: Text(item.menu.namaMenu),
                          subtitle: Text(
                            '${item.varian != null ? '${item.varian!.namaVarian} • ' : ''}${formatRupiah(item.unitPrice)}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () => setState(() {
                                  if (item.qty > 1) {
                                    item.qty--;
                                  } else {
                                    _cart.removeAt(idx);
                                  }
                                }),
                                icon: const Icon(Icons.remove_circle_outline),
                              ),
                              Text('${item.qty}', style: const TextStyle(fontWeight: FontWeight.w700)),
                              IconButton(
                                onPressed: () => setState(() => item.qty++),
                                icon: const Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _namaPelangganCtrl,
                        decoration: const InputDecoration(labelText: 'Nama Pelanggan (Opsional)'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _diskonCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Diskon (Rp)'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _catatanCtrl,
                  decoration: const InputDecoration(labelText: 'Catatan Pesanan (Opsional)'),
                ),
                const SizedBox(height: 24),
              ],
            ),
    );
  }
}
