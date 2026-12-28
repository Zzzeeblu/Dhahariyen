<?php

namespace Tests\Feature;

use App\Models\JamOperasional;
use App\Models\KategoriMenu;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\MenuVarian;
use App\Models\Order;
use App\Models\User;
use App\Models\WarungSetting;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Tests\TestCase;

class OrderPaymentShiftDeliveryPublicTest extends TestCase
{
    use RefreshDatabase;

    private User $owner;

    private User $kasir;

    private User $dapur;

    private User $kurir;

    private MenuItem $menu;

    private MenuVarian $varian;

    private Meja $meja;

    protected function setUp(): void
    {
        parent::setUp();

        WarungSetting::query()->create([
            'nama_warung' => 'Warung Bu Sari',
            'nama_pemilik' => 'Bu Sari',
            'alamat' => 'Jl. Merdeka 12',
            'no_hp' => '081234567890',
            'is_open' => true,
            'menerima_antar' => true,
            'biaya_antar_flat' => 5000,
        ]);

        for ($h = 1; $h <= 7; $h++) {
            JamOperasional::query()->create([
                'hari' => $h,
                'jam_buka' => '08:00:00',
                'jam_tutup' => '21:00:00',
                'is_libur' => false,
            ]);
        }

        $pin = Hash::make('123456');
        $this->owner = User::query()->create(['nama' => 'Owner', 'username' => '081111111111', 'password_hash' => $pin, 'role' => 'owner', 'no_hp' => '081111111111', 'is_active' => true]);
        $this->kasir = User::query()->create(['nama' => 'Kasir', 'username' => '082222222222', 'password_hash' => $pin, 'role' => 'kasir', 'no_hp' => '082222222222', 'is_active' => true]);
        $this->dapur = User::query()->create(['nama' => 'Dapur', 'username' => '083333333333', 'password_hash' => $pin, 'role' => 'dapur', 'no_hp' => '083333333333', 'is_active' => true]);
        $this->kurir = User::query()->create(['nama' => 'Kurir', 'username' => '084444444444', 'password_hash' => $pin, 'role' => 'kurir', 'no_hp' => '084444444444', 'is_active' => true]);

        $kat = KategoriMenu::query()->create(['nama_kategori' => 'Makanan']);
        $this->menu = MenuItem::query()->create([
            'kategori_id' => $kat->kategori_id,
            'nama_menu' => 'Nasi Goreng Spesial',
            'harga_dasar' => 22000,
            'hpp_estimasi' => 11000,
            'is_tersedia' => true,
        ]);
        $this->varian = MenuVarian::query()->create([
            'menu_id' => $this->menu->menu_id,
            'nama_varian' => 'Extra Telur',
            'tambahan_harga' => 4000,
            'is_tersedia' => true,
        ]);
        $this->meja = Meja::query()->create([
            'nomor_meja' => 'Meja 01',
            'kode_qr' => 'MEJA-01',
            'kapasitas' => 4,
            'status_meja' => 'tersedia',
        ]);
    }

    public function test_order_idempotency_server_pricing_and_status_transitions(): void
    {
        $uuid = (string) Str::uuid();
        $payload = [
            'client_order_uuid' => $uuid,
            'order_channel' => 'kasir_pos',
            'fulfillment_method' => 'dine_in',
            'meja_id' => $this->meja->meja_id,
            'diskon_amount' => 2000,
            'items' => [
                [
                    'menu_id' => $this->menu->menu_id,
                    'varian_id' => $this->varian->varian_id,
                    'qty' => 2,
                    'harga_satuan' => 1, // Harus diabaikan server!
                ],
            ],
        ];

        // Server menghitung: (22.000 + 4.000) * 2 = 52.000, payout = 50.000
        $res1 = $this->actingAs($this->kasir, 'sanctum')
            ->postJson('/api/v1/orders', $payload)
            ->assertStatus(201)
            ->assertJsonPath('data.nomor_order', 'WRG-001')
            ->assertJsonPath('data.gross_amount', 52000)
            ->assertJsonPath('data.payout_amount', 50000)
            ->assertJsonPath('idempotent_replayed', false);

        // Request ulang UUID yang sama -> mengembalikan order yang sama, tidak duplikat
        $res2 = $this->actingAs($this->kasir, 'sanctum')
            ->postJson('/api/v1/orders', $payload)
            ->assertOk()
            ->assertJsonPath('data.order_id', $res1->json('data.order_id'))
            ->assertJsonPath('idempotent_replayed', true);

        $this->assertDatabaseCount('orders', 1);
        $orderId = $res1->json('data.order_id');

        // Transisi tidak sah: pending -> ready ditolak 422
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/transisi", ['order_status' => 'ready'])
            ->assertStatus(422);

        // pending -> accepted (oleh kasir)
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/transisi", ['order_status' => 'accepted'])
            ->assertOk()
            ->assertJsonPath('data.order_status', 'accepted');

        // Dapur melihat order accepted, dan bisa ubah ke preparing & ready
        $this->actingAs($this->dapur, 'sanctum')
            ->getJson('/api/v1/orders')
            ->assertOk()
            ->assertJsonCount(1, 'data');

        $this->actingAs($this->dapur, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/transisi", ['order_status' => 'preparing'])
            ->assertOk();

        // Dapur dilarang menyelesaikan ke completed (403)
        $this->actingAs($this->dapur, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/transisi", ['order_status' => 'completed'])
            ->assertStatus(403);

        // Dapur ubah ke ready -> waktu_selesai_dapur terisi
        $this->actingAs($this->dapur, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/transisi", ['order_status' => 'ready'])
            ->assertOk();

        $this->assertNotNull(Order::query()->find($orderId)->waktu_selesai_dapur);

        // Cancel dari ready ditolak 422
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/cancel", ['alasan' => 'Batal telat'])
            ->assertStatus(422);

        // ready -> completed oleh kasir
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/transisi", ['order_status' => 'completed'])
            ->assertOk()
            ->assertJsonPath('data.order_status', 'completed');
    }

    public function test_cash_payment_change_and_shift_reconciliation(): void
    {
        $orderRes = $this->actingAs($this->kasir, 'sanctum')
            ->postJson('/api/v1/orders', [
                'client_order_uuid' => (string) Str::uuid(),
                'order_channel' => 'kasir_pos',
                'fulfillment_method' => 'takeaway',
                'items' => [['menu_id' => $this->menu->menu_id, 'qty' => 2]],
            ])->assertStatus(201);

        $orderId = $orderRes->json('data.order_id'); // 44.000

        // Tunai tanpa shift terbuka ditolak 422
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/payments", [
                'metode_pembayaran' => 'tunai',
                'uang_diterima' => 50000,
            ])->assertStatus(422);

        // Buka shift kas_awal 100.000
        $shiftRes = $this->actingAs($this->kasir, 'sanctum')
            ->postJson('/api/v1/shifts/open', ['kas_awal' => 100000])
            ->assertStatus(201);
        $shiftId = $shiftRes->json('data.shift_id');

        // Bayar tunai kurang ditolak 422
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/payments", [
                'metode_pembayaran' => 'tunai',
                'uang_diterima' => 40000,
            ])->assertStatus(422);

        // Bayar tunai 50.000 -> kembalian 6.000
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/orders/{$orderId}/payments", [
                'metode_pembayaran' => 'tunai',
                'uang_diterima' => 50000,
            ])
            ->assertStatus(201)
            ->assertJsonPath('data.jumlah_tagihan', 44000)
            ->assertJsonPath('data.uang_kembalian', 6000)
            ->assertJsonPath('data.shift_id', $shiftId)
            ->assertJsonPath('data.status_pembayaran', 'paid');

        // Tutup shift: sistem = 100.000 + 44.000 = 144.000, aktual = 145.000 -> selisih +1.000
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/shifts/{$shiftId}/close", [
                'kas_akhir_aktual' => 145000,
                'catatan' => 'Kelebihan koin Rp 1.000',
            ])
            ->assertOk()
            ->assertJsonPath('data.kas_akhir_sistem', 144000)
            ->assertJsonPath('data.selisih_kas', 1000)
            ->assertJsonPath('data.status_shift', 'closed');
    }

    public function test_public_endpoints_qris_claim_verify_and_kurir_delivery(): void
    {
        // QR tidak valid -> 404
        $this->getJson('/api/v1/public/meja/TIDAK-ADA')->assertStatus(404);

        // Meja valid -> kembalikan menu tanpa HPP
        $this->getJson('/api/v1/public/meja/MEJA-01')
            ->assertOk()
            ->assertJsonPath('data.meja.kode_qr', 'MEJA-01')
            ->assertJsonMissingPath('data.menu.0.hpp_estimasi');

        // Pelanggan buat pesanan self_delivery + QRIS
        $pubOrder = $this->postJson('/api/v1/public/orders', [
            'kode_qr' => 'MEJA-01',
            'client_order_uuid' => (string) Str::uuid(),
            'fulfillment_method' => 'self_delivery',
            'metode_pembayaran' => 'qris',
            'nama_pelanggan' => 'Siti Aminah',
            'no_telepon' => '081234500000',
            'alamat_pengantaran' => 'Jl. Kaliurang KM 5',
            'no_hp_penerima' => '081234500000',
            'items' => [['menu_id' => $this->menu->menu_id, 'qty' => 1]],
        ])->assertStatus(201);

        $nomor = $pubOrder->json('data.nomor_order');
        $token = $pubOrder->json('data.public_token');
        $paymentId = $pubOrder->json('data.payment.payment_id');
        $orderId = $pubOrder->json('data.order_id');

        $this->assertEquals(27000, $pubOrder->json('data.total_bayar')); // 22.000 + 5.000 ongkir

        // Akses status & nota tanpa token ditolak 403
        $this->getJson("/api/v1/public/orders/{$nomor}")->assertStatus(403);
        $this->getJson("/api/v1/public/orders/{$nomor}/nota?token=salah")->assertStatus(403);

        // Klaim bayar QRIS tanpa bukti ditolak 422
        $this->postJson("/api/v1/public/orders/{$nomor}/klaim-bayar", ['token' => $token])
            ->assertStatus(422);

        // Verifikasi kasir tanpa bukti ditolak 422
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/payments/{$paymentId}/verify")
            ->assertStatus(422);

        $tinyPngUri = 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==';

        // Klaim bayar QRIS dengan bukti -> mengisi klaim_bayar_at & bukti, status tetap unpaid!
        $this->postJson("/api/v1/public/orders/{$nomor}/klaim-bayar", [
            'token' => $token,
            'bukti_pembayaran_data_url' => $tinyPngUri,
        ])
            ->assertOk()
            ->assertJsonPath('data.status_pembayaran', 'unpaid')
            ->assertJsonPath('data.bukti_pembayaran_url', $tinyPngUri);

        $this->assertNotNull(
            $this->getJson("/api/v1/public/orders/{$nomor}?token={$token}")
                ->assertOk()
                ->json('data.payment.klaim_bayar_at')
        );

        // Kasir memverifikasi pembayaran QRIS setelah ada bukti -> status menjadi paid
        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/payments/{$paymentId}/verify")
            ->assertOk()
            ->assertJsonPath('data.status_pembayaran', 'paid');

        // Cek nota dengan token valid
        $this->getJson("/api/v1/public/orders/{$nomor}/nota?token={$token}")
            ->assertOk()
            ->assertJsonPath('data.status_pembayaran', 'paid')
            ->assertJsonPath('data.total_bayar', 27000);

        // Kurir hanya melihat pengantaran yang ditugaskan padanya
        $this->actingAs($this->kurir, 'sanctum')
            ->getJson('/api/v1/deliveries')
            ->assertOk()
            ->assertJsonCount(0, 'data');

        $deliveryId = Order::query()->find($orderId)->delivery->delivery_id;

        $this->actingAs($this->kasir, 'sanctum')
            ->postJson("/api/v1/deliveries/{$deliveryId}/assign", ['kurir_user_id' => $this->kurir->user_id])
            ->assertOk()
            ->assertJsonPath('data.delivery_status', 'assigned');

        $this->actingAs($this->kurir, 'sanctum')
            ->getJson('/api/v1/deliveries')
            ->assertOk()
            ->assertJsonCount(1, 'data');

        $this->actingAs($this->kurir, 'sanctum')
            ->postJson("/api/v1/deliveries/{$deliveryId}/status", ['delivery_status' => 'delivered'])
            ->assertOk()
            ->assertJsonPath('data.delivery_status', 'delivered');

        // Kurir ditolak akses GET /orders
        $this->actingAs($this->kurir, 'sanctum')
            ->getJson('/api/v1/orders')
            ->assertStatus(403);
    }
}
