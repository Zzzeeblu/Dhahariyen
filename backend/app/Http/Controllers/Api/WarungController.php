<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\UpdateJamOperasionalRequest;
use App\Http\Requests\UpdateWarungRequest;
use App\Models\JamOperasional;
use App\Models\WarungSetting;
use App\Support\ImageDataUri;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Gate;
use Illuminate\Validation\Rule;

class WarungController extends Controller
{
    public function show(): JsonResponse
    {
        Gate::authorize('viewAny', WarungSetting::class);

        $warung = WarungSetting::current();
        if (! $warung) {
            return response()->json(['message' => 'Profil warung belum diatur.', 'errors' => (object) []], 404);
        }

        return response()->json(['data' => $warung]);
    }

    public function update(UpdateWarungRequest $request): JsonResponse
    {
        Gate::authorize('update', WarungSetting::class);

        $warung = WarungSetting::current();
        if (! $warung) {
            return response()->json(['message' => 'Profil warung belum diatur.', 'errors' => (object) []], 404);
        }

        $warung->update($request->validated());

        return response()->json(['data' => $warung->fresh()]);
    }

    public function updateStatus(Request $request): JsonResponse
    {
        Gate::authorize('update', WarungSetting::class);

        $data = $request->validate([
            'is_open' => ['required', 'boolean'],
        ]);

        $warung = WarungSetting::current();
        if (! $warung) {
            return response()->json(['message' => 'Profil warung belum diatur.', 'errors' => (object) []], 404);
        }

        $warung->update(['is_open' => $data['is_open']]);

        return response()->json(['data' => $warung->fresh()]);
    }

    public function jamOperasional(): JsonResponse
    {
        Gate::authorize('viewAny', WarungSetting::class);

        $jadwal = JamOperasional::query()->orderBy('hari')->get();

        return response()->json(['data' => $jadwal]);
    }

    public function updateJamOperasional(UpdateJamOperasionalRequest $request): JsonResponse
    {
        Gate::authorize('update', WarungSetting::class);

        $items = $request->validated()['jadwal'];
        $warungId = $request->user()->warung_id;

        DB::transaction(function () use ($items, $warungId) {
            foreach ($items as $item) {
                JamOperasional::query()->updateOrCreate(
                    ['warung_id' => $warungId, 'hari' => $item['hari']],
                    [
                        'jam_buka' => $item['jam_buka'].':00',
                        'jam_tutup' => $item['jam_tutup'].':00',
                        'is_libur' => $item['is_libur'],
                    ]
                );
            }
        });

        return response()->json([
            'data' => JamOperasional::query()->orderBy('hari')->get(),
        ]);
    }

    public function uploadQrisImage(Request $request): JsonResponse
    {
        Gate::authorize('update', WarungSetting::class);

        $data = $request->validate([
            'qris_image' => ['required', 'image', 'mimes:jpg,jpeg,png,webp', 'max:2048'],
            'type' => ['sometimes', Rule::in(['utama', 'pengantaran'])],
        ]);

        $warung = WarungSetting::current();
        if (! $warung) {
            return response()->json(['message' => 'Profil warung belum diatur.', 'errors' => (object) []], 404);
        }

        $dataUri = ImageDataUri::fromUploadedFile($request->file('qris_image'));
        $type = $data['type'] ?? 'utama';
        $column = $type === 'pengantaran' ? 'qris_pengantaran_image_url' : 'qris_image_url';

        $warung->update([$column => $dataUri]);
        $fresh = $warung->fresh();

        return response()->json([
            'data' => $fresh,
            'type' => $type,
            'qris_image_url' => $fresh->qris_image_url,
            'qris_pengantaran_image_url' => $fresh->qris_pengantaran_image_url,
        ]);
    }
}
