import 'package:dio/dio.dart';

import '../models/models.dart';
import '../storage/secure_storage_service.dart';
import 'api_error.dart';

/// Typed API client sesuai kontrak docs/openapi.yaml (/api/v1).
class DhahariyenApiClient {
  DhahariyenApiClient({
    required LocalStorageService storage,
    Dio? dio,
  })  : _storage = storage,
        _dio = dio ?? Dio() {
    _dio.options
      ..connectTimeout = const Duration(seconds: 10)
      ..receiveTimeout = const Duration(seconds: 15)
      ..headers = {'Accept': 'application/json'};

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (!options.path.startsWith('http')) {
            options.baseUrl = await _storage.getBaseUrl();
          }
          final token = await _storage.readToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }

  final LocalStorageService _storage;
  final Dio _dio;

  Future<T> _guard<T>(Future<Response<dynamic>> Function() call, T Function(dynamic data) parse) async {
    try {
      final res = await call();
      return parse(res.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  // ===== AUTH =====
  Future<({String token, UserModel user, WarungModel? warung})> registerWarung({
    required String namaWarung,
    required String namaPemilik,
    required String noHp,
    required String pin,
    String? alamat,
  }) =>
      _guard(
        () => _dio.post('/auth/register-warung', data: {
          'nama_warung': namaWarung,
          'nama_pemilik': namaPemilik,
          'no_hp': noHp,
          'pin': pin,
          if (alamat != null && alamat.isNotEmpty) 'alamat': alamat,
        }),
        (d) => (
          token: d['token'] as String,
          user: UserModel.fromJson(d['user'] as Map<String, dynamic>),
          warung: d['warung'] != null ? WarungModel.fromJson(d['warung'] as Map<String, dynamic>) : null,
        ),
      );

  Future<({String token, UserModel user, WarungModel? warung})> login({
    required String noHp,
    required String pin,
  }) =>
      _guard(
        () => _dio.post('/auth/login', data: {'no_hp': noHp, 'pin': pin}),
        (d) => (
          token: d['token'] as String,
          user: UserModel.fromJson(d['user'] as Map<String, dynamic>),
          warung: d['warung'] != null ? WarungModel.fromJson(d['warung'] as Map<String, dynamic>) : null,
        ),
      );

  Future<void> logout() => _guard(() => _dio.post('/auth/logout'), (_) {});

  Future<({UserModel user, WarungModel? warung, KasirShiftModel? activeShift})> me() => _guard(
        () => _dio.get('/me'),
        (d) => (
          user: UserModel.fromJson(d['user'] as Map<String, dynamic>),
          warung: d['warung'] != null ? WarungModel.fromJson(d['warung'] as Map<String, dynamic>) : null,
          activeShift: d['active_shift'] != null
              ? KasirShiftModel.fromJson(d['active_shift'] as Map<String, dynamic>)
              : null,
        ),
      );

  // ===== WARUNG =====
  Future<WarungModel> getWarung() => _guard(
        () => _dio.get('/warung'),
        (d) => WarungModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<WarungModel> updateWarung(Map<String, dynamic> payload) => _guard(
        () => _dio.put('/warung', data: payload),
        (d) => WarungModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<WarungModel> updateWarungStatus(bool isOpen) => _guard(
        () => _dio.put('/warung/status', data: {'is_open': isOpen}),
        (d) => WarungModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<List<JamOperasionalModel>> getJamOperasional() => _guard(
        () => _dio.get('/warung/jam-operasional'),
        (d) => (d['data'] as List).map((e) => JamOperasionalModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<List<JamOperasionalModel>> updateJamOperasional(List<Map<String, dynamic>> jadwal) => _guard(
        () => _dio.put('/warung/jam-operasional', data: {'jadwal': jadwal}),
        (d) => (d['data'] as List).map((e) => JamOperasionalModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<WarungModel> uploadQrisImage(String filePath, {String type = 'utama'}) async {
    final form = FormData.fromMap({
      'qris_image': await MultipartFile.fromFile(filePath),
      'type': type,
    });
    return _guard(
      () => _dio.post('/warung/qris-image', data: form),
      (d) => WarungModel.fromJson(d['data'] as Map<String, dynamic>),
    );
  }

  // ===== STAF =====
  Future<List<UserModel>> getUsers() => _guard(
        () => _dio.get('/users'),
        (d) => (d['data'] as List).map((e) => UserModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<UserModel> createUser(Map<String, dynamic> payload) => _guard(
        () => _dio.post('/users', data: payload),
        (d) => UserModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<UserModel> updateUser(int userId, Map<String, dynamic> payload) => _guard(
        () => _dio.put('/users/$userId', data: payload),
        (d) => UserModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<void> resetUserPin(int userId, String pin) =>
      _guard(() => _dio.post('/users/$userId/reset-pin', data: {'pin': pin}), (_) {});

  Future<UserModel> toggleUserActive(int userId, bool isActive) => _guard(
        () => _dio.patch('/users/$userId/active', data: {'is_active': isActive}),
        (d) => UserModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  // ===== KATEGORI & MENU =====
  Future<List<KategoriModel>> getKategori() => _guard(
        () => _dio.get('/kategori'),
        (d) => (d['data'] as List).map((e) => KategoriModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<KategoriModel> createKategori(String nama, {String? deskripsi}) => _guard(
        () => _dio.post('/kategori', data: {'nama_kategori': nama, 'deskripsi': deskripsi}),
        (d) => KategoriModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<void> deleteKategori(int id) => _guard(() => _dio.delete('/kategori/$id'), (_) {});

  Future<List<MenuItemModel>> getMenus({int? kategoriId, String? search}) => _guard(
        () => _dio.get('/menu', queryParameters: {
          if (kategoriId != null) 'kategori_id': kategoriId,
          if (search != null && search.isNotEmpty) 'search': search,
        }),
        (d) => (d['data'] as List).map((e) => MenuItemModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<MenuItemModel> createMenu(Map<String, dynamic> payload, {String? imagePath}) async {
    if (imagePath != null) {
      final map = <String, dynamic>{
        for (final e in payload.entries) e.key: e.value is bool ? (e.value ? 1 : 0) : e.value,
      };
      map['gambar'] = await MultipartFile.fromFile(imagePath);
      return _guard(
        () => _dio.post('/menu', data: FormData.fromMap(map)),
        (d) => MenuItemModel.fromJson(d['data'] as Map<String, dynamic>),
      );
    }
    return _guard(
      () => _dio.post('/menu', data: payload),
      (d) => MenuItemModel.fromJson(d['data'] as Map<String, dynamic>),
    );
  }

  Future<MenuItemModel> updateMenu(int menuId, Map<String, dynamic> payload) => _guard(
        () => _dio.put('/menu/$menuId', data: payload),
        (d) => MenuItemModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<MenuItemModel> toggleMenuTersedia(int menuId, bool isTersedia) => _guard(
        () => _dio.patch('/menu/$menuId/tersedia', data: {'is_tersedia': isTersedia}),
        (d) => MenuItemModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<MenuVarianModel> createVarian(int menuId, Map<String, dynamic> payload) => _guard(
        () => _dio.post('/menu/$menuId/varian', data: payload),
        (d) => MenuVarianModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<void> deleteVarian(int menuId, int varianId) =>
      _guard(() => _dio.delete('/menu/$menuId/varian/$varianId'), (_) {});

  Future<MenuItemModel> syncResep(int menuId, List<Map<String, dynamic>> items) => _guard(
        () => _dio.put('/menu/$menuId/resep', data: {'items': items}),
        (d) => MenuItemModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<MenuItemModel> syncBundling(int menuId, List<Map<String, dynamic>> items) => _guard(
        () => _dio.put('/menu/$menuId/bundling', data: {'items': items}),
        (d) => MenuItemModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  // ===== BAHAN & PEMASOK =====
  Future<List<BahanBakuModel>> getBahan() => _guard(
        () => _dio.get('/bahan'),
        (d) => (d['data'] as List).map((e) => BahanBakuModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<BahanBakuModel> createBahan(Map<String, dynamic> payload) => _guard(
        () => _dio.post('/bahan', data: payload),
        (d) => BahanBakuModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<({RiwayatHargaModel riwayat, BahanBakuModel bahan, List<PeringatanMarginModel> alerts})> recordHargaBahan(
    int bahanId,
    Map<String, dynamic> payload,
  ) =>
      _guard(
        () => _dio.post('/bahan/$bahanId/harga', data: payload),
        (d) => (
          riwayat: RiwayatHargaModel.fromJson(d['data'] as Map<String, dynamic>),
          bahan: BahanBakuModel.fromJson(d['bahan'] as Map<String, dynamic>),
          alerts: (d['alerts_created'] as List? ?? [])
              .map((e) => PeringatanMarginModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );

  Future<List<RiwayatHargaModel>> getRiwayatHargaBahan(int bahanId) => _guard(
        () => _dio.get('/bahan/$bahanId/riwayat-harga'),
        (d) => (d['data'] as List).map((e) => RiwayatHargaModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<List<PemasokModel>> getPemasok() => _guard(
        () => _dio.get('/pemasok'),
        (d) => (d['data'] as List).map((e) => PemasokModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<PemasokModel> createPemasok(Map<String, dynamic> payload) => _guard(
        () => _dio.post('/pemasok', data: payload),
        (d) => PemasokModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  // ===== MEJA =====
  Future<List<MejaModel>> getMeja() => _guard(
        () => _dio.get('/meja'),
        (d) => (d['data'] as List).map((e) => MejaModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<MejaModel> createMeja(Map<String, dynamic> payload) => _guard(
        () => _dio.post('/meja', data: payload),
        (d) => MejaModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<MejaModel> updateMeja(int mejaId, Map<String, dynamic> payload) => _guard(
        () => _dio.put('/meja/$mejaId', data: payload),
        (d) => MejaModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<Map<String, dynamic>> getMejaQr(int mejaId) => _guard(
        () => _dio.get('/meja/$mejaId/qr'),
        (d) => Map<String, dynamic>.from(d['data'] as Map),
      );

  // ===== PESANAN =====
  Future<({List<OrderModel> orders, String? serverTime})> getOrders({
    String? status,
    String? channel,
    String? tanggal,
    String? since,
  }) =>
      _guard(
        () => _dio.get('/orders', queryParameters: {
          if (status != null && status.isNotEmpty) 'status': status,
          if (channel != null && channel.isNotEmpty) 'channel': channel,
          if (tanggal != null && tanggal.isNotEmpty) 'tanggal': tanggal,
          if (since != null && since.isNotEmpty) 'since': since,
        }),
        (d) => (
          orders: (d['data'] as List).map((e) => OrderModel.fromJson(e as Map<String, dynamic>)).toList(),
          serverTime: d['server_time']?.toString(),
        ),
      );

  Future<OrderModel> getOrderDetail(int orderId) => _guard(
        () => _dio.get('/orders/$orderId'),
        (d) => OrderModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<OrderModel> createOrder(Map<String, dynamic> payload) => _guard(
        () => _dio.post('/orders', data: payload),
        (d) => OrderModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<OrderModel> transitionOrder(int orderId, String nextStatus) => _guard(
        () => _dio.post('/orders/$orderId/transisi', data: {'order_status': nextStatus}),
        (d) => OrderModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<OrderModel> cancelOrder(int orderId, String alasan) => _guard(
        () => _dio.post('/orders/$orderId/cancel', data: {'alasan': alasan}),
        (d) => OrderModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  // ===== PEMBAYARAN =====
  Future<PaymentModel> createPayment(int orderId, Map<String, dynamic> payload) => _guard(
        () => _dio.post('/orders/$orderId/payments', data: payload),
        (d) => PaymentModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<PaymentModel> verifyPayment(int paymentId, {String? referensi, String? buktiPembayaranDataUrl}) => _guard(
        () => _dio.post('/payments/$paymentId/verify', data: {
          if (referensi != null && referensi.isNotEmpty) 'referensi_pembayaran': referensi,
          if (buktiPembayaranDataUrl != null && buktiPembayaranDataUrl.isNotEmpty)
            'bukti_pembayaran_data_url': buktiPembayaranDataUrl,
        }),
        (d) => PaymentModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  // ===== SHIFT =====
  Future<KasirShiftModel?> getCurrentShift() => _guard(
        () => _dio.get('/shifts/current'),
        (d) => d['data'] != null ? KasirShiftModel.fromJson(d['data'] as Map<String, dynamic>) : null,
      );

  Future<KasirShiftModel> openShift(double kasAwal, {String? catatan}) => _guard(
        () => _dio.post('/shifts/open', data: {
          'kas_awal': kasAwal,
          if (catatan != null && catatan.isNotEmpty) 'catatan': catatan,
        }),
        (d) => KasirShiftModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<KasirShiftModel> closeShift(int shiftId, double kasAkhirAktual, {String? catatan}) => _guard(
        () => _dio.post('/shifts/$shiftId/close', data: {
          'kas_akhir_aktual': kasAkhirAktual,
          if (catatan != null && catatan.isNotEmpty) 'catatan': catatan,
        }),
        (d) => KasirShiftModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  // ===== PENGANTARAN =====
  Future<List<DeliveryModel>> getDeliveries({String? status}) => _guard(
        () => _dio.get('/deliveries', queryParameters: {
          if (status != null && status.isNotEmpty) 'status': status,
        }),
        (d) => (d['data'] as List).map((e) => DeliveryModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<DeliveryModel> assignDelivery(int deliveryId, {int? kurirUserId, String? namaKurirEksternal}) => _guard(
        () => _dio.post('/deliveries/$deliveryId/assign', data: {
          if (kurirUserId != null) 'kurir_user_id': kurirUserId,
          if (namaKurirEksternal != null && namaKurirEksternal.isNotEmpty)
            'nama_kurir_eksternal': namaKurirEksternal,
        }),
        (d) => DeliveryModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<DeliveryModel> updateDeliveryStatus(int deliveryId, String status, {String? catatan}) => _guard(
        () => _dio.post('/deliveries/$deliveryId/status', data: {
          'delivery_status': status,
          if (catatan != null) 'catatan_pengantaran': catatan,
        }),
        (d) => DeliveryModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  // ===== LAPORAN =====
  Future<Map<String, dynamic>> getLaporanRingkasan(String periode) => _guard(
        () => _dio.get('/laporan/ringkasan', queryParameters: {'periode': periode}),
        (d) => Map<String, dynamic>.from(d['data'] as Map),
      );

  Future<Map<String, dynamic>> getLaporanDanaBersih(String periode) => _guard(
        () => _dio.get('/laporan/dana-bersih', queryParameters: {'periode': periode}),
        (d) => Map<String, dynamic>.from(d['data'] as Map),
      );

  Future<Map<String, dynamic>> getLaporanMenuTerlaris(String periode) => _guard(
        () => _dio.get('/laporan/menu-terlaris', queryParameters: {'periode': periode}),
        (d) => Map<String, dynamic>.from(d['data'] as Map),
      );

  Future<List<KasirShiftModel>> getLaporanShift() => _guard(
        () => _dio.get('/laporan/shift'),
        (d) => (d['data'] as List).map((e) => KasirShiftModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  // ===== ANALITIK =====
  Future<Map<String, dynamic>> getPerkiraanMingguan() => _guard(
        () => _dio.get('/analitik/perkiraan-mingguan'),
        (d) => Map<String, dynamic>.from(d['data'] as Map),
      );

  Future<List<Map<String, dynamic>>> getAnalitikHargaBahan() => _guard(
        () => _dio.get('/analitik/harga-bahan'),
        (d) => (d['data'] as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );

  Future<List<RekomendasiModel>> getRekomendasi() => _guard(
        () => _dio.get('/analitik/rekomendasi'),
        (d) => (d['data'] as List).map((e) => RekomendasiModel.fromJson(e as Map<String, dynamic>)).toList(),
      );

  Future<RekomendasiModel> updateRekomendasi(int id, String status, {bool buatDrafBundling = false}) => _guard(
        () => _dio.patch('/rekomendasi/$id', data: {
          'status': status,
          'buat_draf_bundling': buatDrafBundling,
        }),
        (d) => RekomendasiModel.fromJson(d['data'] as Map<String, dynamic>),
      );

  Future<({List<PeringatanMarginModel> items, int unreadCount})> getPeringatanMargin() => _guard(
        () => _dio.get('/peringatan-margin'),
        (d) => (
          items: (d['data'] as List)
              .map((e) => PeringatanMarginModel.fromJson(e as Map<String, dynamic>))
              .toList(),
          unreadCount: (d['unread_count'] as num?)?.toInt() ?? 0,
        ),
      );

  Future<PeringatanMarginModel> updatePeringatanMargin(int id, String statusAlert) => _guard(
        () => _dio.patch('/peringatan-margin/$id', data: {'status_alert': statusAlert}),
        (d) => PeringatanMarginModel.fromJson(d['data'] as Map<String, dynamic>),
      );
}
