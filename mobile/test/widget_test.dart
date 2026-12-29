import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:dhahariyen_pos/app.dart';
import 'package:dhahariyen_pos/core/models/models.dart';
import 'package:dhahariyen_pos/core/network/api_error.dart';
import 'package:dhahariyen_pos/core/network/dhahariyen_api_client.dart';
import 'package:dhahariyen_pos/core/providers.dart';
import 'package:dhahariyen_pos/core/storage/offline_queue_db.dart';
import 'package:dhahariyen_pos/core/storage/secure_storage_service.dart';
import 'package:dhahariyen_pos/features/auth/login_screen.dart';
import 'package:dhahariyen_pos/features/bahan/bahan_pemasok_screen.dart';
import 'package:dhahariyen_pos/features/meja/kelola_meja_screen.dart';
import 'package:dhahariyen_pos/features/pembayaran/pembayaran_sheet.dart';
import 'package:dhahariyen_pos/features/pesanan/order_card.dart';
import 'package:dhahariyen_pos/features/pesanan/tambah_pesanan_screen.dart';

class _OfflineFailingApiClient extends DhahariyenApiClient {
  _OfflineFailingApiClient() : super(storage: LocalStorageService());

  @override
  Future<OrderModel> createOrder(Map<String, dynamic> payload) async {
    throw ApiException('Tidak dapat terhubung ke server.');
  }
}

class _FakeStorage extends LocalStorageService {
  _FakeStorage(this._url);
  final String _url;

  @override
  Future<String> getBaseUrl() async => _url;
}

class _FakeMejaApiClient extends DhahariyenApiClient {
  _FakeMejaApiClient(LocalStorageService storage) : super(storage: storage);

  @override
  Future<List<MejaModel>> getMeja() async => const [
        MejaModel(mejaId: 1, nomorMeja: 'Meja 01', kodeQr: 'MEJA-01', kapasitas: 4, statusMeja: 'tersedia'),
      ];

  @override
  Future<Map<String, dynamic>> getMejaQr(int mejaId) async => {
        'url': 'http://localhost:8000/m/MEJA-01',
      };
}

class _FakeBahanPemasokApiClient extends DhahariyenApiClient {
  _FakeBahanPemasokApiClient() : super(storage: LocalStorageService());

  @override
  Future<List<BahanBakuModel>> getBahan() async => const [];

  @override
  Future<List<PemasokModel>> getPemasok() async => const [];
}

void main() {
  testWidgets('OrderCard menampilkan nomor order, kanal, total Rupiah, dan aksi status', (tester) async {
    String? tappedStatus;
    final order = OrderModel(
      orderId: 1,
      nomorOrder: 'WRG-001',
      clientOrderUuid: 'uuid-1',
      orderChannel: 'qr_meja',
      fulfillmentMethod: 'dine_in',
      orderStatus: 'pending',
      waktuPesan: DateTime.utc(2026, 12, 17, 5, 30),
      grossAmount: 56000,
      payoutAmount: 56000,
      items: const [
        OrderItemModel(
          orderItemId: 1,
          orderId: 1,
          menuId: 1,
          qty: 2,
          hargaSatuan: 28000,
          subtotal: 56000,
          menu: MenuItemModel(
            menuId: 1,
            kategoriId: 1,
            namaMenu: 'Nasi Goreng Spesial',
            hargaDasar: 28000,
          ),
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OrderCard(
            order: order,
            onPrimaryAction: (next) => tappedStatus = next,
          ),
        ),
      ),
    );

    expect(find.text('WRG-001'), findsOneWidget);
    expect(find.text('QR Meja'), findsOneWidget);
    expect(find.text('Rp 56.000'), findsOneWidget);
    expect(find.text('Terima Pesanan'), findsOneWidget);

    await tester.tap(find.text('Terima Pesanan'));
    expect(tappedStatus, 'accepted');
  });

  testWidgets('PembayaranSheet menghitung kembalian secara akurat saat uang diterima diubah', (tester) async {
    expect(hitungKembalian(44000, 50000), 6000);
    expect(hitungKembalian(44000, 40000), -4000);

    const order = OrderModel(
      orderId: 2,
      nomorOrder: 'WRG-002',
      clientOrderUuid: 'uuid-2',
      orderChannel: 'kasir_pos',
      fulfillmentMethod: 'takeaway',
      orderStatus: 'accepted',
      grossAmount: 44000,
      payoutAmount: 44000,
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: PembayaranSheet(order: order, onCompleted: () {}),
          ),
        ),
      ),
    );

    // Masukkan uang diterima 50.000 -> kembalian harus Rp 6.000
    await tester.enterText(find.byKey(const Key('input_uang_diterima')), '50000');
    await tester.pumpAndSettle();

    expect(find.text('Rp 6.000'), findsOneWidget);

    // Masukkan uang kurang 40.000 -> tampil Kurang Rp 4.000
    await tester.enterText(find.byKey(const Key('input_uang_diterima')), '40000');
    await tester.pumpAndSettle();

    expect(find.text('Kurang Rp 4.000'), findsOneWidget);
  });

  testWidgets('TambahPesananScreen menyimpan pesanan ke antrean Drift SQLite saat offline', (tester) async {
    final db = OfflineQueueDb(NativeDatabase.memory());
    addTearDown(db.close);

    final menus = [
      const MenuItemModel(
        menuId: 10,
        kategoriId: 1,
        namaMenu: 'Ayam Geprek',
        hargaDasar: 19000,
        isTersedia: true,
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          offlineQueueDbProvider.overrideWithValue(db),
          apiClientProvider.overrideWithValue(_OfflineFailingApiClient()),
        ],
        child: MaterialApp(
          home: TambahPesananScreen(initialMenus: menus),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Tambah menu Ayam Geprek ke keranjang
    await tester.tap(find.byKey(const Key('add_menu_10')));
    await tester.pumpAndSettle();
    expect(find.text('Rp 19.000'), findsWidgets);

    // Simpan pesanan saat API gagal jaringan -> tersimpan di Drift offline queue
    await tester.tap(find.byKey(const Key('btn_kirim_pesanan')));
    await tester.pumpAndSettle();

    final queued = await db.getAllPending();
    expect(queued.length, 1);
    expect(queued.first.estimatedTotal, 19000);
    expect(queued.first.clientOrderUuid.isNotEmpty, isTrue);
  });

  testWidgets('KelolaMejaScreen menampilkan dialog QR tanpa crash LayoutBuilder dan memakai origin baseUrl', (tester) async {
    final storage = _FakeStorage('http://192.168.1.50:8000/api/v1');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          localStorageProvider.overrideWithValue(storage),
          apiClientProvider.overrideWithValue(_FakeMejaApiClient(storage)),
        ],
        child: const MaterialApp(home: KelolaMejaScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cetak QR'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('http://192.168.1.50:8000/m/MEJA-01'), findsOneWidget);
  });

  testWidgets('LoginScreen tidak menampilkan tombol server di kanan atas', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: LoginScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.dns_outlined), findsNothing);
    expect(find.byTooltip('Atur URL Server'), findsNothing);
  });

  testWidgets('PembayaranSheet memblokir verifikasi jika bukti kosong dan mengizinkan jika bukti ada', (tester) async {
    // 1. Tanpa bukti pembayaran -> tombol verifikasi dan simpan QRIS nonaktif
    final orderTanpaBukti = OrderModel(
      orderId: 4,
      nomorOrder: 'WRG-004',
      clientOrderUuid: 'uuid-4',
      orderChannel: 'qr_meja',
      fulfillmentMethod: 'dine_in',
      orderStatus: 'pending',
      grossAmount: 25000,
      payoutAmount: 25000,
      payments: [
        PaymentModel(
          paymentId: 40,
          orderId: 4,
          metodePembayaran: 'qris',
          jumlahTagihan: 25000,
          statusPembayaran: 'unpaid',
          klaimBayarAt: DateTime.utc(2026, 12, 27, 10, 0),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: PembayaranSheet(order: orderTanpaBukti, onCompleted: () {}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final verifyBtnDisabled = tester.widget<FilledButton>(find.byKey(const Key('btn_verify_qris')));
    final simpanBtnDisabled = tester.widget<FilledButton>(find.byKey(const Key('btn_simpan_bayar')));
    expect(verifyBtnDisabled.onPressed, isNull);
    expect(simpanBtnDisabled.onPressed, isNull);

    // 2. Dengan bukti pembayaran -> tombol cek bukti & verifikasi aktif
    const tinyPngDataUri =
        'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==';
    final orderDenganBukti = OrderModel(
      orderId: 5,
      nomorOrder: 'WRG-005',
      clientOrderUuid: 'uuid-5',
      orderChannel: 'qr_meja',
      fulfillmentMethod: 'self_delivery',
      orderStatus: 'pending',
      grossAmount: 25000,
      payoutAmount: 25000,
      payments: [
        PaymentModel(
          paymentId: 50,
          orderId: 5,
          metodePembayaran: 'qris',
          jumlahTagihan: 25000,
          statusPembayaran: 'unpaid',
          klaimBayarAt: DateTime.utc(2026, 12, 27, 10, 0),
          buktiPembayaranUrl: tinyPngDataUri,
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: PembayaranSheet(order: orderDenganBukti, onCompleted: () {}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('btn_cek_bukti_klaim')), findsOneWidget);
    expect(find.byKey(const Key('btn_upload_bukti_bayar')), findsOneWidget);
    final verifyBtnEnabled = tester.widget<FilledButton>(find.byKey(const Key('btn_verify_qris')));
    expect(verifyBtnEnabled.onPressed, isNotNull);
  });

  testWidgets('BahanPemasokScreen mengubah label dan dialog FAB dinamis saat berpindah tab', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          apiClientProvider.overrideWithValue(_FakeBahanPemasokApiClient()),
        ],
        child: const MaterialApp(home: BahanPemasokScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tambah Bahan'), findsOneWidget);
    expect(find.text('Tambah Pemasok'), findsNothing);

    await tester.tap(find.text('Pemasok'));
    await tester.pumpAndSettle();

    expect(find.text('Tambah Pemasok'), findsOneWidget);
    expect(find.text('Tambah Bahan'), findsNothing);

    await tester.tap(find.byKey(const Key('fab_bahan_pemasok')));
    await tester.pumpAndSettle();
    expect(find.text('Nama Pemasok'), findsOneWidget);
  });

  test('routerProvider tidak membuat ulang GoRouter saat setShift atau setWarung dipanggil', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final router1 = container.read(routerProvider);
    container.read(authProvider.notifier).setShift(null);
    container.read(authProvider.notifier).setShift(
          KasirShiftModel(
            shiftId: 7,
            userId: 1,
            waktuBuka: DateTime.utc(2026, 12, 29, 3, 0),
            kasAwal: 100000,
            statusShift: 'open',
          ),
        );
    final router2 = container.read(routerProvider);

    expect(identical(router1, router2), isTrue);
  });

  testWidgets('PembayaranSheet menampilkan tombol Buka Shift Kasir saat tunai tanpa shift aktif', (tester) async {
    const order = OrderModel(
      orderId: 6,
      nomorOrder: 'WRG-006',
      clientOrderUuid: 'uuid-6',
      orderChannel: 'kasir_pos',
      fulfillmentMethod: 'dine_in',
      orderStatus: 'pending',
      grossAmount: 15000,
      payoutAmount: 15000,
    );

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Scaffold(
            body: PembayaranSheet(order: order, onCompleted: () {}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('btn_buka_shift_dari_bayar')), findsOneWidget);
    expect(tester.widget<FilledButton>(find.byKey(const Key('btn_simpan_bayar'))).onPressed, isNull);

    container.read(authProvider.notifier).setShift(
          KasirShiftModel(
            shiftId: 9,
            userId: 1,
            waktuBuka: DateTime.utc(2026, 12, 29, 3, 0),
            kasAwal: 200000,
            statusShift: 'open',
          ),
        );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('btn_buka_shift_dari_bayar')), findsNothing);
    expect(tester.widget<FilledButton>(find.byKey(const Key('btn_simpan_bayar'))).onPressed, isNotNull);
  });
}
