import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';

class RegisterWarungScreen extends ConsumerStatefulWidget {
  const RegisterWarungScreen({super.key});

  @override
  ConsumerState<RegisterWarungScreen> createState() => _RegisterWarungScreenState();
}

class _RegisterWarungScreenState extends ConsumerState<RegisterWarungScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaWarungCtrl = TextEditingController();
  final _namaPemilikCtrl = TextEditingController();
  final _noHpCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();

  @override
  void dispose() {
    _namaWarungCtrl.dispose();
    _namaPemilikCtrl.dispose();
    _noHpCtrl.dispose();
    _alamatCtrl.dispose();
    _pinCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await ref.read(authProvider.notifier).registerWarung(
          namaWarung: _namaWarungCtrl.text.trim(),
          namaPemilik: _namaPemilikCtrl.text.trim(),
          noHp: _noHpCtrl.text.trim(),
          pin: _pinCtrl.text.trim(),
          alamat: _alamatCtrl.text.trim(),
        );
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ref.read(authProvider).error ?? 'Pendaftaran gagal.')),
      );
      return;
    }

    // Tawarkan atur jam buka & QRIS setelah daftar berhasil
    final goSetup = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Warung Berhasil Didaftarkan'),
        content: const Text('Ingin langsung mengatur Jam Buka Warung dan gambar QRIS sekarang?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Nanti Saja')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Atur Sekarang')),
        ],
      ),
    );
    if (!mounted) return;
    if (goSetup == true) {
      context.go('/warung/jam-buka');
    } else {
      context.go('/pesanan');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Warung Baru')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _namaWarungCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nama Warung',
                    hintText: 'Warung Makan Bu Sari',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama warung wajib diisi' : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _namaPemilikCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nama Pemilik',
                    hintText: 'Bu Sari',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama pemilik wajib diisi' : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _noHpCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Nomor HP Pemilik',
                    hintText: '081234567890',
                  ),
                  validator: (v) {
                    final digits = (v ?? '').replaceAll(RegExp(r'\D+'), '');
                    return digits.length < 9 ? 'Nomor HP minimal 9 angka' : null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _alamatCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Alamat Warung (Opsional)',
                    hintText: 'Jl. Merdeka No. 12',
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _pinCtrl,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Buat PIN 6 Angka',
                    hintText: '123456',
                  ),
                  validator: (v) => (v ?? '').length != 6 ? 'PIN wajib 6 angka' : null,
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: auth.isLoading ? null : _submit,
                  child: auth.isLoading
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Daftar & Masuk'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
