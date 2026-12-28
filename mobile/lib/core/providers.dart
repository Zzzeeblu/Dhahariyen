import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/models.dart';
import 'network/api_error.dart';
import 'network/dhahariyen_api_client.dart';
import 'notifications/order_notifier.dart';
import 'storage/offline_queue_db.dart';
import 'storage/secure_storage_service.dart';

final localStorageProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

final offlineQueueDbProvider = Provider<OfflineQueueDb>((ref) {
  final db = OfflineQueueDb();
  ref.onDispose(db.close);
  return db;
});

final apiClientProvider = Provider<DhahariyenApiClient>((ref) {
  return DhahariyenApiClient(storage: ref.watch(localStorageProvider));
});

final orderNotifierProvider = Provider<OrderNotifier>((ref) {
  return LocalOrderNotifier();
});

final pendingOfflineOrdersProvider = StreamProvider<List<PendingOrder>>((ref) {
  return ref.watch(offlineQueueDbProvider).watchAllPending().handleError((_) {});
});

class OfflineSyncService {
  OfflineSyncService({
    required this.db,
    required this.api,
  });

  final OfflineQueueDb db;
  final DhahariyenApiClient api;
  StreamSubscription<List<ConnectivityResult>>? _sub;
  bool _syncing = false;

  void startListening({void Function(int synced)? onSynced}) {
    _sub?.cancel();
    _sub = Connectivity().onConnectivityChanged.listen((results) async {
      final online = results.any((r) => r != ConnectivityResult.none);
      if (online) {
        final count = await syncAll();
        if (count > 0) onSynced?.call(count);
      }
    });
  }

  Future<int> syncAll() async {
    if (_syncing) return 0;
    _syncing = true;
    var synced = 0;
    try {
      final pending = await db.getAllPending();
      for (final item in pending) {
        try {
          final payload = Map<String, dynamic>.from(jsonDecode(item.payloadJson) as Map);
          await api.createOrder(payload);
          await db.removeByUuid(item.clientOrderUuid);
          synced++;
        } on ApiException catch (e) {
          await db.markError(item.clientOrderUuid, e.message);
          if (e.isNetworkError) break;
        } catch (e) {
          await db.markError(item.clientOrderUuid, e.toString());
        }
      }
    } finally {
      _syncing = false;
    }
    return synced;
  }

  void dispose() {
    _sub?.cancel();
  }
}

final offlineSyncServiceProvider = Provider<OfflineSyncService>((ref) {
  final svc = OfflineSyncService(
    db: ref.watch(offlineQueueDbProvider),
    api: ref.watch(apiClientProvider),
  );
  ref.onDispose(svc.dispose);
  return svc;
});

/// State autentikasi & profil warung global
class AuthState {
  const AuthState({
    this.isInitialized = false,
    this.isLoading = false,
    this.user,
    this.warung,
    this.activeShift,
    this.error,
  });

  final bool isInitialized;
  final bool isLoading;
  final UserModel? user;
  final WarungModel? warung;
  final KasirShiftModel? activeShift;
  final String? error;

  bool get isAuthenticated => user != null;

  AuthState copyWith({
    bool? isInitialized,
    bool? isLoading,
    UserModel? user,
    WarungModel? warung,
    KasirShiftModel? activeShift,
    String? error,
    bool clearUser = false,
    bool clearShift = false,
    bool clearError = false,
  }) {
    return AuthState(
      isInitialized: isInitialized ?? this.isInitialized,
      isLoading: isLoading ?? this.isLoading,
      user: clearUser ? null : (user ?? this.user),
      warung: clearUser ? null : (warung ?? this.warung),
      activeShift: (clearUser || clearShift) ? null : (activeShift ?? this.activeShift),
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._api, this._storage) : super(const AuthState());

  final DhahariyenApiClient _api;
  final LocalStorageService _storage;

  Future<void> bootstrap() async {
    final token = await _storage.readToken();
    if (token == null || token.isEmpty) {
      state = state.copyWith(isInitialized: true, clearUser: true);
      return;
    }
    try {
      final res = await _api.me();
      state = AuthState(
        isInitialized: true,
        user: res.user,
        warung: res.warung,
        activeShift: res.activeShift,
      );
    } catch (_) {
      await _storage.deleteToken();
      state = const AuthState(isInitialized: true);
    }
  }

  Future<bool> login(String noHp, String pin) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final res = await _api.login(noHp: noHp, pin: pin);
      await _storage.writeToken(res.token);
      KasirShiftModel? shift;
      if (res.user.role == 'owner' || res.user.role == 'kasir') {
        try {
          shift = await _api.getCurrentShift();
        } catch (_) {}
      }
      state = AuthState(
        isInitialized: true,
        isLoading: false,
        user: res.user,
        warung: res.warung,
        activeShift: shift,
      );
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> registerWarung({
    required String namaWarung,
    required String namaPemilik,
    required String noHp,
    required String pin,
    String? alamat,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final res = await _api.registerWarung(
        namaWarung: namaWarung,
        namaPemilik: namaPemilik,
        noHp: noHp,
        pin: pin,
        alamat: alamat,
      );
      await _storage.writeToken(res.token);
      state = AuthState(
        isInitialized: true,
        isLoading: false,
        user: res.user,
        warung: res.warung,
      );
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  void setWarung(WarungModel warung) {
    state = state.copyWith(warung: warung);
  }

  void setShift(KasirShiftModel? shift) {
    state = shift == null ? state.copyWith(clearShift: true) : state.copyWith(activeShift: shift);
  }

  Future<void> logout() async {
    try {
      await _api.logout();
    } catch (_) {}
    await _storage.deleteToken();
    state = const AuthState(isInitialized: true);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(apiClientProvider), ref.watch(localStorageProvider));
});
