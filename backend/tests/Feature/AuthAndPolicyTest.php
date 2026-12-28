<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\WarungSetting;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\RateLimiter;
use Tests\TestCase;

class AuthAndPolicyTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        RateLimiter::clear('081234567890|127.0.0.1');
    }

    public function test_register_warung_creates_owner_settings_and_jam_operasional(): void
    {
        $res = $this->postJson('/api/v1/auth/register-warung', [
            'nama_warung' => 'Warung Nusantara',
            'nama_pemilik' => 'Pak Budi',
            'no_hp' => '0812-1111-2222',
            'pin' => '654321',
            'alamat' => 'Jl. Sudirman No. 1',
        ]);

        $res->assertStatus(201)
            ->assertJsonPath('user.role', 'owner')
            ->assertJsonPath('user.username', '081211112222')
            ->assertJsonPath('warung.nama_warung', 'Warung Nusantara')
            ->assertJsonStructure(['token', 'user', 'warung']);

        $this->assertDatabaseCount('warung_settings', 1);
        $this->assertDatabaseCount('jam_operasional', 7);

        // Multi-warung: pendaftaran warung kedua berhasil dengan data terisolasi
        $res2 = $this->postJson('/api/v1/auth/register-warung', [
            'nama_warung' => 'Warung Kedua',
            'nama_pemilik' => 'Lainnya',
            'no_hp' => '081299990000',
            'pin' => '123456',
        ]);

        $res2->assertStatus(201)
            ->assertJsonPath('user.role', 'owner')
            ->assertJsonPath('warung.nama_warung', 'Warung Kedua');

        $this->assertDatabaseCount('warung_settings', 2);
        $this->assertDatabaseCount('jam_operasional', 14);

        // Login ke warung kedua mengembalikan profil Warung Kedua
        $this->postJson('/api/v1/auth/login', [
            'no_hp' => '081299990000',
            'pin' => '123456',
        ])->assertOk()->assertJsonPath('warung.nama_warung', 'Warung Kedua');

        // Isolasi data: warung kedua hanya melihat user miliknya sendiri
        $this->withToken($res2->json('token'))
            ->getJson('/api/v1/users')
            ->assertOk()
            ->assertJsonCount(1, 'data');
    }

    public function test_login_rate_limit_and_me_and_logout(): void
    {
        $owner = User::query()->create([
            'nama' => 'Bu Sari',
            'username' => '081234567890',
            'password_hash' => Hash::make('123456'),
            'role' => 'owner',
            'no_hp' => '081234567890',
            'is_active' => true,
        ]);

        WarungSetting::query()->create([
            'nama_warung' => 'Warung Bu Sari',
            'nama_pemilik' => 'Bu Sari',
            'no_hp' => '081234567890',
            'is_open' => true,
        ]);

        // 5 percobaan salah, ke-6 kena throttle 429
        for ($i = 0; $i < 5; $i++) {
            $this->postJson('/api/v1/auth/login', [
                'no_hp' => '081234567890',
                'pin' => '000000',
            ])->assertStatus(401);
        }

        $this->postJson('/api/v1/auth/login', [
            'no_hp' => '081234567890',
            'pin' => '123456',
        ])->assertStatus(429);

        // Login sukses dengan akun lain atau setelah clear limiter
        $token = $owner->createToken('test')->plainTextToken;

        $this->withToken($token)
            ->getJson('/api/v1/me')
            ->assertOk()
            ->assertJsonPath('user.user_id', $owner->user_id);

        $this->withToken($token)
            ->postJson('/api/v1/auth/logout')
            ->assertOk();
    }

    public function test_only_owner_can_manage_users_and_warung_settings(): void
    {
        $owner = User::query()->create([
            'nama' => 'Bu Sari',
            'username' => '081234567890',
            'password_hash' => Hash::make('123456'),
            'role' => 'owner',
            'no_hp' => '081234567890',
            'is_active' => true,
        ]);

        $kasir = User::query()->create([
            'nama' => 'Mbak Rina',
            'username' => '085790123344',
            'password_hash' => Hash::make('123456'),
            'role' => 'kasir',
            'no_hp' => '085790123344',
            'is_active' => true,
        ]);

        WarungSetting::query()->create([
            'nama_warung' => 'Warung Bu Sari',
            'nama_pemilik' => 'Bu Sari',
            'no_hp' => '081234567890',
            'is_open' => true,
        ]);

        // Kasir ditolak akses CRUD staf & ubah status warung
        $this->actingAs($kasir, 'sanctum')
            ->getJson('/api/v1/users')
            ->assertStatus(403);

        $this->actingAs($kasir, 'sanctum')
            ->putJson('/api/v1/warung/status', ['is_open' => false])
            ->assertStatus(403);

        // Owner diizinkan tambah staf, reset PIN, dan toggle aktif
        $createRes = $this->actingAs($owner, 'sanctum')
            ->postJson('/api/v1/users', [
                'nama' => 'Kurir Baru',
                'no_hp' => '081999887766',
                'role' => 'kurir',
                'pin' => '112233',
            ])
            ->assertStatus(201)
            ->assertJsonPath('data.role', 'kurir');

        $newId = $createRes->json('data.user_id');

        $this->actingAs($owner, 'sanctum')
            ->postJson("/api/v1/users/{$newId}/reset-pin", ['pin' => '654321'])
            ->assertOk();

        $this->actingAs($owner, 'sanctum')
            ->patchJson("/api/v1/users/{$newId}/active", ['is_active' => false])
            ->assertOk()
            ->assertJsonPath('data.is_active', false);

        $this->actingAs($owner, 'sanctum')
            ->putJson('/api/v1/warung/status', ['is_open' => false])
            ->assertOk()
            ->assertJsonPath('data.is_open', false);
    }
}
