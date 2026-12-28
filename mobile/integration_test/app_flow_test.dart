import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:dhahariyen_pos/app.dart';
import 'package:dhahariyen_pos/core/models/models.dart';
import 'package:dhahariyen_pos/core/network/dhahariyen_api_client.dart';
import 'package:dhahariyen_pos/core/notifications/order_notifier.dart';
import 'package:dhahariyen_pos/core/providers.dart';
import 'package:dhahariyen_pos/core/storage/offline_queue_db.dart';
import 'package:dhahariyen_pos/core/storage/secure_storage_service.dart';

class _InMemoryStorage extends LocalStorageService {
  String? _token;

  @override
  Future<String?> readToken() async => _token;

  @override
  Future<void> writeToken(String token) async => _token = token;

  @override
  Future<void> deleteToken() async => _token = null;
}

class _NoopNotifier implements OrderNotifier {
  @override
  Future<void> initialize() async {}

  @override
  Future<void> notifyNewOrder({required String nomorOrder, required String summary}) async {}
}

class _FakeBackendApi extends DhahariyenApiClient {
  _FakeBackendApi(LocalStorageService storage) : super(storage: storage);

  OrderModel _order = OrderModel(
    orderId: 101,
    nomorOrder: 'WRG-101',
    clientOrderUuid: 'test-uuid-101',
    orderChannel: 'qr_meja',
    fulfillmentMethod: 'dine_in',
    orderStatus: 'pending',
    waktuPesan: DateTime.now(),
    grossAmount: 22000,
    payoutAmount: 22000,
    items: const [
      OrderItemModel(
        orderItemId: 1,
        orderId: 101,
        menuId: 1,
        qty: 1,
        hargaSatuan: 22000,
        subtotal: 22000,
        menu: MenuItemModel(menuId: 1, kategoriId: 1, namaMenu: 'Nasi Goreng Spesial', hargaDasar: 22000),
      ),
    ],
  );

  @override
  Future<({String token, UserModel user, WarungModel? warung})> login({
    required String noHp,
    required String pin,
  }) async {
    return (
      token: 'fake-token',
      user: const UserModel(
        userId: 1,
        nama: 'Bu Sari',
        username: '081234567890',
        role: 'owner',
        noHp: '081234567890',
      ),
      warung: const WarungModel(
        id: 1,
        namaWarung: 'Warung Makan Bu Sari',
        namaPemilik: 'Bu Sari',
        noHp: '081234567890',
      ),
    );
  }

  @override
  Future<KasirShiftModel?> getCurrentShift() async => null;

  @override
  Future<({List<OrderModel> orders, String? serverTime})> getOrders({
    String? status,
    String? channel,
    String? tanggal,
    String? since,
  }) async {
    return (orders: [_order], serverTime: DateTime.now().toIso8601String());
  }

  @override
  Future<OrderModel> transitionOrder(int orderId, String nextStatus) async {
    _order = _order.copyWith(orderStatus: nextStatus);
    return _order;
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Alur end-to-end: login, terima pesanan, mulai masak, dan tandai siap', (tester) async {
    final storage = _InMemoryStorage();
    final db = OfflineQueueDb(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          localStorageProvider.overrideWithValue(storage),
          offlineQueueDbProvider.overrideWithValue(db),
          apiClientProvider.overrideWithValue(_FakeBackendApi(storage)),
          orderNotifierProvider.overrideWithValue(_NoopNotifier()),
        ],
        child: const DhahariyenApp(),
      ),
    );

    await tester.pumpAndSettle();

    // 1. Login sebagai owner
    await tester.enterText(find.byKey(const Key('login_no_hp')), '081234567890');
    await tester.enterText(find.byKey(const Key('login_pin')), '123456');
    await tester.tap(find.byKey(const Key('login_submit')));
    await tester.pumpAndSettle();

    // 2. Pesanan WRG-101 tampil dengan tombol Terima Pesanan
    expect(find.text('WRG-101'), findsOneWidget);
    expect(find.text('Terima Pesanan'), findsOneWidget);

    await tester.tap(find.text('Terima Pesanan'));
    await tester.pumpAndSettle();

    // 3. Lanjut Mulai Masak -> Tandai Siap
    expect(find.text('Mulai Masak'), findsOneWidget);
    await tester.tap(find.text('Mulai Masak'));
    await tester.pumpAndSettle();

    expect(find.text('Tandai Siap'), findsOneWidget);
    await tester.tap(find.text('Tandai Siap'));
    await tester.pumpAndSettle();

    expect(find.text('Selesaikan'), findsOneWidget);
  });
}
