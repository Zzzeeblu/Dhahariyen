// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  userId: (json['user_id'] as num).toInt(),
  nama: json['nama'] as String,
  username: json['username'] as String,
  role: json['role'] as String,
  noHp: json['no_hp'] as String,
  isActive: json['is_active'] == null ? true : _toBool(json['is_active']),
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'nama': instance.nama,
      'username': instance.username,
      'role': instance.role,
      'no_hp': instance.noHp,
      'is_active': instance.isActive,
    };

_WarungModel _$WarungModelFromJson(Map<String, dynamic> json) => _WarungModel(
  id: (json['id'] as num).toInt(),
  namaWarung: json['nama_warung'] as String,
  namaPemilik: json['nama_pemilik'] as String,
  alamat: json['alamat'] as String?,
  noHp: json['no_hp'] as String,
  isOpen: json['is_open'] == null ? true : _toBool(json['is_open']),
  qrisImageUrl: json['qris_image_url'] as String?,
  qrisPengantaranImageUrl: json['qris_pengantaran_image_url'] as String?,
  menerimaAntar: json['menerima_antar'] == null
      ? true
      : _toBool(json['menerima_antar']),
  biayaAntarFlat: json['biaya_antar_flat'] == null
      ? 5000
      : _toDouble(json['biaya_antar_flat']),
);

Map<String, dynamic> _$WarungModelToJson(_WarungModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama_warung': instance.namaWarung,
      'nama_pemilik': instance.namaPemilik,
      'alamat': instance.alamat,
      'no_hp': instance.noHp,
      'is_open': instance.isOpen,
      'qris_image_url': instance.qrisImageUrl,
      'qris_pengantaran_image_url': instance.qrisPengantaranImageUrl,
      'menerima_antar': instance.menerimaAntar,
      'biaya_antar_flat': instance.biayaAntarFlat,
    };

_JamOperasionalModel _$JamOperasionalModelFromJson(Map<String, dynamic> json) =>
    _JamOperasionalModel(
      id: (json['id'] as num?)?.toInt(),
      hari: (json['hari'] as num).toInt(),
      jamBuka: json['jam_buka'] as String,
      jamTutup: json['jam_tutup'] as String,
      isLibur: json['is_libur'] == null ? false : _toBool(json['is_libur']),
    );

Map<String, dynamic> _$JamOperasionalModelToJson(
  _JamOperasionalModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'hari': instance.hari,
  'jam_buka': instance.jamBuka,
  'jam_tutup': instance.jamTutup,
  'is_libur': instance.isLibur,
};

_KategoriModel _$KategoriModelFromJson(Map<String, dynamic> json) =>
    _KategoriModel(
      kategoriId: (json['kategori_id'] as num).toInt(),
      namaKategori: json['nama_kategori'] as String,
      deskripsi: json['deskripsi'] as String?,
      menuItemsCount: (json['menu_items_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$KategoriModelToJson(_KategoriModel instance) =>
    <String, dynamic>{
      'kategori_id': instance.kategoriId,
      'nama_kategori': instance.namaKategori,
      'deskripsi': instance.deskripsi,
      'menu_items_count': instance.menuItemsCount,
    };

_MenuVarianModel _$MenuVarianModelFromJson(Map<String, dynamic> json) =>
    _MenuVarianModel(
      varianId: (json['varian_id'] as num).toInt(),
      menuId: (json['menu_id'] as num).toInt(),
      namaVarian: json['nama_varian'] as String,
      tambahanHarga: json['tambahan_harga'] == null
          ? 0
          : _toDouble(json['tambahan_harga']),
      isTersedia: json['is_tersedia'] == null
          ? true
          : _toBool(json['is_tersedia']),
    );

Map<String, dynamic> _$MenuVarianModelToJson(_MenuVarianModel instance) =>
    <String, dynamic>{
      'varian_id': instance.varianId,
      'menu_id': instance.menuId,
      'nama_varian': instance.namaVarian,
      'tambahan_harga': instance.tambahanHarga,
      'is_tersedia': instance.isTersedia,
    };

_BahanBakuModel _$BahanBakuModelFromJson(Map<String, dynamic> json) =>
    _BahanBakuModel(
      bahanId: (json['bahan_id'] as num).toInt(),
      namaBahan: json['nama_bahan'] as String,
      satuanDasar: json['satuan_dasar'] as String,
      hargaPerSatuanDasar: json['harga_per_satuan_dasar'] == null
          ? 0
          : _toDouble(json['harga_per_satuan_dasar']),
      ambangKenaikanPersen:
          (json['ambang_kenaikan_persen'] as num?)?.toInt() ?? 10,
      isKomoditasUtama: json['is_komoditas_utama'] == null
          ? false
          : _toBool(json['is_komoditas_utama']),
    );

Map<String, dynamic> _$BahanBakuModelToJson(_BahanBakuModel instance) =>
    <String, dynamic>{
      'bahan_id': instance.bahanId,
      'nama_bahan': instance.namaBahan,
      'satuan_dasar': instance.satuanDasar,
      'harga_per_satuan_dasar': instance.hargaPerSatuanDasar,
      'ambang_kenaikan_persen': instance.ambangKenaikanPersen,
      'is_komoditas_utama': instance.isKomoditasUtama,
    };

_ResepItemModel _$ResepItemModelFromJson(Map<String, dynamic> json) =>
    _ResepItemModel(
      resepId: (json['resep_id'] as num?)?.toInt(),
      menuId: (json['menu_id'] as num?)?.toInt(),
      varianId: (json['varian_id'] as num?)?.toInt(),
      bahanId: (json['bahan_id'] as num).toInt(),
      takaranPorsi: _toDouble(json['takaran_porsi']),
      bahan: json['bahan'] == null
          ? null
          : BahanBakuModel.fromJson(json['bahan'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResepItemModelToJson(_ResepItemModel instance) =>
    <String, dynamic>{
      'resep_id': instance.resepId,
      'menu_id': instance.menuId,
      'varian_id': instance.varianId,
      'bahan_id': instance.bahanId,
      'takaran_porsi': instance.takaranPorsi,
      'bahan': instance.bahan,
    };

_BundlingItemModel _$BundlingItemModelFromJson(Map<String, dynamic> json) =>
    _BundlingItemModel(
      bundleItemId: (json['bundle_item_id'] as num?)?.toInt(),
      bundleMenuId: (json['bundle_menu_id'] as num?)?.toInt(),
      componentMenuId: (json['component_menu_id'] as num).toInt(),
      qty: (json['qty'] as num).toInt(),
      componentMenu: json['component_menu'] == null
          ? null
          : MenuItemModel.fromJson(
              json['component_menu'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$BundlingItemModelToJson(_BundlingItemModel instance) =>
    <String, dynamic>{
      'bundle_item_id': instance.bundleItemId,
      'bundle_menu_id': instance.bundleMenuId,
      'component_menu_id': instance.componentMenuId,
      'qty': instance.qty,
      'component_menu': instance.componentMenu,
    };

_MenuItemModel _$MenuItemModelFromJson(
  Map<String, dynamic> json,
) => _MenuItemModel(
  menuId: (json['menu_id'] as num).toInt(),
  kategoriId: (json['kategori_id'] as num).toInt(),
  namaMenu: json['nama_menu'] as String,
  deskripsi: json['deskripsi'] as String?,
  hargaDasar: json['harga_dasar'] == null ? 0 : _toDouble(json['harga_dasar']),
  hppEstimasi: _toDoubleNullable(json['hpp_estimasi']),
  isBundling: json['is_bundling'] == null
      ? false
      : _toBool(json['is_bundling']),
  isTersedia: json['is_tersedia'] == null ? true : _toBool(json['is_tersedia']),
  gambarUrl: json['gambar_url'] as String?,
  kategori: json['kategori'] == null
      ? null
      : KategoriModel.fromJson(json['kategori'] as Map<String, dynamic>),
  varians:
      (json['varians'] as List<dynamic>?)
          ?.map((e) => MenuVarianModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  resep:
      (json['resep'] as List<dynamic>?)
          ?.map((e) => ResepItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  bundlingItems:
      (json['bundling_items'] as List<dynamic>?)
          ?.map((e) => BundlingItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$MenuItemModelToJson(_MenuItemModel instance) =>
    <String, dynamic>{
      'menu_id': instance.menuId,
      'kategori_id': instance.kategoriId,
      'nama_menu': instance.namaMenu,
      'deskripsi': instance.deskripsi,
      'harga_dasar': instance.hargaDasar,
      'hpp_estimasi': instance.hppEstimasi,
      'is_bundling': instance.isBundling,
      'is_tersedia': instance.isTersedia,
      'gambar_url': instance.gambarUrl,
      'kategori': instance.kategori,
      'varians': instance.varians,
      'resep': instance.resep,
      'bundling_items': instance.bundlingItems,
    };

_PemasokModel _$PemasokModelFromJson(Map<String, dynamic> json) =>
    _PemasokModel(
      pemasokId: (json['pemasok_id'] as num).toInt(),
      namaPemasok: json['nama_pemasok'] as String,
      noTelepon: json['no_telepon'] as String?,
      alamat: json['alamat'] as String?,
      catatan: json['catatan'] as String?,
    );

Map<String, dynamic> _$PemasokModelToJson(_PemasokModel instance) =>
    <String, dynamic>{
      'pemasok_id': instance.pemasokId,
      'nama_pemasok': instance.namaPemasok,
      'no_telepon': instance.noTelepon,
      'alamat': instance.alamat,
      'catatan': instance.catatan,
    };

_RiwayatHargaModel _$RiwayatHargaModelFromJson(Map<String, dynamic> json) =>
    _RiwayatHargaModel(
      priceLogId: (json['price_log_id'] as num).toInt(),
      bahanId: (json['bahan_id'] as num).toInt(),
      pemasokId: (json['pemasok_id'] as num?)?.toInt(),
      sumberHarga: json['sumber_harga'] as String,
      tanggalCatat: json['tanggal_catat'] as String,
      hargaPerSatuanDasar: _toDouble(json['harga_per_satuan_dasar']),
      qtyBeli: _toDoubleNullable(json['qty_beli']),
      totalBelanja: _toDoubleNullable(json['total_belanja']),
      pemasok: json['pemasok'] == null
          ? null
          : PemasokModel.fromJson(json['pemasok'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RiwayatHargaModelToJson(_RiwayatHargaModel instance) =>
    <String, dynamic>{
      'price_log_id': instance.priceLogId,
      'bahan_id': instance.bahanId,
      'pemasok_id': instance.pemasokId,
      'sumber_harga': instance.sumberHarga,
      'tanggal_catat': instance.tanggalCatat,
      'harga_per_satuan_dasar': instance.hargaPerSatuanDasar,
      'qty_beli': instance.qtyBeli,
      'total_belanja': instance.totalBelanja,
      'pemasok': instance.pemasok,
    };

_MejaModel _$MejaModelFromJson(Map<String, dynamic> json) => _MejaModel(
  mejaId: (json['meja_id'] as num).toInt(),
  nomorMeja: json['nomor_meja'] as String,
  kodeQr: json['kode_qr'] as String,
  kapasitas: (json['kapasitas'] as num?)?.toInt() ?? 4,
  statusMeja: json['status_meja'] as String? ?? 'tersedia',
);

Map<String, dynamic> _$MejaModelToJson(_MejaModel instance) =>
    <String, dynamic>{
      'meja_id': instance.mejaId,
      'nomor_meja': instance.nomorMeja,
      'kode_qr': instance.kodeQr,
      'kapasitas': instance.kapasitas,
      'status_meja': instance.statusMeja,
    };

_PelangganModel _$PelangganModelFromJson(Map<String, dynamic> json) =>
    _PelangganModel(
      pelangganId: (json['pelanggan_id'] as num).toInt(),
      namaPelanggan: json['nama_pelanggan'] as String,
      noTelepon: json['no_telepon'] as String?,
      alamatUtama: json['alamat_utama'] as String?,
    );

Map<String, dynamic> _$PelangganModelToJson(_PelangganModel instance) =>
    <String, dynamic>{
      'pelanggan_id': instance.pelangganId,
      'nama_pelanggan': instance.namaPelanggan,
      'no_telepon': instance.noTelepon,
      'alamat_utama': instance.alamatUtama,
    };

_OrderItemModel _$OrderItemModelFromJson(Map<String, dynamic> json) =>
    _OrderItemModel(
      orderItemId: (json['order_item_id'] as num).toInt(),
      orderId: (json['order_id'] as num).toInt(),
      menuId: (json['menu_id'] as num).toInt(),
      varianId: (json['varian_id'] as num?)?.toInt(),
      qty: (json['qty'] as num).toInt(),
      hargaSatuan: _toDouble(json['harga_satuan']),
      hppSatuan: _toDoubleNullable(json['hpp_satuan']),
      subtotal: _toDouble(json['subtotal']),
      catatanItem: json['catatan_item'] as String?,
      menu: json['menu'] == null
          ? null
          : MenuItemModel.fromJson(json['menu'] as Map<String, dynamic>),
      varian: json['varian'] == null
          ? null
          : MenuVarianModel.fromJson(json['varian'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderItemModelToJson(_OrderItemModel instance) =>
    <String, dynamic>{
      'order_item_id': instance.orderItemId,
      'order_id': instance.orderId,
      'menu_id': instance.menuId,
      'varian_id': instance.varianId,
      'qty': instance.qty,
      'harga_satuan': instance.hargaSatuan,
      'hpp_satuan': instance.hppSatuan,
      'subtotal': instance.subtotal,
      'catatan_item': instance.catatanItem,
      'menu': instance.menu,
      'varian': instance.varian,
    };

_PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) =>
    _PaymentModel(
      paymentId: (json['payment_id'] as num).toInt(),
      orderId: (json['order_id'] as num).toInt(),
      shiftId: (json['shift_id'] as num?)?.toInt(),
      verifiedByUserId: (json['verified_by_user_id'] as num?)?.toInt(),
      metodePembayaran: json['metode_pembayaran'] as String,
      jumlahTagihan: _toDouble(json['jumlah_tagihan']),
      uangDiterima: _toDoubleNullable(json['uang_diterima']),
      uangKembalian: _toDoubleNullable(json['uang_kembalian']),
      referensiPembayaran: json['referensi_pembayaran'] as String?,
      statusPembayaran: json['status_pembayaran'] as String,
      waktuBayar: json['waktu_bayar'] == null
          ? null
          : DateTime.parse(json['waktu_bayar'] as String),
      klaimBayarAt: json['klaim_bayar_at'] == null
          ? null
          : DateTime.parse(json['klaim_bayar_at'] as String),
      buktiPembayaranUrl: json['bukti_pembayaran_url'] as String?,
    );

Map<String, dynamic> _$PaymentModelToJson(_PaymentModel instance) =>
    <String, dynamic>{
      'payment_id': instance.paymentId,
      'order_id': instance.orderId,
      'shift_id': instance.shiftId,
      'verified_by_user_id': instance.verifiedByUserId,
      'metode_pembayaran': instance.metodePembayaran,
      'jumlah_tagihan': instance.jumlahTagihan,
      'uang_diterima': instance.uangDiterima,
      'uang_kembalian': instance.uangKembalian,
      'referensi_pembayaran': instance.referensiPembayaran,
      'status_pembayaran': instance.statusPembayaran,
      'waktu_bayar': instance.waktuBayar?.toIso8601String(),
      'klaim_bayar_at': instance.klaimBayarAt?.toIso8601String(),
      'bukti_pembayaran_url': instance.buktiPembayaranUrl,
    };

_DeliveryModel _$DeliveryModelFromJson(Map<String, dynamic> json) =>
    _DeliveryModel(
      deliveryId: (json['delivery_id'] as num).toInt(),
      orderId: (json['order_id'] as num).toInt(),
      kurirUserId: (json['kurir_user_id'] as num?)?.toInt(),
      namaKurirEksternal: json['nama_kurir_eksternal'] as String?,
      alamatPengantaran: json['alamat_pengantaran'] as String,
      noHpPenerima: json['no_hp_penerima'] as String,
      biayaAntar: json['biaya_antar'] == null
          ? 0
          : _toDouble(json['biaya_antar']),
      deliveryStatus: json['delivery_status'] as String,
      waktuDitugaskan: json['waktu_ditugaskan'] == null
          ? null
          : DateTime.parse(json['waktu_ditugaskan'] as String),
      waktuTerkirim: json['waktu_terkirim'] == null
          ? null
          : DateTime.parse(json['waktu_terkirim'] as String),
      catatanPengantaran: json['catatan_pengantaran'] as String?,
      order: json['order'] == null
          ? null
          : OrderModel.fromJson(json['order'] as Map<String, dynamic>),
      kurir: json['kurir'] == null
          ? null
          : UserModel.fromJson(json['kurir'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DeliveryModelToJson(_DeliveryModel instance) =>
    <String, dynamic>{
      'delivery_id': instance.deliveryId,
      'order_id': instance.orderId,
      'kurir_user_id': instance.kurirUserId,
      'nama_kurir_eksternal': instance.namaKurirEksternal,
      'alamat_pengantaran': instance.alamatPengantaran,
      'no_hp_penerima': instance.noHpPenerima,
      'biaya_antar': instance.biayaAntar,
      'delivery_status': instance.deliveryStatus,
      'waktu_ditugaskan': instance.waktuDitugaskan?.toIso8601String(),
      'waktu_terkirim': instance.waktuTerkirim?.toIso8601String(),
      'catatan_pengantaran': instance.catatanPengantaran,
      'order': instance.order,
      'kurir': instance.kurir,
    };

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  orderId: (json['order_id'] as num).toInt(),
  nomorOrder: json['nomor_order'] as String,
  clientOrderUuid: json['client_order_uuid'] as String,
  externalOrderRef: json['external_order_ref'] as String?,
  orderChannel: json['order_channel'] as String,
  fulfillmentMethod: json['fulfillment_method'] as String,
  orderStatus: json['order_status'] as String,
  mejaId: (json['meja_id'] as num?)?.toInt(),
  pelangganId: (json['pelanggan_id'] as num?)?.toInt(),
  kasirUserId: (json['kasir_user_id'] as num?)?.toInt(),
  waktuPesan: json['waktu_pesan'] == null
      ? null
      : DateTime.parse(json['waktu_pesan'] as String),
  waktuSelesaiDapur: json['waktu_selesai_dapur'] == null
      ? null
      : DateTime.parse(json['waktu_selesai_dapur'] as String),
  grossAmount: json['gross_amount'] == null
      ? 0
      : _toDouble(json['gross_amount']),
  diskonAmount: json['diskon_amount'] == null
      ? 0
      : _toDouble(json['diskon_amount']),
  platformFee: json['platform_fee'] == null
      ? 0
      : _toDouble(json['platform_fee']),
  payoutAmount: json['payout_amount'] == null
      ? 0
      : _toDouble(json['payout_amount']),
  catatanUmum: json['catatan_umum'] as String?,
  meja: json['meja'] == null
      ? null
      : MejaModel.fromJson(json['meja'] as Map<String, dynamic>),
  pelanggan: json['pelanggan'] == null
      ? null
      : PelangganModel.fromJson(json['pelanggan'] as Map<String, dynamic>),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  payments:
      (json['payments'] as List<dynamic>?)
          ?.map((e) => PaymentModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  delivery: json['delivery'] == null
      ? null
      : DeliveryModel.fromJson(json['delivery'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'order_id': instance.orderId,
      'nomor_order': instance.nomorOrder,
      'client_order_uuid': instance.clientOrderUuid,
      'external_order_ref': instance.externalOrderRef,
      'order_channel': instance.orderChannel,
      'fulfillment_method': instance.fulfillmentMethod,
      'order_status': instance.orderStatus,
      'meja_id': instance.mejaId,
      'pelanggan_id': instance.pelangganId,
      'kasir_user_id': instance.kasirUserId,
      'waktu_pesan': instance.waktuPesan?.toIso8601String(),
      'waktu_selesai_dapur': instance.waktuSelesaiDapur?.toIso8601String(),
      'gross_amount': instance.grossAmount,
      'diskon_amount': instance.diskonAmount,
      'platform_fee': instance.platformFee,
      'payout_amount': instance.payoutAmount,
      'catatan_umum': instance.catatanUmum,
      'meja': instance.meja,
      'pelanggan': instance.pelanggan,
      'items': instance.items,
      'payments': instance.payments,
      'delivery': instance.delivery,
    };

_KasirShiftModel _$KasirShiftModelFromJson(Map<String, dynamic> json) =>
    _KasirShiftModel(
      shiftId: (json['shift_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      waktuBuka: json['waktu_buka'] == null
          ? null
          : DateTime.parse(json['waktu_buka'] as String),
      waktuTutup: json['waktu_tutup'] == null
          ? null
          : DateTime.parse(json['waktu_tutup'] as String),
      kasAwal: json['kas_awal'] == null ? 0 : _toDouble(json['kas_awal']),
      kasAkhirSistem: _toDoubleNullable(json['kas_akhir_sistem']),
      kasAkhirAktual: _toDoubleNullable(json['kas_akhir_aktual']),
      selisihKas: _toDoubleNullable(json['selisih_kas']),
      statusShift: json['status_shift'] as String,
      catatan: json['catatan'] as String?,
      totalTunaiPaid: _toDoubleNullable(json['total_tunai_paid']),
      kasAkhirSistemSementara: _toDoubleNullable(
        json['kas_akhir_sistem_sementara'],
      ),
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KasirShiftModelToJson(_KasirShiftModel instance) =>
    <String, dynamic>{
      'shift_id': instance.shiftId,
      'user_id': instance.userId,
      'waktu_buka': instance.waktuBuka?.toIso8601String(),
      'waktu_tutup': instance.waktuTutup?.toIso8601String(),
      'kas_awal': instance.kasAwal,
      'kas_akhir_sistem': instance.kasAkhirSistem,
      'kas_akhir_aktual': instance.kasAkhirAktual,
      'selisih_kas': instance.selisihKas,
      'status_shift': instance.statusShift,
      'catatan': instance.catatan,
      'total_tunai_paid': instance.totalTunaiPaid,
      'kas_akhir_sistem_sementara': instance.kasAkhirSistemSementara,
      'user': instance.user,
    };

_PeringatanMarginModel _$PeringatanMarginModelFromJson(
  Map<String, dynamic> json,
) => _PeringatanMarginModel(
  alertId: (json['alert_id'] as num).toInt(),
  bahanId: (json['bahan_id'] as num).toInt(),
  menuId: (json['menu_id'] as num).toInt(),
  persentaseKenaikan: _toDouble(json['persentase_kenaikan']),
  hppLama: _toDouble(json['hpp_lama']),
  hppSimulasiBaru: _toDouble(json['hpp_simulasi_baru']),
  marginLama: _toDouble(json['margin_lama']),
  marginSimulasiBaru: _toDouble(json['margin_simulasi_baru']),
  rekomendasiTindakan: json['rekomendasi_tindakan'] as String,
  statusAlert: json['status_alert'] as String,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  bahan: json['bahan'] == null
      ? null
      : BahanBakuModel.fromJson(json['bahan'] as Map<String, dynamic>),
  menu: json['menu'] == null
      ? null
      : MenuItemModel.fromJson(json['menu'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PeringatanMarginModelToJson(
  _PeringatanMarginModel instance,
) => <String, dynamic>{
  'alert_id': instance.alertId,
  'bahan_id': instance.bahanId,
  'menu_id': instance.menuId,
  'persentase_kenaikan': instance.persentaseKenaikan,
  'hpp_lama': instance.hppLama,
  'hpp_simulasi_baru': instance.hppSimulasiBaru,
  'margin_lama': instance.marginLama,
  'margin_simulasi_baru': instance.marginSimulasiBaru,
  'rekomendasi_tindakan': instance.rekomendasiTindakan,
  'status_alert': instance.statusAlert,
  'created_at': instance.createdAt?.toIso8601String(),
  'bahan': instance.bahan,
  'menu': instance.menu,
};

_RekomendasiModel _$RekomendasiModelFromJson(Map<String, dynamic> json) =>
    _RekomendasiModel(
      rekomendasiId: (json['rekomendasi_id'] as num).toInt(),
      menuUtamaId: (json['menu_utama_id'] as num).toInt(),
      menuPasanganId: (json['menu_pasangan_id'] as num?)?.toInt(),
      periodeMulai: json['periode_mulai'] as String,
      periodeSelesai: json['periode_selesai'] as String,
      jenisRekomendasi: json['jenis_rekomendasi'] as String,
      jamPuncak: json['jam_puncak'] as String?,
      skorKepercayaan: _toDoubleNullable(json['skor_kepercayaan']),
      deskripsiRekomendasi: json['deskripsi_rekomendasi'] as String,
      status: json['status'] as String,
      menuUtama: json['menu_utama'] == null
          ? null
          : MenuItemModel.fromJson(json['menu_utama'] as Map<String, dynamic>),
      menuPasangan: json['menu_pasangan'] == null
          ? null
          : MenuItemModel.fromJson(
              json['menu_pasangan'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$RekomendasiModelToJson(_RekomendasiModel instance) =>
    <String, dynamic>{
      'rekomendasi_id': instance.rekomendasiId,
      'menu_utama_id': instance.menuUtamaId,
      'menu_pasangan_id': instance.menuPasanganId,
      'periode_mulai': instance.periodeMulai,
      'periode_selesai': instance.periodeSelesai,
      'jenis_rekomendasi': instance.jenisRekomendasi,
      'jam_puncak': instance.jamPuncak,
      'skor_kepercayaan': instance.skorKepercayaan,
      'deskripsi_rekomendasi': instance.deskripsiRekomendasi,
      'status': instance.status,
      'menu_utama': instance.menuUtama,
      'menu_pasangan': instance.menuPasangan,
    };
