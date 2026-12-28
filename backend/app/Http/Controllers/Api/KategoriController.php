<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\KategoriMenu;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;

class KategoriController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json([
            'data' => KategoriMenu::query()
                ->withCount('menuItems')
                ->orderBy('kategori_id')
                ->get(),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        Gate::authorize('manage-kategori');

        $data = $request->validate([
            'nama_kategori' => ['required', 'string', 'max:100'],
            'deskripsi' => ['nullable', 'string', 'max:500'],
        ]);

        $kategori = KategoriMenu::query()->create($data);

        return response()->json(['data' => $kategori], 201);
    }

    public function update(Request $request, KategoriMenu $kategori): JsonResponse
    {
        Gate::authorize('manage-kategori');

        $data = $request->validate([
            'nama_kategori' => ['sometimes', 'required', 'string', 'max:100'],
            'deskripsi' => ['nullable', 'string', 'max:500'],
        ]);

        $kategori->update($data);

        return response()->json(['data' => $kategori->fresh()]);
    }

    public function destroy(KategoriMenu $kategori): JsonResponse
    {
        Gate::authorize('manage-kategori');

        if ($kategori->menuItems()->exists()) {
            return response()->json([
                'message' => 'Kategori tidak dapat dihapus karena masih memiliki menu.',
                'errors' => ['kategori' => ['Pindahkan atau hapus menu dalam kategori ini terlebih dahulu.']],
            ], 422);
        }

        $kategori->delete();

        return response()->json(['message' => 'Kategori berhasil dihapus.']);
    }
}
