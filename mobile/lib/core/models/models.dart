// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

double _toDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString()) ?? 0.0;
}

double? _toDoubleNullable(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString());
}

bool _toBool(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  return value?.toString() == '1' || value?.toString().toLowerCase() == 'true';
}

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(name: 'user_id') required int userId,
    required String nama,
    required String username,
    required String role,
    @JsonKey(name: 'no_hp') required String noHp,
    @JsonKey(name: 'is_active', fromJson: _toBool) @Default(true) bool isActive,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}

@freezed
abstract class WarungModel with _$WarungModel {
  const factory WarungModel({
    required int id,
    @JsonKey(name: 'nama_warung') required String namaWarung,
    @JsonKey(name: 'nama_pemilik') required String namaPemilik,
    String? alamat,
    @JsonKey(name: 'no_hp') required String noHp,
    @JsonKey(name: 'is_open', fromJson: _toBool) @Default(true) bool isOpen,
    @JsonKey(name: 'qris_image_url') String? qrisImageUrl,
    @JsonKey(name: 'qris_pengantaran_image_url') String? qrisPengantaranImageUrl,
    @JsonKey(name: 'menerima_antar', fromJson: _toBool) @Default(true) bool menerimaAntar,
    @JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble) @Default(5000) double biayaAntarFlat,
  }) = _WarungModel;

  factory WarungModel.fromJson(Map<String, dynamic> json) => _$WarungModelFromJson(json);
}

@freezed
abstract class JamOperasionalModel with _$JamOperasionalModel {
  const factory JamOperasionalModel({
    int? id,
    required int hari,
    @JsonKey(name: 'jam_buka') required String jamBuka,
    @JsonKey(name: 'jam_tutup') required String jamTutup,
    @JsonKey(name: 'is_libur', fromJson: _toBool) @Default(false) bool isLibur,
  }) = _JamOperasionalModel;

  factory JamOperasionalModel.fromJson(Map<String, dynamic> json) => _$JamOperasionalModelFromJson(json);
}

@freezed
abstract class KategoriModel with _$KategoriModel {
  const factory KategoriModel({
    @JsonKey(name: 'kategori_id') required int kategoriId,
    @JsonKey(name: 'nama_kategori') required String namaKategori,
    String? deskripsi,
    @JsonKey(name: 'menu_items_count') @Default(0) int menuItemsCount,
  }) = _KategoriModel;

  factory KategoriModel.fromJson(Map<String, dynamic> json) => _$KategoriModelFromJson(json);
}

@freezed
abstract class MenuVarianModel with _$MenuVarianModel {
  const factory MenuVarianModel({
    @JsonKey(name: 'varian_id') required int varianId,
    @JsonKey(name: 'menu_id') required int menuId,
    @JsonKey(name: 'nama_varian') required String namaVarian,
    @JsonKey(name: 'tambahan_harga', fromJson: _toDouble) @Default(0) double tambahanHarga,
    @JsonKey(name: 'is_tersedia', fromJson: _toBool) @Default(true) bool isTersedia,
  }) = _MenuVarianModel;

  factory MenuVarianModel.fromJson(Map<String, dynamic> json) => _$MenuVarianModelFromJson(json);
}

@freezed
abstract class BahanBakuModel with _$BahanBakuModel {
  const factory BahanBakuModel({
    @JsonKey(name: 'bahan_id') required int bahanId,
    @JsonKey(name: 'nama_bahan') required String namaBahan,
    @JsonKey(name: 'satuan_dasar') required String satuanDasar,
    @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) @Default(0) double hargaPerSatuanDasar,
    @JsonKey(name: 'ambang_kenaikan_persen') @Default(10) int ambangKenaikanPersen,
    @JsonKey(name: 'is_komoditas_utama', fromJson: _toBool) @Default(false) bool isKomoditasUtama,
  }) = _BahanBakuModel;

  factory BahanBakuModel.fromJson(Map<String, dynamic> json) => _$BahanBakuModelFromJson(json);
}

@freezed
abstract class ResepItemModel with _$ResepItemModel {
  const factory ResepItemModel({
    @JsonKey(name: 'resep_id') int? resepId,
    @JsonKey(name: 'menu_id') int? menuId,
    @JsonKey(name: 'varian_id') int? varianId,
    @JsonKey(name: 'bahan_id') required int bahanId,
    @JsonKey(name: 'takaran_porsi', fromJson: _toDouble) required double takaranPorsi,
    BahanBakuModel? bahan,
  }) = _ResepItemModel;

  factory ResepItemModel.fromJson(Map<String, dynamic> json) => _$ResepItemModelFromJson(json);
}

@freezed
abstract class BundlingItemModel with _$BundlingItemModel {
  const factory BundlingItemModel({
    @JsonKey(name: 'bundle_item_id') int? bundleItemId,
    @JsonKey(name: 'bundle_menu_id') int? bundleMenuId,
    @JsonKey(name: 'component_menu_id') required int componentMenuId,
    required int qty,
    @JsonKey(name: 'component_menu') MenuItemModel? componentMenu,
  }) = _BundlingItemModel;

  factory BundlingItemModel.fromJson(Map<String, dynamic> json) => _$BundlingItemModelFromJson(json);
}

@freezed
abstract class MenuItemModel with _$MenuItemModel {
  const factory MenuItemModel({
    @JsonKey(name: 'menu_id') required int menuId,
    @JsonKey(name: 'kategori_id') required int kategoriId,
    @JsonKey(name: 'nama_menu') required String namaMenu,
    String? deskripsi,
    @JsonKey(name: 'harga_dasar', fromJson: _toDouble) @Default(0) double hargaDasar,
    @JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable) double? hppEstimasi,
    @JsonKey(name: 'is_bundling', fromJson: _toBool) @Default(false) bool isBundling,
    @JsonKey(name: 'is_tersedia', fromJson: _toBool) @Default(true) bool isTersedia,
    @JsonKey(name: 'gambar_url') String? gambarUrl,
    KategoriModel? kategori,
    @Default([]) List<MenuVarianModel> varians,
    @Default([]) List<ResepItemModel> resep,
    @JsonKey(name: 'bundling_items') @Default([]) List<BundlingItemModel> bundlingItems,
  }) = _MenuItemModel;

  factory MenuItemModel.fromJson(Map<String, dynamic> json) => _$MenuItemModelFromJson(json);
}

@freezed
abstract class PemasokModel with _$PemasokModel {
  const factory PemasokModel({
    @JsonKey(name: 'pemasok_id') required int pemasokId,
    @JsonKey(name: 'nama_pemasok') required String namaPemasok,
    @JsonKey(name: 'no_telepon') String? noTelepon,
    String? alamat,
    String? catatan,
  }) = _PemasokModel;

  factory PemasokModel.fromJson(Map<String, dynamic> json) => _$PemasokModelFromJson(json);
}

@freezed
abstract class RiwayatHargaModel with _$RiwayatHargaModel {
  const factory RiwayatHargaModel({
    @JsonKey(name: 'price_log_id') required int priceLogId,
    @JsonKey(name: 'bahan_id') required int bahanId,
    @JsonKey(name: 'pemasok_id') int? pemasokId,
    @JsonKey(name: 'sumber_harga') required String sumberHarga,
    @JsonKey(name: 'tanggal_catat') required String tanggalCatat,
    @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) required double hargaPerSatuanDasar,
    @JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable) double? qtyBeli,
    @JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable) double? totalBelanja,
    PemasokModel? pemasok,
  }) = _RiwayatHargaModel;

  factory RiwayatHargaModel.fromJson(Map<String, dynamic> json) => _$RiwayatHargaModelFromJson(json);
}

@freezed
abstract class MejaModel with _$MejaModel {
  const factory MejaModel({
    @JsonKey(name: 'meja_id') required int mejaId,
    @JsonKey(name: 'nomor_meja') required String nomorMeja,
    @JsonKey(name: 'kode_qr') required String kodeQr,
    @Default(4) int kapasitas,
    @JsonKey(name: 'status_meja') @Default('tersedia') String statusMeja,
  }) = _MejaModel;

  factory MejaModel.fromJson(Map<String, dynamic> json) => _$MejaModelFromJson(json);
}

@freezed
abstract class PelangganModel with _$PelangganModel {
  const factory PelangganModel({
    @JsonKey(name: 'pelanggan_id') required int pelangganId,
    @JsonKey(name: 'nama_pelanggan') required String namaPelanggan,
    @JsonKey(name: 'no_telepon') String? noTelepon,
    @JsonKey(name: 'alamat_utama') String? alamatUtama,
  }) = _PelangganModel;

  factory PelangganModel.fromJson(Map<String, dynamic> json) => _$PelangganModelFromJson(json);
}

@freezed
abstract class OrderItemModel with _$OrderItemModel {
  const factory OrderItemModel({
    @JsonKey(name: 'order_item_id') required int orderItemId,
    @JsonKey(name: 'order_id') required int orderId,
    @JsonKey(name: 'menu_id') required int menuId,
    @JsonKey(name: 'varian_id') int? varianId,
    required int qty,
    @JsonKey(name: 'harga_satuan', fromJson: _toDouble) required double hargaSatuan,
    @JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable) double? hppSatuan,
    @JsonKey(fromJson: _toDouble) required double subtotal,
    @JsonKey(name: 'catatan_item') String? catatanItem,
    MenuItemModel? menu,
    MenuVarianModel? varian,
  }) = _OrderItemModel;

  factory OrderItemModel.fromJson(Map<String, dynamic> json) => _$OrderItemModelFromJson(json);
}

@freezed
abstract class PaymentModel with _$PaymentModel {
  const factory PaymentModel({
    @JsonKey(name: 'payment_id') required int paymentId,
    @JsonKey(name: 'order_id') required int orderId,
    @JsonKey(name: 'shift_id') int? shiftId,
    @JsonKey(name: 'verified_by_user_id') int? verifiedByUserId,
    @JsonKey(name: 'metode_pembayaran') required String metodePembayaran,
    @JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble) required double jumlahTagihan,
    @JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable) double? uangDiterima,
    @JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable) double? uangKembalian,
    @JsonKey(name: 'referensi_pembayaran') String? referensiPembayaran,
    @JsonKey(name: 'status_pembayaran') required String statusPembayaran,
    @JsonKey(name: 'waktu_bayar') DateTime? waktuBayar,
    @JsonKey(name: 'klaim_bayar_at') DateTime? klaimBayarAt,
    @JsonKey(name: 'bukti_pembayaran_url') String? buktiPembayaranUrl,
  }) = _PaymentModel;

  factory PaymentModel.fromJson(Map<String, dynamic> json) => _$PaymentModelFromJson(json);
}

@freezed
abstract class DeliveryModel with _$DeliveryModel {
  const factory DeliveryModel({
    @JsonKey(name: 'delivery_id') required int deliveryId,
    @JsonKey(name: 'order_id') required int orderId,
    @JsonKey(name: 'kurir_user_id') int? kurirUserId,
    @JsonKey(name: 'nama_kurir_eksternal') String? namaKurirEksternal,
    @JsonKey(name: 'alamat_pengantaran') required String alamatPengantaran,
    @JsonKey(name: 'no_hp_penerima') required String noHpPenerima,
    @JsonKey(name: 'biaya_antar', fromJson: _toDouble) @Default(0) double biayaAntar,
    @JsonKey(name: 'delivery_status') required String deliveryStatus,
    @JsonKey(name: 'waktu_ditugaskan') DateTime? waktuDitugaskan,
    @JsonKey(name: 'waktu_terkirim') DateTime? waktuTerkirim,
    @JsonKey(name: 'catatan_pengantaran') String? catatanPengantaran,
    OrderModel? order,
    UserModel? kurir,
  }) = _DeliveryModel;

  factory DeliveryModel.fromJson(Map<String, dynamic> json) => _$DeliveryModelFromJson(json);
}

@freezed
abstract class OrderModel with _$OrderModel {
  const factory OrderModel({
    @JsonKey(name: 'order_id') required int orderId,
    @JsonKey(name: 'nomor_order') required String nomorOrder,
    @JsonKey(name: 'client_order_uuid') required String clientOrderUuid,
    @JsonKey(name: 'external_order_ref') String? externalOrderRef,
    @JsonKey(name: 'order_channel') required String orderChannel,
    @JsonKey(name: 'fulfillment_method') required String fulfillmentMethod,
    @JsonKey(name: 'order_status') required String orderStatus,
    @JsonKey(name: 'meja_id') int? mejaId,
    @JsonKey(name: 'pelanggan_id') int? pelangganId,
    @JsonKey(name: 'kasir_user_id') int? kasirUserId,
    @JsonKey(name: 'waktu_pesan') DateTime? waktuPesan,
    @JsonKey(name: 'waktu_selesai_dapur') DateTime? waktuSelesaiDapur,
    @JsonKey(name: 'gross_amount', fromJson: _toDouble) @Default(0) double grossAmount,
    @JsonKey(name: 'diskon_amount', fromJson: _toDouble) @Default(0) double diskonAmount,
    @JsonKey(name: 'platform_fee', fromJson: _toDouble) @Default(0) double platformFee,
    @JsonKey(name: 'payout_amount', fromJson: _toDouble) @Default(0) double payoutAmount,
    @JsonKey(name: 'catatan_umum') String? catatanUmum,
    MejaModel? meja,
    PelangganModel? pelanggan,
    @Default([]) List<OrderItemModel> items,
    @Default([]) List<PaymentModel> payments,
    DeliveryModel? delivery,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);
}

@freezed
abstract class KasirShiftModel with _$KasirShiftModel {
  const factory KasirShiftModel({
    @JsonKey(name: 'shift_id') required int shiftId,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'waktu_buka') DateTime? waktuBuka,
    @JsonKey(name: 'waktu_tutup') DateTime? waktuTutup,
    @JsonKey(name: 'kas_awal', fromJson: _toDouble) @Default(0) double kasAwal,
    @JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable) double? kasAkhirSistem,
    @JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable) double? kasAkhirAktual,
    @JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable) double? selisihKas,
    @JsonKey(name: 'status_shift') required String statusShift,
    String? catatan,
    @JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable) double? totalTunaiPaid,
    @JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable) double? kasAkhirSistemSementara,
    UserModel? user,
  }) = _KasirShiftModel;

  factory KasirShiftModel.fromJson(Map<String, dynamic> json) => _$KasirShiftModelFromJson(json);
}

@freezed
abstract class PeringatanMarginModel with _$PeringatanMarginModel {
  const factory PeringatanMarginModel({
    @JsonKey(name: 'alert_id') required int alertId,
    @JsonKey(name: 'bahan_id') required int bahanId,
    @JsonKey(name: 'menu_id') required int menuId,
    @JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble) required double persentaseKenaikan,
    @JsonKey(name: 'hpp_lama', fromJson: _toDouble) required double hppLama,
    @JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble) required double hppSimulasiBaru,
    @JsonKey(name: 'margin_lama', fromJson: _toDouble) required double marginLama,
    @JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble) required double marginSimulasiBaru,
    @JsonKey(name: 'rekomendasi_tindakan') required String rekomendasiTindakan,
    @JsonKey(name: 'status_alert') required String statusAlert,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    BahanBakuModel? bahan,
    MenuItemModel? menu,
  }) = _PeringatanMarginModel;

  factory PeringatanMarginModel.fromJson(Map<String, dynamic> json) => _$PeringatanMarginModelFromJson(json);
}

@freezed
abstract class RekomendasiModel with _$RekomendasiModel {
  const factory RekomendasiModel({
    @JsonKey(name: 'rekomendasi_id') required int rekomendasiId,
    @JsonKey(name: 'menu_utama_id') required int menuUtamaId,
    @JsonKey(name: 'menu_pasangan_id') int? menuPasanganId,
    @JsonKey(name: 'periode_mulai') required String periodeMulai,
    @JsonKey(name: 'periode_selesai') required String periodeSelesai,
    @JsonKey(name: 'jenis_rekomendasi') required String jenisRekomendasi,
    @JsonKey(name: 'jam_puncak') String? jamPuncak,
    @JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable) double? skorKepercayaan,
    @JsonKey(name: 'deskripsi_rekomendasi') required String deskripsiRekomendasi,
    required String status,
    @JsonKey(name: 'menu_utama') MenuItemModel? menuUtama,
    @JsonKey(name: 'menu_pasangan') MenuItemModel? menuPasangan,
  }) = _RekomendasiModel;

  factory RekomendasiModel.fromJson(Map<String, dynamic> json) => _$RekomendasiModelFromJson(json);
}
