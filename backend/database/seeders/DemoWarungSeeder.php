<?php

namespace Database\Seeders;

use App\Models\BahanBaku;
use App\Models\JamOperasional;
use App\Models\KasirShift;
use App\Models\KategoriMenu;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\MenuVarian;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Payment;
use App\Models\Pelanggan;
use App\Models\Pemasok;
use App\Models\ResepMenu;
use App\Models\RiwayatHargaBahan;
use App\Models\User;
use App\Models\WarungSetting;
use App\Support\WarungContext;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

/**
 * DATA DEMO: Diambil dari contoh layar HTML Stitch WarungKu.
 * Hanya digunakan untuk pengembangan, pengujian, dan demonstrasi awal.
 */
class DemoWarungSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Pengaturan Warung (EXTENSION)
        $warung = WarungSetting::query()->create([
            'nama_warung' => 'Warung Makan Bu Sari',
            'nama_pemilik' => 'Bu Sari',
            'alamat' => 'Jl. Merdeka No. 12, Yogyakarta',
            'no_hp' => '081234567890',
            'is_open' => true,
            'qris_image_url' => null,
            'menerima_antar' => true,
            'biaya_antar_flat' => 5000,
        ]);

        WarungContext::runWith($warung->id, function () use ($warung) {
        // 2. Jam Operasional 7 hari (EXTENSION)
        for ($hari = 1; $hari <= 7; $hari++) {
            JamOperasional::query()->create([
                'hari' => $hari,
                'jam_buka' => '08:00:00',
                'jam_tutup' => '21:00:00',
                'is_libur' => false,
            ]);
        }

        // 3. Staf demo (PIN default demo: 123456)
        $pinHash = Hash::make('123456');

        $owner = User::query()->create([
            'warung_id' => $warung->id,
            'nama' => 'Bu Sari',
            'username' => '081234567890',
            'password_hash' => $pinHash,
            'role' => 'owner',
            'no_hp' => '081234567890',
            'is_active' => true,
        ]);

        $kasir = User::query()->create([
            'warung_id' => $warung->id,
            'nama' => 'Mbak Rina',
            'username' => '085790123344',
            'password_hash' => $pinHash,
            'role' => 'kasir',
            'no_hp' => '085790123344',
            'is_active' => true,
        ]);

        User::query()->create([
            'warung_id' => $warung->id,
            'nama' => 'Mas Adi',
            'username' => '081377889900',
            'password_hash' => $pinHash,
            'role' => 'dapur',
            'no_hp' => '081377889900',
            'is_active' => true,
        ]);

        User::query()->create([
            'warung_id' => $warung->id,
            'nama' => 'Mas Budi',
            'username' => '081911223344',
            'password_hash' => $pinHash,
            'role' => 'kurir',
            'no_hp' => '081911223344',
            'is_active' => true,
        ]);

        // 4. 12 Meja QR
        $mejas = [];
        for ($i = 1; $i <= 12; $i++) {
            $num = str_pad((string) $i, 2, '0', STR_PAD_LEFT);
            $mejas[$i] = Meja::query()->create([
                'nomor_meja' => "Meja {$num}",
                'kode_qr' => "MEJA-{$num}",
                'kapasitas' => $i <= 8 ? 4 : 6,
                'status_meja' => 'tersedia',
            ]);
        }

        // 5. Kategori Menu
        $katMakanan = KategoriMenu::query()->create([
            'nama_kategori' => 'Makanan',
            'deskripsi' => 'Hidangan utama khas warung rumahan',
        ]);
        $katMinuman = KategoriMenu::query()->create([
            'nama_kategori' => 'Minuman',
            'deskripsi' => 'Minuman segar dan hangat',
        ]);
        KategoriMenu::query()->create([
            'nama_kategori' => 'Tambahan',
            'deskripsi' => 'Lauk pendamping, kerupuk, dan sambal',
        ]);

        // 6. Menu Items (4 menu contoh dari HTML)
        $nasgor = MenuItem::query()->create([
            'kategori_id' => $katMakanan->kategori_id,
            'nama_menu' => 'Nasi Goreng Spesial',
            'deskripsi' => 'Nasi goreng bumbu rempah dengan telur, suwiran ayam, dan acar segar.',
            'harga_dasar' => 22000,
            'hpp_estimasi' => 0,
            'is_bundling' => false,
            'is_tersedia' => true,
            'gambar_url' => null,
        ]);

        $geprek = MenuItem::query()->create([
            'kategori_id' => $katMakanan->kategori_id,
            'nama_menu' => 'Ayam Geprek',
            'deskripsi' => 'Ayam krispi geprek sambal bawang dadakan disajikan dengan nasi hangat.',
            'harga_dasar' => 19000,
            'hpp_estimasi' => 0,
            'is_bundling' => false,
            'is_tersedia' => true,
            'gambar_url' => null,
        ]);

        $soto = MenuItem::query()->create([
            'kategori_id' => $katMakanan->kategori_id,
            'nama_menu' => 'Soto Ayam Komplit',
            'deskripsi' => 'Kuah soto bening kaya rempah dengan suwiran ayam, soun, dan telur.',
            'harga_dasar' => 20000,
            'hpp_estimasi' => 0,
            'is_bundling' => false,
            'is_tersedia' => false,
            'gambar_url' => null,
        ]);

        $esteh = MenuItem::query()->create([
            'kategori_id' => $katMinuman->kategori_id,
            'nama_menu' => 'Es Teh Manis',
            'deskripsi' => 'Teh seduh wangi dengan gula pasir asli dan es batu.',
            'harga_dasar' => 6000,
            'hpp_estimasi' => 0,
            'is_bundling' => false,
            'is_tersedia' => true,
            'gambar_url' => null,
        ]);

        // 7. Varian Menu
        $varNasgorSedang = MenuVarian::query()->create([
            'menu_id' => $nasgor->menu_id,
            'nama_varian' => 'Pedas Sedang',
            'tambahan_harga' => 0,
            'is_tersedia' => true,
        ]);
        MenuVarian::query()->create([
            'menu_id' => $nasgor->menu_id,
            'nama_varian' => 'Extra Telur Ceplok',
            'tambahan_harga' => 4000,
            'is_tersedia' => true,
        ]);
        MenuVarian::query()->create([
            'menu_id' => $geprek->menu_id,
            'nama_varian' => 'Sambal Bawang',
            'tambahan_harga' => 0,
            'is_tersedia' => true,
        ]);
        MenuVarian::query()->create([
            'menu_id' => $geprek->menu_id,
            'nama_varian' => 'Keju Mozarella',
            'tambahan_harga' => 5000,
            'is_tersedia' => true,
        ]);
        MenuVarian::query()->create([
            'menu_id' => $esteh->menu_id,
            'nama_varian' => 'Regular',
            'tambahan_harga' => 0,
            'is_tersedia' => true,
        ]);
        MenuVarian::query()->create([
            'menu_id' => $esteh->menu_id,
            'nama_varian' => 'Jumbo',
            'tambahan_harga' => 2000,
            'is_tersedia' => true,
        ]);

        // 8. Bahan Baku & Pemasok
        $pemasokPasar = Pemasok::query()->create([
            'nama_pemasok' => 'Pasar Induk Giwangan',
            'no_telepon' => '081222334455',
            'alamat' => 'Jl. Imogiri Timur, Yogyakarta',
            'catatan' => 'Belanja sayur, cabai, dan daging pagi hari',
        ]);
        $pemasokAgen = Pemasok::query()->create([
            'nama_pemasok' => 'Agen Sembako Pak Joko',
            'no_telepon' => '085611223344',
            'alamat' => 'Jl. Bantul KM 4, Yogyakarta',
            'catatan' => 'Beras, minyak goreng, gula, teh',
        ]);

        $cabai = BahanBaku::query()->create([
            'nama_bahan' => 'Cabai Merah Keriting',
            'satuan_dasar' => 'gram',
            'harga_per_satuan_dasar' => 58,
            'ambang_kenaikan_persen' => 10,
            'is_komoditas_utama' => true,
        ]);
        $ayam = BahanBaku::query()->create([
            'nama_bahan' => 'Daging Ayam Segar',
            'satuan_dasar' => 'gram',
            'harga_per_satuan_dasar' => 38,
            'ambang_kenaikan_persen' => 10,
            'is_komoditas_utama' => true,
        ]);
        $telur = BahanBaku::query()->create([
            'nama_bahan' => 'Telur Ayam Negeri',
            'satuan_dasar' => 'pcs',
            'harga_per_satuan_dasar' => 1800,
            'ambang_kenaikan_persen' => 10,
            'is_komoditas_utama' => true,
        ]);
        $beras = BahanBaku::query()->create([
            'nama_bahan' => 'Beras Medium',
            'satuan_dasar' => 'gram',
            'harga_per_satuan_dasar' => 14.5,
            'ambang_kenaikan_persen' => 10,
            'is_komoditas_utama' => true,
        ]);
        $minyak = BahanBaku::query()->create([
            'nama_bahan' => 'Minyak Goreng Kemasan',
            'satuan_dasar' => 'ml',
            'harga_per_satuan_dasar' => 17,
            'ambang_kenaikan_persen' => 10,
            'is_komoditas_utama' => true,
        ]);
        $gulaTeh = BahanBaku::query()->create([
            'nama_bahan' => 'Teh & Gula Pasir',
            'satuan_dasar' => 'gram',
            'harga_per_satuan_dasar' => 25,
            'ambang_kenaikan_persen' => 15,
            'is_komoditas_utama' => false,
        ]);

        // 9. Resep Menu & Kalkulasi HPP Estimasi
        $resepData = [
            // Nasi Goreng Spesial: 150g beras + 80g ayam + 1 telur + 15g cabai + 30ml minyak
            [$nasgor->menu_id, null, $beras->bahan_id, 150],
            [$nasgor->menu_id, null, $ayam->bahan_id, 80],
            [$nasgor->menu_id, null, $telur->bahan_id, 1],
            [$nasgor->menu_id, null, $cabai->bahan_id, 15],
            [$nasgor->menu_id, null, $minyak->bahan_id, 30],
            // Ayam Geprek: 150g beras + 150g ayam + 25g cabai + 40ml minyak
            [$geprek->menu_id, null, $beras->bahan_id, 150],
            [$geprek->menu_id, null, $ayam->bahan_id, 150],
            [$geprek->menu_id, null, $cabai->bahan_id, 25],
            [$geprek->menu_id, null, $minyak->bahan_id, 40],
            // Soto Ayam Komplit: 150g beras + 120g ayam + 1 telur + 10g cabai
            [$soto->menu_id, null, $beras->bahan_id, 150],
            [$soto->menu_id, null, $ayam->bahan_id, 120],
            [$soto->menu_id, null, $telur->bahan_id, 1],
            [$soto->menu_id, null, $cabai->bahan_id, 10],
            // Es Teh Manis: 40g teh+gula
            [$esteh->menu_id, null, $gulaTeh->bahan_id, 40],
        ];

        foreach ($resepData as [$menuId, $varianId, $bahanId, $takaran]) {
            ResepMenu::query()->create([
                'menu_id' => $menuId,
                'varian_id' => $varianId,
                'bahan_id' => $bahanId,
                'takaran_porsi' => $takaran,
            ]);
        }

        // Hitung & simpan HPP awal
        foreach ([$nasgor, $geprek, $soto, $esteh] as $menu) {
            $hpp = ResepMenu::query()
                ->where('menu_id', $menu->menu_id)
                ->whereNull('varian_id')
                ->with('bahan')
                ->get()
                ->sum(fn (ResepMenu $r) => $r->takaran_porsi * $r->bahan->harga_per_satuan_dasar);
            $menu->update(['hpp_estimasi' => round($hpp, 2)]);
        }

        // 10. Riwayat Harga Bahan (minggu lalu & hari ini)
        $riwayat = [
            [$cabai, $pemasokPasar, 'referensi_pasar', now()->subDays(7), 52, 2000, 104000],
            [$cabai, $pemasokPasar, 'belanja_internal', now(), 58, 2000, 116000],
            [$ayam, $pemasokPasar, 'referensi_pasar', now()->subDays(7), 35.5, 5000, 177500],
            [$ayam, $pemasokPasar, 'belanja_internal', now(), 38, 5000, 190000],
            [$telur, $pemasokAgen, 'referensi_pasar', now()->subDays(7), 1900, 60, 114000],
            [$telur, $pemasokAgen, 'belanja_internal', now(), 1800, 60, 108000],
            [$beras, $pemasokAgen, 'belanja_internal', now()->subDays(7), 14.5, 25000, 362500],
            [$beras, $pemasokAgen, 'belanja_internal', now(), 14.5, 25000, 362500],
            [$minyak, $pemasokAgen, 'belanja_internal', now()->subDays(7), 17, 10000, 170000],
            [$minyak, $pemasokAgen, 'belanja_internal', now(), 17, 10000, 170000],
        ];

        foreach ($riwayat as [$bahan, $pemasok, $sumber, $tgl, $harga, $qty, $total]) {
            RiwayatHargaBahan::query()->create([
                'bahan_id' => $bahan->bahan_id,
                'pemasok_id' => $pemasok->pemasok_id,
                'recorded_by_user_id' => $owner->user_id,
                'sumber_harga' => $sumber,
                'tanggal_catat' => $tgl->toDateString(),
                'harga_per_satuan_dasar' => $harga,
                'qty_beli' => $qty,
                'total_belanja' => $total,
            ]);
        }

        // 11. Shift aktif demo & beberapa pesanan demo
        $shift = KasirShift::query()->create([
            'user_id' => $kasir->user_id,
            'waktu_buka' => now()->startOfDay()->addHours(8),
            'kas_awal' => 200000,
            'status_shift' => 'open',
            'catatan' => 'Shift pagi demo',
        ]);

        $pelangganDemo = Pelanggan::query()->create([
            'nama_pelanggan' => 'Budi Santoso',
            'no_telepon' => '081299887766',
            'alamat_utama' => 'Jl. Malioboro No. 45, Yogyakarta',
        ]);

        // Pesanan 1: Completed hari ini (QR Meja, Tunai paid)
        $order1 = Order::query()->create([
            'nomor_order' => 'WRG-001',
            'client_order_uuid' => (string) Str::uuid(),
            'order_channel' => 'qr_meja',
            'fulfillment_method' => 'dine_in',
            'order_status' => 'completed',
            'meja_id' => $mejas[1]->meja_id,
            'pelanggan_id' => $pelangganDemo->pelanggan_id,
            'kasir_user_id' => $kasir->user_id,
            'waktu_pesan' => now()->subHours(2),
            'waktu_selesai_dapur' => now()->subHours(2)->addMinutes(12),
            'gross_amount' => 56000,
            'diskon_amount' => 0,
            'platform_fee' => 0,
            'payout_amount' => 56000,
            'catatan_umum' => 'Tidak pakai acar',
            'public_token' => Str::random(32),
        ]);

        OrderItem::query()->create([
            'order_id' => $order1->order_id,
            'menu_id' => $nasgor->menu_id,
            'varian_id' => $varNasgorSedang->varian_id,
            'qty' => 2,
            'harga_satuan' => 22000,
            'hpp_satuan' => $nasgor->fresh()->hpp_estimasi,
            'subtotal' => 44000,
        ]);
        OrderItem::query()->create([
            'order_id' => $order1->order_id,
            'menu_id' => $esteh->menu_id,
            'varian_id' => null,
            'qty' => 2,
            'harga_satuan' => 6000,
            'hpp_satuan' => $esteh->fresh()->hpp_estimasi,
            'subtotal' => 12000,
        ]);

        Payment::query()->create([
            'order_id' => $order1->order_id,
            'shift_id' => $shift->shift_id,
            'verified_by_user_id' => $kasir->user_id,
            'metode_pembayaran' => 'tunai',
            'jumlah_tagihan' => 56000,
            'uang_diterima' => 60000,
            'uang_kembalian' => 4000,
            'status_pembayaran' => 'paid',
            'waktu_bayar' => now()->subHours(2)->addMinutes(1),
        ]);

        // Pesanan 2: Preparing hari ini (GoFood platform_delivery)
        $order2 = Order::query()->create([
            'nomor_order' => 'WRG-002',
            'client_order_uuid' => (string) Str::uuid(),
            'external_order_ref' => 'GF-88210',
            'order_channel' => 'gofood',
            'fulfillment_method' => 'platform_delivery',
            'order_status' => 'preparing',
            'kasir_user_id' => $kasir->user_id,
            'waktu_pesan' => now()->subMinutes(15),
            'gross_amount' => 44000,
            'diskon_amount' => 0,
            'platform_fee' => 8800,
            'payout_amount' => 35200,
            'public_token' => Str::random(32),
        ]);

        OrderItem::query()->create([
            'order_id' => $order2->order_id,
            'menu_id' => $geprek->menu_id,
            'qty' => 2,
            'harga_satuan' => 19000,
            'hpp_satuan' => $geprek->fresh()->hpp_estimasi,
            'subtotal' => 38000,
        ]);
        OrderItem::query()->create([
            'order_id' => $order2->order_id,
            'menu_id' => $esteh->menu_id,
            'qty' => 1,
            'harga_satuan' => 6000,
            'hpp_satuan' => $esteh->fresh()->hpp_estimasi,
            'subtotal' => 6000,
        ]);

        Payment::query()->create([
            'order_id' => $order2->order_id,
            'verified_by_user_id' => $kasir->user_id,
            'metode_pembayaran' => 'saldo_platform',
            'jumlah_tagihan' => 44000,
            'status_pembayaran' => 'settled',
            'waktu_bayar' => now()->subMinutes(15),
        ]);
        });
    }
}
