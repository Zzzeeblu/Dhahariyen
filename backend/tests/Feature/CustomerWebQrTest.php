<?php

namespace Tests\Feature;

use App\Models\JamOperasional;
use App\Models\KategoriMenu;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\MenuVarian;
use App\Models\WarungSetting;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Tests\TestCase;

class CustomerWebQrTest extends TestCase
{
    use RefreshDatabase;

    private WarungSetting $warung;

    private Meja $meja;

    private MenuItem $menu;

    protected function setUp(): void
    {
        parent::setUp();

        $this->warung = WarungSetting::query()->create([
            'nama_warung' => 'Warung Makan Bu Sari',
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

        $this->meja = Meja::query()->create([
            'nomor_meja' => 'Meja 01',
            'kode_qr' => 'MEJA-01',
            'kapasitas' => 4,
            'status_meja' => 'tersedia',
        ]);

        $kat = KategoriMenu::query()->create(['nama_kategori' => 'Makanan']);
        $this->menu = MenuItem::query()->create([
            'kategori_id' => $kat->kategori_id,
            'nama_menu' => 'Nasi Goreng Spesial',
            'deskripsi' => 'Lezat',
            'harga_dasar' => 22000,
            'hpp_estimasi' => 11111,
            'is_tersedia' => true,
        ]);
        MenuVarian::query()->create([
            'menu_id' => $this->menu->menu_id,
            'nama_varian' => 'Extra Telur',
            'tambahan_harga' => 4000,
            'is_tersedia' => true,
        ]);
    }

    public function test_invalid_qr_inactive_meja_and_closed_warung_views(): void
    {
        $this->get('/m/TIDAK-ADA')
            ->assertStatus(404)
            ->assertSee('Kode QR Meja Tidak Valid');

        Meja::query()->create([
            'nomor_meja' => 'Meja 99',
            'kode_qr' => 'MEJA-99',
            'kapasitas' => 4,
            'status_meja' => 'nonaktif',
        ]);
        $this->get('/m/MEJA-99')
            ->assertStatus(422)
            ->assertSee('Meja Sedang Tidak Aktif');

        $this->warung->update(['is_open' => false]);
        $this->get('/m/MEJA-01')
            ->assertOk()
            ->assertSee('Warung Sedang Tutup')
            ->assertSee('Jadwal Jam Buka');
    }

    public function test_menu_hides_hpp_and_order_pages_require_public_token(): void
    {
        $this->get('/m/MEJA-01')
            ->assertOk()
            ->assertSee('Warung Makan Bu Sari')
            ->assertSee('Nasi Goreng Spesial')
            ->assertDontSee('hpp_estimasi')
            ->assertDontSee('11111');

        $uuid = (string) Str::uuid();
        $res = $this->postJson('/api/v1/public/orders', [
            'kode_qr' => 'MEJA-01',
            'client_order_uuid' => $uuid,
            'fulfillment_method' => 'dine_in',
            'metode_pembayaran' => 'qris',
            'nama_pelanggan' => 'Rina',
            'items' => [['menu_id' => $this->menu->menu_id, 'qty' => 2]],
        ])->assertStatus(201);

        // Idempotensi
        $this->postJson('/api/v1/public/orders', [
            'kode_qr' => 'MEJA-01',
            'client_order_uuid' => $uuid,
            'fulfillment_method' => 'dine_in',
            'metode_pembayaran' => 'qris',
            'nama_pelanggan' => 'Rina',
            'items' => [['menu_id' => $this->menu->menu_id, 'qty' => 2]],
        ])->assertOk()->assertJsonPath('idempotent_replayed', true);

        $nomor = $res->json('data.nomor_order');
        $token = $res->json('data.public_token');

        // Tanpa token ditolak 403
        $this->get("/m/MEJA-01/bayar/{$nomor}")->assertStatus(403);
        $this->get("/m/MEJA-01/status/{$nomor}")->assertStatus(403);
        $this->get("/m/MEJA-01/nota/{$nomor}?token=salah")->assertStatus(403);

        // Dengan token valid: halaman bayar, status, nota tampil
        $this->get("/m/MEJA-01/bayar/{$nomor}?token={$token}")
            ->assertOk()
            ->assertSee('Bayar QRIS')
            ->assertSee('Rp 44.000');

        $this->postJson("/api/v1/public/orders/{$nomor}/klaim-bayar", ['token' => $token])
            ->assertOk()
            ->assertJsonPath('data.status_pembayaran', 'unpaid');

        $this->get("/m/MEJA-01/status/{$nomor}?token={$token}")
            ->assertOk()
            ->assertSee("Pesanan {$nomor}");

        $this->get("/m/MEJA-01/nota/{$nomor}?token={$token}")
            ->assertOk()
            ->assertSee('Nota Digital')
            ->assertSee('Unduh Nota (PDF)');

        $this->get("/m/MEJA-01/nota/{$nomor}/pdf?token={$token}")
            ->assertOk()
            ->assertHeader('Content-Type', 'application/pdf');
        $this->get("/m/MEJA-01/nota/{$nomor}/pdf?token=salah")->assertStatus(403);
    }
}
