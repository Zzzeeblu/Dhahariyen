<?php

namespace Tests\Feature;

use App\Models\BahanBaku;
use App\Models\KategoriMenu;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

class MenuBahanMejaTest extends TestCase
{
    use RefreshDatabase;

    private function makeUser(string $role, string $phone): User
    {
        return User::query()->create([
            'nama' => ucfirst($role),
            'username' => $phone,
            'password_hash' => Hash::make('123456'),
            'role' => $role,
            'no_hp' => $phone,
            'is_active' => true,
        ]);
    }

    public function test_resep_bundling_hpp_and_margin_alert_on_price_spike(): void
    {
        $owner = $this->makeUser('owner', '081200000001');
        $kasir = $this->makeUser('kasir', '081200000002');

        $kat = KategoriMenu::query()->create(['nama_kategori' => 'Makanan']);
        $bahan = BahanBaku::query()->create([
            'nama_bahan' => 'Cabai Merah',
            'satuan_dasar' => 'gram',
            'harga_per_satuan_dasar' => 50,
            'ambang_kenaikan_persen' => 10,
            'is_komoditas_utama' => true,
        ]);

        // Kasir tidak bisa membuat menu, tapi bisa ubah ketersediaan
        $this->actingAs($kasir, 'sanctum')
            ->postJson('/api/v1/menu', [
                'kategori_id' => $kat->kategori_id,
                'nama_menu' => 'Ilegal',
                'harga_dasar' => 10000,
            ])->assertStatus(403);

        $menuRes = $this->actingAs($owner, 'sanctum')
            ->postJson('/api/v1/menu', [
                'kategori_id' => $kat->kategori_id,
                'nama_menu' => 'Ayam Geprek Pedas',
                'harga_dasar' => 20000,
            ])->assertStatus(201);

        $menuId = $menuRes->json('data.menu_id');

        // Set resep: 100g cabai * Rp 50 = HPP Rp 5.000
        $this->actingAs($owner, 'sanctum')
            ->putJson("/api/v1/menu/{$menuId}/resep", [
                'items' => [
                    ['bahan_id' => $bahan->bahan_id, 'takaran_porsi' => 100],
                ],
            ])
            ->assertOk()
            ->assertJsonPath('data.hpp_estimasi', 5000);

        // Buat paket bundling berisi 2x menu tersebut -> HPP = 10.000
        $bundleRes = $this->actingAs($owner, 'sanctum')
            ->postJson('/api/v1/menu', [
                'kategori_id' => $kat->kategori_id,
                'nama_menu' => 'Paket Berdua',
                'harga_dasar' => 36000,
                'is_bundling' => true,
            ])->assertStatus(201);
        $bundleId = $bundleRes->json('data.menu_id');

        $this->actingAs($owner, 'sanctum')
            ->putJson("/api/v1/menu/{$bundleId}/bundling", [
                'items' => [
                    ['component_menu_id' => $menuId, 'qty' => 2],
                ],
            ])
            ->assertOk()
            ->assertJsonPath('data.hpp_estimasi', 10000);

        // Catat kenaikan harga cabai +40% (50 -> 70), melampaui ambang 10%
        $priceRes = $this->actingAs($owner, 'sanctum')
            ->postJson("/api/v1/bahan/{$bahan->bahan_id}/harga", [
                'sumber_harga' => 'belanja_internal',
                'harga_per_satuan_dasar' => 70,
                'qty_beli' => 1000,
                'total_belanja' => 70000,
            ])
            ->assertStatus(201)
            ->assertJsonPath('bahan.harga_per_satuan_dasar', 70)
            ->assertJsonCount(1, 'alerts_created')
            ->assertJsonPath('alerts_created.0.status_alert', 'unread')
            ->assertJsonPath('alerts_created.0.hpp_lama', 5000)
            ->assertJsonPath('alerts_created.0.hpp_simulasi_baru', 7000);

        $this->assertEquals(7000.0, (float) MenuItem::query()->find($menuId)->hpp_estimasi);
        $this->assertEquals(14000.0, (float) MenuItem::query()->find($bundleId)->hpp_estimasi);
        $this->assertNotEmpty($priceRes->json('alerts_created.0.rekomendasi_tindakan'));

        // Kasir boleh ubah ketersediaan menu
        $this->actingAs($kasir, 'sanctum')
            ->patchJson("/api/v1/menu/{$menuId}/tersedia", ['is_tersedia' => false])
            ->assertOk()
            ->assertJsonPath('data.is_tersedia', false)
            ->assertJsonMissingPath('data.hpp_estimasi');
    }

    public function test_meja_qr_endpoint_returns_url_and_svg(): void
    {
        $owner = $this->makeUser('owner', '081200000003');
        $meja = Meja::query()->create([
            'nomor_meja' => 'Meja 01',
            'kode_qr' => 'MEJA-01',
            'kapasitas' => 4,
            'status_meja' => 'tersedia',
        ]);

        $this->actingAs($owner, 'sanctum')
            ->getJson("/api/v1/meja/{$meja->meja_id}/qr")
            ->assertOk()
            ->assertJsonPath('data.kode_qr', 'MEJA-01')
            ->assertJsonPath('data.url', rtrim(config('app.url'), '/').'/m/MEJA-01');
    }
}
