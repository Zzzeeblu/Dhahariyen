<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Pemasok;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;

class PemasokController extends Controller
{
    public function index(): JsonResponse
    {
        Gate::authorize('manage-pemasok');

        return response()->json([
            'data' => Pemasok::query()->orderBy('pemasok_id')->get(),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        Gate::authorize('manage-pemasok');

        $data = $request->validate([
            'nama_pemasok' => ['required', 'string', 'max:150'],
            'no_telepon' => ['nullable', 'string', 'max:30'],
            'alamat' => ['nullable', 'string'],
            'catatan' => ['nullable', 'string'],
        ]);

        $pemasok = Pemasok::query()->create($data);

        return response()->json(['data' => $pemasok], 201);
    }

    public function update(Request $request, Pemasok $pemasok): JsonResponse
    {
        Gate::authorize('manage-pemasok');

        $data = $request->validate([
            'nama_pemasok' => ['sometimes', 'required', 'string', 'max:150'],
            'no_telepon' => ['nullable', 'string', 'max:30'],
            'alamat' => ['nullable', 'string'],
            'catatan' => ['nullable', 'string'],
        ]);

        $pemasok->update($data);

        return response()->json(['data' => $pemasok->fresh()]);
    }

    public function destroy(Pemasok $pemasok): JsonResponse
    {
        Gate::authorize('manage-pemasok');

        $pemasok->delete();

        return response()->json(['message' => 'Pemasok berhasil dihapus.']);
    }
}
