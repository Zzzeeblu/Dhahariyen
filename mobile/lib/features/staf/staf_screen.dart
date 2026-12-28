import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/models.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/common_widgets.dart';

class StafScreen extends ConsumerStatefulWidget {
  const StafScreen({super.key});

  @override
  ConsumerState<StafScreen> createState() => _StafScreenState();
}

class _StafScreenState extends ConsumerState<StafScreen> {
  List<UserModel> _users = [];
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
      final list = await ref.read(apiClientProvider).getUsers();
      if (mounted) setState(() { _users = list; _loading = false; });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _addStafDialog() async {
    final namaCtrl = TextEditingController();
    final hpCtrl = TextEditingController();
    final pinCtrl = TextEditingController();
    var role = 'kasir';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          title: const Text('Tambah Staf Baru'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: namaCtrl, decoration: const InputDecoration(labelText: 'Nama Lengkap')),
                const SizedBox(height: 10),
                TextField(
                  controller: hpCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Nomor HP'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: role,
                  decoration: const InputDecoration(labelText: 'Peran (Role)'),
                  items: const [
                    DropdownMenuItem(value: 'kasir', child: Text('Kasir')),
                    DropdownMenuItem(value: 'dapur', child: Text('Dapur')),
                    DropdownMenuItem(value: 'kurir', child: Text('Kurir')),
                    DropdownMenuItem(value: 'owner', child: Text('Pemilik (Owner)')),
                  ],
                  onChanged: (v) => setS(() => role = v ?? 'kasir'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: pinCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
                  decoration: const InputDecoration(labelText: 'PIN 6 Angka'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
            FilledButton(
              onPressed: () async {
                if (namaCtrl.text.trim().isEmpty || pinCtrl.text.length != 6) return;
                try {
                  await ref.read(apiClientProvider).createUser({
                    'nama': namaCtrl.text.trim(),
                    'no_hp': hpCtrl.text.trim(),
                    'role': role,
                    'pin': pinCtrl.text,
                  });
                  if (ctx.mounted) Navigator.pop(ctx);
                  _load();
                } catch (e) {
                  if (ctx.mounted) {
                    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    namaCtrl.dispose();
    hpCtrl.dispose();
    pinCtrl.dispose();
  }

  Future<void> _resetPin(UserModel user) async {
    final pinCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Ganti PIN — ${user.nama}'),
        content: TextField(
          controller: pinCtrl,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
          decoration: const InputDecoration(labelText: 'PIN Baru (6 Angka)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              if (pinCtrl.text.length != 6) return;
              await ref.read(apiClientProvider).resetUserPin(user.userId, pinCtrl.text);
              if (ctx.mounted) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text('PIN berhasil diperbarui.')));
              }
            },
            child: const Text('Simpan PIN'),
          ),
        ],
      ),
    );
    pinCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final meId = ref.watch(authProvider).user?.userId;

    return Scaffold(
      appBar: AppBar(title: const Text('Kasir & Staf')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addStafDialog,
        icon: const Icon(Icons.person_add_outlined),
        label: const Text('Tambah Staf'),
      ),
      body: _loading
          ? const SkeletonList()
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                    itemCount: _users.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final u = _users[i];
                      final isSelf = u.userId == meId;
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(u.nama, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                                      Text('${labelRole(u.role)} • ${u.noHp}'),
                                    ],
                                  ),
                                  BadgePill(
                                    label: u.isActive ? 'Aktif' : 'Nonaktif',
                                    backgroundColor: u.isActive ? AppColors.statusReadyBg : AppColors.statusPendingBg,
                                    foregroundColor: u.isActive ? AppColors.statusReadyText : AppColors.statusPendingText,
                                  ),
                                ],
                              ),
                              if (!isSelf) ...[
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: () => _resetPin(u),
                                        icon: const Icon(Icons.lock_reset, size: 18),
                                        label: const Text('Ganti PIN'),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: FilledButton.tonal(
                                        onPressed: () async {
                                          await ref.read(apiClientProvider).toggleUserActive(u.userId, !u.isActive);
                                          _load();
                                        },
                                        child: Text(u.isActive ? 'Nonaktifkan' : 'Aktifkan'),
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
