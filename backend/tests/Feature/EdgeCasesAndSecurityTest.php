<?php

namespace Tests\Feature;

use App\Models\BahanBaku;
use App\Models\Delivery;
use App\Models\KategoriMenu;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\Pelanggan;
use App\Models\User;
use App\Models\WarungSetting;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Tests\TestCase;

class EdgeCasesAndSecurityTest extends TestCase
{
    use RefreshDatabase;

    public function test_sensitive_customer_and_delivery_fields_are_encrypted_at_rest(): void
    {
        $pelanggan = Pelanggan::query()->create([
            'nama_pelanggan' => 'Rahasia',
            'no_telepon' => '081299998888',
            'alamat_utama' => 'Jl. Rahasia No. 99',
        ]);

        $raw = DB::table('pelanggan')->where('pelanggan_id', $pelanggan->pelanggan_id)->first();
        $this->assertNotEquals('081299998888', $raw->no_telepon);
        $this->assertNotEquals('Jl. Rahasia No. 99', $raw->alamat_utama);
        $this->assertEquals('081299998888', $pelanggan->fresh()->no_telepon);
        $this->assertEquals('Jl. Rahasia No. 99', $pelanggan->fresh()->alamat_utama);
    }

    public function test_public_endpoints_reject_inactive_meja_and_closed_warung(): void
    {
        $warung = WarungSetting::query()->create([
            'nama_warung' => 'Warung Uji',
            'nama_pemilik' => 'Pemilik',
            'no_hp' => '081200001111',
            'is_open' => false,
            'menerima_antar' => true,
            'biaya_antar_flat' => 5000,
        ]);

        $mejaNonaktif = Meja::query()->create([
            'nomor_meja' => 'Meja 99',
            'kode_qr' => 'MEJA-99',
            'kapasitas' => 4,
            'status_meja' => 'nonaktif',
        ]);

        $mejaAktif = Meja::query()->create([
            'nomor_meja' => 'Meja 01',
            'kode_qr' => 'MEJA-01',
            'kapasitas' => 4,
            'status_meja' => 'tersedia',
        ]);

        $kat = KategoriMenu::query()->create(['nama_kategori' => 'Makanan']);
        $menu = MenuItem::query()->create([
            'kategori_id' => $kat->kategori_id,
            'nama_menu' => 'Soto',
            'harga_dasar' => 20000,
            'is_tersedia' => true,
        ]);

        // Meja nonaktif ditolak 422
        $this->getJson('/api/v1/public/meja/'.$mejaNonaktif->kode_qr)->assertStatus(422);

        // Warung tutup menolak pesanan baru 422
        $this->postJson('/api/v1/public/orders', [
            'kode_qr' => $mejaAktif->kode_qr,
            'client_order_uuid' => (string) Str::uuid(),
            'fulfillment_method' => 'dine_in',
            'metode_pembayaran' => 'tunai',
            'nama_pelanggan' => 'Andi',
            'items' => [['menu_id' => $menu->menu_id, 'qty' => 1]],
        ])->assertStatus(422);

        // Buka warung, tetapi kirim expected_harga_satuan usang -> ditolak 422
        $warung->update(['is_open' => true]);
        $this->postJson('/api/v1/public/orders', [
            'kode_qr' => $mejaAktif->kode_qr,
            'client_order_uuid' => (string) Str::uuid(),
            'fulfillment_method' => 'dine_in',
            'metode_pembayaran' => 'tunai',
            'nama_pelanggan' => 'Andi',
            'items' => [['menu_id' => $menu->menu_id, 'qty' => 1, 'expected_harga_satuan' => 15000]],
        ])->assertStatus(422);
    }

    public function test_csv_import_referensi_pasar_updates_price(): void
    {
        $owner = User::query()->create([
            'nama' => 'Owner',
            'username' => '081200002222',
            'password_hash' => Hash::make('123456'),
            'role' => 'owner',
            'no_hp' => '081200002222',
            'is_active' => true,
        ]);

        $bahan = BahanBaku::query()->create([
            'nama_bahan' => 'Beras Medium',
            'satuan_dasar' => 'gram',
            'harga_per_satuan_dasar' => 14,
            'ambang_kenaikan_persen' => 10,
            'is_komoditas_utama' => true,
        ]);

        $csv = "bahan_id,tanggal_catat,harga_per_satuan_dasar\n{$bahan->bahan_id},2026-12-17,16.5\n";
        $file = UploadedFile::fake()->createWithContent('harga_pasar.csv', $csv);

        $this->actingAs($owner, 'sanctum')
            ->post('/api/v1/bahan/import-harga-csv', ['file' => $file], ['Accept' => 'application/json'])
            ->assertOk()
            ->assertJsonPath('imported', 1);

        $this->assertEquals(16.5, (float) $bahan->fresh()->harga_per_satuan_dasar);
        $this->assertDatabaseHas('riwayat_harga_bahan', [
            'bahan_id' => $bahan->bahan_id,
            'sumber_harga' => 'referensi_pasar',
        ]);
    }
}
