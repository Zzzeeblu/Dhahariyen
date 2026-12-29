import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/models/models.dart';
import 'core/providers.dart';
import 'core/theme/app_theme.dart';
import 'features/analitik/analitik_screens.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/register_warung_screen.dart';
import 'features/bahan/bahan_pemasok_screen.dart';
import 'features/dapur/antrean_dapur_screen.dart';
import 'features/laporan/laporan_screen.dart';
import 'features/meja/kelola_meja_screen.dart';
import 'features/menu/form_menu_screen.dart';
import 'features/menu/menu_screen.dart';
import 'features/pembayaran/shift_screen.dart';
import 'features/pengantaran/pengantaran_screen.dart';
import 'features/pesanan/detail_pesanan_screen.dart';
import 'features/pesanan/pesanan_screen.dart';
import 'features/pesanan/tambah_pesanan_screen.dart';
import 'features/printer/printer_screen.dart';
import 'features/staf/staf_screen.dart';
import 'features/warung/warung_screens.dart';

String homeRouteForRole(String role) {
  return switch (role) {
    'dapur' => '/dapur',
    'kurir' => '/pengantaran',
    _ => '/pesanan',
  };
}

class _RouterRefreshNotifier extends ChangeNotifier {
  void trigger() => notifyListeners();
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefreshNotifier();
  ref.listen<AuthState>(authProvider, (prev, next) {
    final authChanged = prev?.isInitialized != next.isInitialized ||
        prev?.user?.userId != next.user?.userId ||
        prev?.user?.role != next.user?.role;
    if (authChanged) {
      refresh.trigger();
    }
  });
  ref.onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation: '/login',
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      if (!auth.isInitialized) return null;
      final loc = state.matchedLocation;
      final isAuthPage = loc == '/login' || loc == '/register-warung';

      if (!auth.isAuthenticated) {
        return isAuthPage ? null : '/login';
      }

      final role = auth.user!.role;
      if (isAuthPage) {
        return homeRouteForRole(role);
      }

      // Pembatasan akses berdasarkan role
      if (role == 'dapur' && loc != '/dapur') {
        return '/dapur';
      }
      if (role == 'kurir' && loc != '/pengantaran') {
        return '/pengantaran';
      }
      if (role == 'kasir' &&
          (loc.startsWith('/laporan') ||
              loc.startsWith('/analitik') ||
              loc.startsWith('/bahan') ||
              loc.startsWith('/staf') ||
              loc.startsWith('/meja') ||
              loc.startsWith('/warung') ||
              loc == '/menu/form')) {
        return '/pesanan';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/register-warung', builder: (_, __) => const RegisterWarungScreen()),
      ShellRoute(
        builder: (context, state, child) => _MainShell(location: state.matchedLocation, child: child),
        routes: [
          GoRoute(path: '/pesanan', builder: (_, __) => const PesananScreen()),
          GoRoute(path: '/menu', builder: (_, __) => const MenuScreen()),
          GoRoute(path: '/laporan', builder: (_, __) => const LaporanScreen()),
          GoRoute(path: '/lainnya', builder: (_, __) => const LainnyaScreen()),
        ],
      ),
      GoRoute(path: '/pesanan/tambah', builder: (_, __) => const TambahPesananScreen()),
      GoRoute(
        path: '/pesanan/:id',
        builder: (_, state) => DetailPesananScreen(orderId: int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        path: '/menu/form',
        builder: (_, state) => FormMenuScreen(existing: state.extra as MenuItemModel?),
      ),
      GoRoute(path: '/dapur', builder: (_, __) => const AntreanDapurScreen()),
      GoRoute(path: '/pengantaran', builder: (_, __) => const PengantaranScreen()),
      GoRoute(path: '/shift', builder: (_, __) => const ShiftScreen()),
      GoRoute(path: '/printer', builder: (_, __) => const PrinterScreen()),
      GoRoute(path: '/meja', builder: (_, __) => const KelolaMejaScreen()),
      GoRoute(path: '/staf', builder: (_, __) => const StafScreen()),
      GoRoute(path: '/warung/jam-buka', builder: (_, __) => const JamBukaScreen()),
      GoRoute(path: '/warung/qris', builder: (_, __) => const PengaturanQrisPengantaranScreen()),
      GoRoute(path: '/bahan', builder: (_, __) => const BahanPemasokScreen()),
      GoRoute(path: '/analitik/perkiraan', builder: (_, __) => const PerkiraanMingguanScreen()),
      GoRoute(path: '/analitik/peringatan-margin', builder: (_, __) => const PeringatanMarginScreen()),
      GoRoute(path: '/analitik/rekomendasi', builder: (_, __) => const RekomendasiMenuScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class _MainShell extends ConsumerWidget {
  const _MainShell({required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(authProvider).user?.role ?? 'kasir';
    final isOwner = role == 'owner';

    final destinations = <({String route, String label, IconData icon, IconData selectedIcon})>[
      (route: '/pesanan', label: 'Pesanan', icon: Icons.receipt_long_outlined, selectedIcon: Icons.receipt_long),
      (route: '/menu', label: 'Menu', icon: Icons.restaurant_menu_outlined, selectedIcon: Icons.restaurant_menu),
      if (isOwner)
        (route: '/laporan', label: 'Laporan', icon: Icons.bar_chart_outlined, selectedIcon: Icons.bar_chart),
      (route: '/lainnya', label: 'Lainnya', icon: Icons.grid_view_outlined, selectedIcon: Icons.grid_view),
    ];

    var currentIndex = destinations.indexWhere((d) => location.startsWith(d.route));
    if (currentIndex < 0) currentIndex = 0;

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (idx) => context.go(destinations[idx].route),
        destinations: destinations
            .map((d) => NavigationDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.selectedIcon),
                  label: d.label,
                ))
            .toList(),
      ),
    );
  }
}

class DhahariyenApp extends ConsumerStatefulWidget {
  const DhahariyenApp({super.key});

  @override
  ConsumerState<DhahariyenApp> createState() => _DhahariyenAppState();
}

class _DhahariyenAppState extends ConsumerState<DhahariyenApp> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(authProvider.notifier).bootstrap();
      ref.read(orderNotifierProvider).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Dhahariyen',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      locale: const Locale('id', 'ID'),
      supportedLocales: const [Locale('id', 'ID'), Locale('en', 'US')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Jaga seluruh halaman & scroll tetap berada di atas tombol/bar navigasi bawah Android (edge-to-edge)
      builder: (context, child) => ColoredBox(
        color: Theme.of(context).colorScheme.surface,
        child: SafeArea(
          top: false,
          left: false,
          right: false,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      routerConfig: router,
    );
  }
}
