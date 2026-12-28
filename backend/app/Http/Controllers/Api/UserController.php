<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\ResetPinRequest;
use App\Http\Requests\StoreUserRequest;
use App\Http\Requests\UpdateUserRequest;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        Gate::authorize('viewAny', User::class);

        return response()->json([
            'data' => User::query()
                ->where('warung_id', $request->user()->warung_id)
                ->orderBy('user_id')
                ->get(),
        ]);
    }

    public function store(StoreUserRequest $request): JsonResponse
    {
        Gate::authorize('create', User::class);

        $data = $request->validated();

        $user = User::query()->create([
            'warung_id' => $request->user()->warung_id,
            'nama' => $data['nama'],
            'username' => $data['no_hp'],
            'password_hash' => Hash::make($data['pin']),
            'role' => $data['role'],
            'no_hp' => $data['no_hp'],
            'is_active' => $data['is_active'] ?? true,
        ]);

        return response()->json(['data' => $user], 201);
    }

    public function show(User $user): JsonResponse
    {
        Gate::authorize('view', $user);

        return response()->json(['data' => $user]);
    }

    public function update(UpdateUserRequest $request, User $user): JsonResponse
    {
        Gate::authorize('update', $user);

        $data = $request->validated();
        if (isset($data['no_hp'])) {
            $data['username'] = $data['no_hp'];
        }

        $user->update($data);

        return response()->json(['data' => $user->fresh()]);
    }

    public function destroy(Request $request, User $user): JsonResponse
    {
        Gate::authorize('delete', $user);

        if ($user->role === 'owner' && User::query()->where('warung_id', $user->warung_id)->where('role', 'owner')->count() <= 1) {
            return response()->json([
                'message' => 'Tidak dapat menghapus pemilik terakhir.',
                'errors' => ['user' => ['Minimal harus ada satu akun owner.']],
            ], 422);
        }

        $user->tokens()->delete();
        $user->delete();

        return response()->json(['message' => 'Staf berhasil dihapus.']);
    }

    public function resetPin(ResetPinRequest $request, User $user): JsonResponse
    {
        Gate::authorize('update', $user);

        $user->update([
            'password_hash' => Hash::make($request->validated()['pin']),
        ]);

        return response()->json([
            'message' => 'PIN berhasil diperbarui.',
            'data' => $user->fresh(),
        ]);
    }

    public function toggleActive(Request $request, User $user): JsonResponse
    {
        Gate::authorize('update', $user);

        $data = $request->validate([
            'is_active' => ['required', 'boolean'],
        ]);

        if ($user->user_id === $request->user()->user_id && ! $data['is_active']) {
            return response()->json([
                'message' => 'Tidak dapat menonaktifkan akun sendiri.',
                'errors' => ['is_active' => ['Akun yang sedang dipakai tidak boleh dinonaktifkan.']],
            ], 422);
        }

        $user->update(['is_active' => $data['is_active']]);
        if (! $data['is_active']) {
            $user->tokens()->delete();
        }

        return response()->json(['data' => $user->fresh()]);
    }
}
