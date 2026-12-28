<?php

namespace Tests\Feature;

use App\Models\KategoriMenu;
use App\Models\MenuItem;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\RekomendasiMenu;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Tests\TestCase;

class LaporanAnalitikJobTest extends TestCase
{
    use RefreshDatabase;

    public function test_laporan_dana_bersih_and_role_guards(): void
    {
        $owner = User::query()->create(['nama' => 'Owner', 'username' => '081100000001', 'password_hash' => Hash::make('123456'), 'role' => 'owner', 'no_hp' => '081100000001', 'is_active' => true]);
        $kasir = User::query()->create(['nama' => 'Kasir', 'username' => '081100000002', 'password_hash' => Hash::make('123456'), 'role' => 'kasir', 'no_hp' => '081100000002', 'is_active' => true]);

        $kat = KategoriMenu::query()->create(['nama_kategori' => 'Makanan']);
        $menu = MenuItem::query()->create(['kategori_id' => $kat->kategori_id, 'nama_menu' => 'Nasi Goreng', 'harga_dasar' => 20000, 'hpp_estimasi' => 10000, 'is_tersedia' => true]);

        $order = Order::query()->create([
            'nomor_order' => 'WRG-001',
            'client_order_uuid' => (string) Str::uuid(),
            'order_channel' => 'gofood',
            'fulfillment_method' => 'platform_delivery',
            'order_status' => 'completed',
            'waktu_pesan' => now(),
            'gross_amount' => 40000,
            'diskon_amount' => 2000,
            'platform_fee' => 8000,
            'payout_amount' => 30000,
            'public_token' => Str::random(32),
        ]);
        OrderItem::query()->create([
            'order_id' => $order->order_id,
            'menu_id' => $menu->menu_id,
            'qty' => 2,
            'harga_satuan' => 20000,
            'hpp_satuan' => 10000,
            'subtotal' => 40000,
        ]);

        // Kasir tidak boleh akses laporan omzet/analitik, tapi boleh laporan shift
        $this->actingAs($kasir, 'sanctum')->getJson('/api/v1/laporan/ringkasan')->assertStatus(403);
        $this->actingAs($kasir, 'sanctum')->getJson('/api/v1/analitik/perkiraan-mingguan')->assertStatus(403);
        $this->actingAs($kasir, 'sanctum')->getJson('/api/v1/laporan/shift')->assertOk();

        // Owner melihat dana bersih akurat
        $this->actingAs($owner, 'sanctum')
            ->getJson('/api/v1/laporan/dana-bersih?periode=hari')
            ->assertOk()
            ->assertJsonPath('data.gross_amount', 40000)
            ->assertJsonPath('data.diskon_amount', 2000)
            ->assertJsonPath('data.platform_fee', 8000)
            ->assertJsonPath('data.payout_amount', 30000);

        $this->actingAs($owner, 'sanctum')
            ->getJson('/api/v1/laporan/ringkasan?periode=hari')
            ->assertOk()
            ->assertJsonPath('data.total_hpp', 20000)
            ->assertJsonPath('data.estimasi_laba_kotor', 10000);
    }

    public function test_daily_recommendation_job_and_apply_bundling(): void
    {
        $owner = User::query()->create(['nama' => 'Owner', 'username' => '081100000009', 'password_hash' => Hash::make('123456'), 'role' => 'owner', 'no_hp' => '081100000009', 'is_active' => true]);
        $kat = KategoriMenu::query()->create(['nama_kategori' => 'Makanan']);

        $nasgor = MenuItem::query()->create(['kategori_id' => $kat->kategori_id, 'nama_menu' => 'Nasi Goreng', 'harga_dasar' => 22000, 'hpp_estimasi' => 10000, 'is_tersedia' => true]);
        $esteh = MenuItem::query()->create(['kategori_id' => $kat->kategori_id, 'nama_menu' => 'Es Teh', 'harga_dasar' => 6000, 'hpp_estimasi' => 1500, 'is_tersedia' => true]);
        $soto = MenuItem::query()->create(['kategori_id' => $kat->kategori_id, 'nama_menu' => 'Soto Ayam', 'harga_dasar' => 20000, 'hpp_estimasi' => 9000, 'is_tersedia' => true]);

        // Buat 3 pesanan yang membeli Nasi Goreng + Es Teh bersamaan di jam 19:00
        for ($i = 1; $i <= 3; $i++) {
            $o = Order::query()->create([
                'nomor_order' => "WRG-00{$i}",
                'client_order_uuid' => (string) Str::uuid(),
                'order_channel' => 'kasir_pos',
                'fulfillment_method' => 'dine_in',
                'order_status' => 'completed',
                'waktu_pesan' => now()->subDays($i)->setTime(19, 15),
                'gross_amount' => 28000,
                'diskon_amount' => 0,
                'platform_fee' => 0,
                'payout_amount' => 28000,
                'public_token' => Str::random(32),
            ]);
            OrderItem::query()->create(['order_id' => $o->order_id, 'menu_id' => $nasgor->menu_id, 'qty' => 1, 'harga_satuan' => 22000, 'hpp_satuan' => 10000, 'subtotal' => 22000]);
            OrderItem::query()->create(['order_id' => $o->order_id, 'menu_id' => $esteh->menu_id, 'qty' => 1, 'harga_satuan' => 6000, 'hpp_satuan' => 1500, 'subtotal' => 6000]);
        }

        $this->artisan('warungku:generate-rekomendasi')->assertSuccessful();

        $bundling = RekomendasiMenu::query()->where('jenis_rekomendasi', 'bundling')->first();
        $this->assertNotNull($bundling);
        $this->assertEquals(1.0, (float) $bundling->skor_kepercayaan);
        $this->assertDatabaseHas('rekomendasi_menu', ['jenis_rekomendasi' => 'waktu_promosi']);
        $this->assertDatabaseHas('rekomendasi_menu', [
            'jenis_rekomendasi' => 'evaluasi_kurang_laku',
            'menu_utama_id' => $soto->menu_id,
        ]);

        // Terapkan rekomendasi bundling menjadi draf paket bundling
        $this->actingAs($owner, 'sanctum')
            ->patchJson("/api/v1/rekomendasi/{$bundling->rekomendasi_id}", [
                'status' => 'diterapkan',
                'buat_draf_bundling' => true,
            ])
            ->assertOk()
            ->assertJsonPath('data.status', 'diterapkan')
            ->assertJsonPath('draft_bundling.is_bundling', true)
            ->assertJsonPath('draft_bundling.hpp_estimasi', 11500);

        // Perkiraan mingguan memiliki label Perkiraan
        $this->actingAs($owner, 'sanctum')
            ->getJson('/api/v1/analitik/perkiraan-mingguan')
            ->assertOk()
            ->assertJsonPath('data.label', 'Perkiraan');
    }
}
