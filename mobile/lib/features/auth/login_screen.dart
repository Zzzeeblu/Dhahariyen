import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/providers.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _noHpCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();
  bool _obscurePin = true;

  @override
  void dispose() {
    _noHpCtrl.dispose();
    _pinCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await ref.read(authProvider.notifier).login(
          _noHpCtrl.text.trim(),
          _pinCtrl.text.trim(),
        );
    if (!mounted) return;
    if (!ok) {
      final err = ref.read(authProvider).error ?? 'Gagal masuk.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  Future<void> _openLupaPinWa() async {
    final ownerPhone = ref.read(authProvider).warung?.noHp ?? '081234567890';
    final normalized = ownerPhone.startsWith('0') ? '62${ownerPhone.substring(1)}' : ownerPhone;
    final uri = Uri.parse(
      'https://wa.me/$normalized?text=${Uri.encodeComponent('Halo Pemilik Dhahariyen, saya lupa PIN login staf. Mohon bantu reset PIN saya.')}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 12),
                Center(
                  child: Image.asset(
                    'assets/images/logo_dhahariyen.png',
                    width: 96,
                    height: 96,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Masuk Dhahariyen',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(
                  'Masukkan nomor HP dan PIN 6 angka akun penjual Anda',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 28),
                TextFormField(
                  key: const Key('login_no_hp'),
                  controller: _noHpCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Nomor HP',
                    hintText: '081234567890',
                    prefixIcon: Icon(Icons.phone_android_outlined),
                  ),
                  validator: (v) {
                    final digits = (v ?? '').replaceAll(RegExp(r'\D+'), '');
                    if (digits.length < 9) return 'Masukkan nomor HP yang valid';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const Key('login_pin'),
                  controller: _pinCtrl,
                  obscureText: _obscurePin,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: InputDecoration(
                    labelText: 'PIN 6 Angka',
                    hintText: '••••••',
                    prefixIcon: const Icon(Icons.pin_outlined),
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => _obscurePin = !_obscurePin),
                      icon: Icon(_obscurePin ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                    ),
                  ),
                  validator: (v) {
                    if ((v ?? '').length != 6) return 'PIN harus terdiri dari 6 angka';
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _openLupaPinWa,
                    icon: const Icon(Icons.chat_outlined, size: 18),
                    label: const Text('Lupa PIN? Hubungi Pemilik'),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  key: const Key('login_submit'),
                  onPressed: auth.isLoading ? null : _submit,
                  child: auth.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Masuk'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: auth.isLoading ? null : () => context.push('/register-warung'),
                  child: const Text('Daftar Warung Baru'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
