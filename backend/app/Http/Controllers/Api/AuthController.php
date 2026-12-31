<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\LoginRequest;
use App\Http\Requests\RegisterWarungRequest;
use App\Models\JamOperasional;
use App\Models\KasirShift;
use App\Models\KategoriMenu;
use App\Models\User;
use App\Models\WarungSetting;
use App\Services\DefaultKomoditasService;
use App\Support\WarungContext;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    public function registerWarung(RegisterWarungRequest $request): JsonResponse
    {
        $data = $request->validated();

        [$user, $warung] = DB::transaction(function () use ($data) {
            $warung = WarungSetting::query()->create([
                'nama_warung' => $data['nama_warung'],
                'nama_pemilik' => $data['nama_pemilik'],
                'alamat' => $data['alamat'] ?? null,
                'no_hp' => $data['no_hp'],
                'is_open' => true,
                'menerima_antar' => true,
                'biaya_antar_flat' => 5000,
            ]);

            $user = User::query()->create([
                'warung_id' => $warung->id,
                'nama' => $data['nama_pemilik'],
                'username' => $data['no_hp'],
                'password_hash' => Hash::make($data['pin']),
                'role' => 'owner',
                'no_hp' => $data['no_hp'],
                'is_active' => true,
            ]);

            WarungContext::runWith($warung->id, function () use ($warung) {
                for ($hari = 1; $hari <= 7; $hari++) {
                    JamOperasional::query()->firstOrCreate(
                        ['warung_id' => $warung->id, 'hari' => $hari],
                        ['jam_buka' => '08:00:00', 'jam_tutup' => '21:00:00', 'is_libur' => false]
                    );
                }

                // Kategori awal agar warung baru bisa langsung menambah menu
                foreach (['Makanan', 'Minuman', 'Tambahan'] as $namaKategori) {
                    KategoriMenu::query()->create([
                        'warung_id' => $warung->id,
                        'nama_kategori' => $namaKategori,
                    ]);
                }
            });

            app(DefaultKomoditasService::class)->ensureForWarung($warung->id);

            return [$user, $warung];
        });

        $token = $user->createToken('dhahariyen-auth')->plainTextToken;

        return response()->json([
            'token' => $token,
            'user' => $user,
            'warung' => $warung,
        ], 201);
    }

    public function login(LoginRequest $request): JsonResponse
    {
        $data = $request->validated();

        $user = User::query()
            ->where('no_hp', $data['no_hp'])
            ->orWhere('username', $data['no_hp'])
            ->first();

        if (! $user || ! Hash::check($data['pin'], $user->password_hash)) {
            return response()->json([
                'message' => 'Nomor HP atau PIN salah.',
                'errors' => ['pin' => ['Nomor HP atau PIN tidak cocok.']],
            ], 401);
        }

        if (! $user->is_active) {
            return response()->json([
                'message' => 'Akun Anda sedang nonaktif. Hubungi pemilik warung.',
                'errors' => ['no_hp' => ['Akun nonaktif.']],
            ], 403);
        }

        $token = $user->createToken('dhahariyen-auth')->plainTextToken;

        return response()->json([
            'token' => $token,
            'user' => $user,
            'warung' => WarungSetting::query()->find($user->warung_id),
        ]);
    }

    public function logout(Request $request): JsonResponse
    {
        $request->user()?->currentAccessToken()?->delete();

        return response()->json([
            'message' => 'Berhasil keluar.',
        ]);
    }

    public function me(Request $request): JsonResponse
    {
        $user = $request->user();
        $activeShift = $user->hasRole('owner', 'kasir')
            ? KasirShift::query()
                ->where('user_id', $user->user_id)
                ->where('status_shift', 'open')
                ->latest('shift_id')
                ->first()
            : null;

        return response()->json([
            'user' => $user,
            'warung' => WarungSetting::current(),
            'active_shift' => $activeShift,
        ]);
    }
}
