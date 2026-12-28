import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/utils/formatters.dart';

class FormMenuScreen extends ConsumerStatefulWidget {
  const FormMenuScreen({super.key, this.existing});

  final MenuItemModel? existing;

  @override
  ConsumerState<FormMenuScreen> createState() => _FormMenuScreenState();
}

class _FormMenuScreenState extends ConsumerState<FormMenuScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _deskripsiCtrl = TextEditingController();
  final _hargaCtrl = TextEditingController();

  List<KategoriModel> _kategoris = [];
  List<BahanBakuModel> _bahans = [];
  List<MenuItemModel> _allMenus = [];
  int? _kategoriId;
  bool _isBundling = false;
  bool _isTersedia = true;
  String? _compressedImagePath;
  bool _saving = false;

  // Draft varian, resep, & bundling
  final List<({String nama, double tambahan, int? existingId})> _varians = [];
  final List<({int bahanId, String namaBahan, String satuan, double takaran, double hargaSatuan})> _resep = [];
  final List<({int componentMenuId, String namaMenu, int qty, double hpp})> _bundling = [];

  double get _estimatedHpp {
    if (_isBundling) {
      return _bundling.fold(0, (s, b) => s + (b.qty * b.hpp));
    }
    return _resep.fold(0, (s, r) => s + (r.takaran * r.hargaSatuan));
  }

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      _namaCtrl.text = e.namaMenu;
      _deskripsiCtrl.text = e.deskripsi ?? '';
      _hargaCtrl.text = e.hargaDasar.round().toString();
      _kategoriId = e.kategoriId;
      _isBundling = e.isBundling;
      _isTersedia = e.isTersedia;
      for (final v in e.varians) {
        _varians.add((nama: v.namaVarian, tambahan: v.tambahanHarga, existingId: v.varianId));
      }
      for (final r in e.resep) {
        _resep.add((
          bahanId: r.bahanId,
          namaBahan: r.bahan?.namaBahan ?? 'Bahan #${r.bahanId}',
          satuan: r.bahan?.satuanDasar ?? 'gram',
          takaran: r.takaranPorsi,
          hargaSatuan: r.bahan?.hargaPerSatuanDasar ?? 0,
        ));
      }
      for (final b in e.bundlingItems) {
        _bundling.add((
          componentMenuId: b.componentMenuId,
          namaMenu: b.componentMenu?.namaMenu ?? 'Menu #${b.componentMenuId}',
          qty: b.qty,
          hpp: b.componentMenu?.hppEstimasi ?? 0,
        ));
      }
    }
    _loadRefs();
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _deskripsiCtrl.dispose();
    _hargaCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadRefs() async {
    try {
      final api = ref.read(apiClientProvider);
      final res = await Future.wait([api.getKategori(), api.getBahan(), api.getMenus()]);
      if (!mounted) return;
      setState(() {
        _kategoris = res[0] as List<KategoriModel>;
        _bahans = res[1] as List<BahanBakuModel>;
        _allMenus = res[2] as List<MenuItemModel>;
        _kategoriId ??= _kategoris.isNotEmpty ? _kategoris.first.kategoriId : null;
      });
    } catch (_) {}
  }

  Future<void> _pickAndCompressImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    if (kIsWeb) {
      setState(() => _compressedImagePath = picked.path);
      return;
    }

    final tmpDir = await getTemporaryDirectory();
    final targetPath = p.join(tmpDir.path, 'menu_${DateTime.now().millisecondsSinceEpoch}.jpg');
    var quality = 80;
    XFile? compressed;
    do {
      compressed = await FlutterImageCompress.compressAndGetFile(
        picked.path,
        targetPath,
        quality: quality,
        minWidth: 1024,
        minHeight: 1024,
      );
      quality -= 15;
    } while (compressed != null && await compressed.length() > 500 * 1024 && quality >= 20);

    if (mounted && compressed != null) {
      setState(() => _compressedImagePath = compressed!.path);
    }
  }

  Future<void> _addVarianDialog() async {
    final namaCtrl = TextEditingController();
    final hargaCtrl = TextEditingController(text: '0');
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Varian'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: namaCtrl, decoration: const InputDecoration(labelText: 'Nama Varian')),
            const SizedBox(height: 10),
            TextField(
              controller: hargaCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Tambahan Harga (Rp)'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              if (namaCtrl.text.trim().isEmpty) return;
              setState(() {
                _varians.add((
                  nama: namaCtrl.text.trim(),
                  tambahan: double.tryParse(hargaCtrl.text) ?? 0,
                  existingId: null,
                ));
              });
              Navigator.pop(ctx);
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
    namaCtrl.dispose();
    hargaCtrl.dispose();
  }

  Future<void> _addResepDialog() async {
    if (_bahans.isEmpty) return;
    var selected = _bahans.first;
    final takaranCtrl = TextEditingController(text: '50');
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          title: const Text('Tambah Bahan ke Resep'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<BahanBakuModel>(
                initialValue: selected,
                items: _bahans
                    .map((b) => DropdownMenuItem(value: b, child: Text('${b.namaBahan} (${b.satuanDasar})')))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setS(() => selected = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: takaranCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(labelText: 'Takaran Porsi (${selected.satuanDasar})'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
            FilledButton(
              onPressed: () {
                final t = double.tryParse(takaranCtrl.text) ?? 0;
                if (t <= 0) return;
                setState(() {
                  _resep.add((
                    bahanId: selected.bahanId,
                    namaBahan: selected.namaBahan,
                    satuan: selected.satuanDasar,
                    takaran: t,
                    hargaSatuan: selected.hargaPerSatuanDasar,
                  ));
                });
                Navigator.pop(ctx);
              },
              child: const Text('Tambah'),
            ),
          ],
        ),
      ),
    );
    takaranCtrl.dispose();
  }

  Future<void> _addBundlingDialog() async {
    final candidates = _allMenus.where((m) => !m.isBundling && m.menuId != widget.existing?.menuId).toList();
    if (candidates.isEmpty) return;
    var selected = candidates.first;
    final qtyCtrl = TextEditingController(text: '1');
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          title: const Text('Tambah Komponen Paket'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<MenuItemModel>(
                initialValue: selected,
                items: candidates.map((m) => DropdownMenuItem(value: m, child: Text(m.namaMenu))).toList(),
                onChanged: (v) {
                  if (v != null) setS(() => selected = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: qtyCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Jumlah (qty)'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
            FilledButton(
              onPressed: () {
                final q = int.tryParse(qtyCtrl.text) ?? 1;
                if (q < 1) return;
                setState(() {
                  _bundling.add((
                    componentMenuId: selected.menuId,
                    namaMenu: selected.namaMenu,
                    qty: q,
                    hpp: selected.hppEstimasi ?? 0,
                  ));
                });
                Navigator.pop(ctx);
              },
              child: const Text('Tambah'),
            ),
          ],
        ),
      ),
    );
    qtyCtrl.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() || _kategoriId == null) return;
    setState(() => _saving = true);
    try {
      final api = ref.read(apiClientProvider);
      final payload = {
        'kategori_id': _kategoriId,
        'nama_menu': _namaCtrl.text.trim(),
        'deskripsi': _deskripsiCtrl.text.trim(),
        'harga_dasar': double.parse(_hargaCtrl.text.trim()),
        'is_bundling': _isBundling,
        'is_tersedia': _isTersedia,
      };

      final saved = widget.existing == null
          ? await api.createMenu(payload, imagePath: _compressedImagePath)
          : await api.updateMenu(widget.existing!.menuId, payload);

      // Tambah varian baru
      for (final v in _varians.where((e) => e.existingId == null)) {
        await api.createVarian(saved.menuId, {
          'nama_varian': v.nama,
          'tambahan_harga': v.tambahan,
        });
      }

      if (_isBundling && _bundling.isNotEmpty) {
        await api.syncBundling(
          saved.menuId,
          _bundling.map((b) => {'component_menu_id': b.componentMenuId, 'qty': b.qty}).toList(),
        );
      } else if (!_isBundling && _resep.isNotEmpty) {
        await api.syncResep(
          saved.menuId,
          _resep.map((r) => {'bahan_id': r.bahanId, 'takaran_porsi': r.takaran}).toList(),
        );
      }

      if (!mounted) return;
      Navigator.pop(context, true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Menu & HPP berhasil disimpan.')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(widget.existing == null ? 'Tambah Menu' : 'Ubah Menu')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_kategoris.isNotEmpty)
              DropdownButtonFormField<int>(
                initialValue: _kategoriId,
                decoration: const InputDecoration(labelText: 'Kategori'),
                items: _kategoris
                    .map((k) => DropdownMenuItem(value: k.kategoriId, child: Text(k.namaKategori)))
                    .toList(),
                onChanged: (v) => setState(() => _kategoriId = v),
              ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _namaCtrl,
              decoration: const InputDecoration(labelText: 'Nama Menu'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _hargaCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Harga Jual Dasar (Rp)', prefixText: 'Rp '),
              validator: (v) => (double.tryParse(v ?? '') == null) ? 'Masukkan angka valid' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _deskripsiCtrl,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Deskripsi (Opsional)'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pickAndCompressImage,
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(_compressedImagePath == null ? 'Pilih Foto Menu (Kompres <500 KB)' : 'Foto terpilih'),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Menu Paket Bundling'),
              value: _isBundling,
              onChanged: (v) => setState(() => _isBundling = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Menu Tersedia'),
              value: _isTersedia,
              onChanged: (v) => setState(() => _isTersedia = v),
            ),
            const SizedBox(height: 8),
            Card(
              color: cs.surfaceContainerLow,
              child: ListTile(
                title: const Text('Estimasi HPP Otomatis'),
                trailing: Text(
                  formatRupiah(_estimatedHpp),
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: cs.primary),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Varian
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Varian Menu', style: TextStyle(fontWeight: FontWeight.w700)),
                TextButton.icon(onPressed: _addVarianDialog, icon: const Icon(Icons.add), label: const Text('Varian')),
              ],
            ),
            ..._varians.asMap().entries.map((e) => ListTile(
                  dense: true,
                  title: Text(e.value.nama),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('+${formatRupiah(e.value.tambahan)}'),
                      IconButton(
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: () => setState(() => _varians.removeAt(e.key)),
                      ),
                    ],
                  ),
                )),

            // Resep atau Bundling
            if (!_isBundling) ...[
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Resep Bahan Baku (untuk HPP)', style: TextStyle(fontWeight: FontWeight.w700)),
                  TextButton.icon(onPressed: _addResepDialog, icon: const Icon(Icons.add), label: const Text('Bahan')),
                ],
              ),
              ..._resep.asMap().entries.map((e) => ListTile(
                    dense: true,
                    title: Text(e.value.namaBahan),
                    subtitle: Text('${e.value.takaran} ${e.value.satuan}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () => setState(() => _resep.removeAt(e.key)),
                    ),
                  )),
            ] else ...[
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Komponen Paket Bundling', style: TextStyle(fontWeight: FontWeight.w700)),
                  TextButton.icon(onPressed: _addBundlingDialog, icon: const Icon(Icons.add), label: const Text('Komponen')),
                ],
              ),
              ..._bundling.asMap().entries.map((e) => ListTile(
                    dense: true,
                    title: Text('${e.value.qty}x ${e.value.namaMenu}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () => setState(() => _bundling.removeAt(e.key)),
                    ),
                  )),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Simpan Menu'),
            ),
          ],
        ),
      ),
    );
  }
}
