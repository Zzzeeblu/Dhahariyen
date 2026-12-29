import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({super.key});

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> {
  List<KategoriModel> _kategoris = [];
  List<MenuItemModel> _menus = [];
  int? _selectedKategoriId;
  String _search = '';
  bool _loading = true;
  String? _error;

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
      final api = ref.read(apiClientProvider);
      final res = await Future.wait([api.getKategori(), api.getMenus()]);
      if (!mounted) return;
      setState(() {
        _kategoris = res[0] as List<KategoriModel>;
        _menus = res[1] as List<MenuItemModel>;
        _loading = false;
      });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _toggleTersedia(MenuItemModel menu, bool nextVal) async {
    final idx = _menus.indexWhere((m) => m.menuId == menu.menuId);
    if (idx == -1) return;
    final prev = _menus[idx];
    setState(() => _menus = List.of(_menus)..[idx] = prev.copyWith(isTersedia: nextVal));

    try {
      await ref.read(apiClientProvider).toggleMenuTersedia(menu.menuId, nextVal);
    } catch (e) {
      if (!mounted) return;
      setState(() => _menus = List.of(_menus)..[idx] = prev);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _showKategoriDialog() async {
    final ctrl = TextEditingController();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Kelola Kategori Menu', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            ..._kategoris.map((k) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(k.namaKategori),
                  subtitle: Text('${k.menuItemsCount} menu'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      try {
                        await ref.read(apiClientProvider).deleteKategori(k.kategoriId);
                        if (ctx.mounted) Navigator.pop(ctx);
                        _load();
                      } catch (e) {
                        if (ctx.mounted) {
                          ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(e.toString())));
                        }
                      }
                    },
                  ),
                )),
            const Divider(),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: ctrl,
                    decoration: const InputDecoration(labelText: 'Nama kategori baru'),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () async {
                    if (ctrl.text.trim().isEmpty) return;
                    await ref.read(apiClientProvider).createKategori(ctrl.text.trim());
                    if (ctx.mounted) Navigator.pop(ctx);
                    _load();
                  },
                  child: const Text('Tambah'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    ctrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isOwner = ref.watch(authProvider).user?.role == 'owner';
    final cs = Theme.of(context).colorScheme;

    final filtered = _menus.where((m) {
      if (_selectedKategoriId != null && m.kategoriId != _selectedKategoriId) return false;
      if (_search.isNotEmpty && !m.namaMenu.toLowerCase().contains(_search.toLowerCase())) return false;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Warung'),
        actions: [
          if (isOwner) ...[
            IconButton(
              tooltip: 'Kategori',
              onPressed: _showKategoriDialog,
              icon: const Icon(Icons.category_outlined),
            ),
            IconButton(
              tooltip: 'Bahan Baku',
              onPressed: () => context.push('/bahan'),
              icon: const Icon(Icons.inventory_2_outlined),
            ),
            IconButton(
              tooltip: 'Rekomendasi',
              onPressed: () => context.push('/analitik/rekomendasi'),
              icon: const Icon(Icons.auto_awesome_outlined),
            ),
          ],
        ],
      ),
      floatingActionButton: isOwner
          ? FloatingActionButton.extended(
              onPressed: () async {
                await context.push('/menu/form');
                _load();
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Menu'),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'Cari nama makanan atau minuman...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    selected: _selectedKategoriId == null,
                    label: Text('Semua (${_menus.length})'),
                    onSelected: (_) => setState(() => _selectedKategoriId = null),
                  ),
                  const SizedBox(width: 8),
                  ..._kategoris.map((k) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          selected: _selectedKategoriId == k.kategoriId,
                          label: Text(k.namaKategori),
                          onSelected: (_) => setState(() => _selectedKategoriId = k.kategoriId),
                        ),
                      )),
                ],
              ),
            ),
            if (isOwner) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  ActionChip(
                    avatar: const Icon(Icons.category_outlined, size: 18),
                    label: const Text('Kategori'),
                    onPressed: _showKategoriDialog,
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.shopping_basket_outlined, size: 18),
                    label: const Text('Bahan Baku'),
                    onPressed: () => context.push('/bahan'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.recommend_outlined, size: 18),
                    label: const Text('Rekomendasi'),
                    onPressed: () => context.push('/analitik/rekomendasi'),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            if (_loading)
              const SizedBox(height: 360, child: SkeletonList())
            else if (_error != null)
              ErrorStateView(message: _error!, onRetry: _load)
            else if (filtered.isEmpty)
              const EmptyStateView(icon: Icons.restaurant_menu, title: 'Menu tidak ditemukan')
            else
              ...filtered.map((m) {
                final marginPersen = (m.hppEstimasi != null && m.hargaDasar > 0)
                    ? (((m.hargaDasar - m.hppEstimasi!) / m.hargaDasar) * 100)
                    : null;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: isOwner
                          ? () async {
                              await context.push('/menu/form', extra: m);
                              _load();
                            }
                          : null,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: cs.surfaceContainerLow,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: (m.gambarUrl != null && m.gambarUrl!.isNotEmpty)
                                  ? WarungImage(
                                      source: m.gambarUrl!,
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                      fallbackIcon: m.isBundling ? Icons.lunch_dining_outlined : Icons.restaurant_outlined,
                                    )
                                  : Icon(
                                      m.isBundling ? Icons.lunch_dining_outlined : Icons.restaurant_outlined,
                                      color: m.isTersedia ? cs.primary : cs.outline,
                                    ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          m.namaMenu,
                                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                                        ),
                                      ),
                                      if (m.isBundling)
                                        const BadgePill(label: 'Bundling'),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    formatRupiah(m.hargaDasar),
                                    style: TextStyle(
                                      color: m.isTersedia ? cs.primary : cs.outline,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                    ),
                                  ),
                                  if (isOwner && m.hppEstimasi != null)
                                    Text(
                                      'HPP ${formatRupiah(m.hppEstimasi)} • Margin ${marginPersen?.toStringAsFixed(0) ?? '-'}%',
                                      style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                                    ),
                                  if (m.varians.isNotEmpty)
                                    Text(
                                      '${m.varians.length} varian',
                                      style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                                    ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                Switch(
                                  value: m.isTersedia,
                                  onChanged: (v) => _toggleTersedia(m, v),
                                ),
                                Text(
                                  m.isTersedia ? 'Tersedia' : 'Habis',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: m.isTersedia ? cs.primary : AppColors.statusCancelledText,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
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
