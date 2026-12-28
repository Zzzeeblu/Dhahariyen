<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Meja;
use BaconQrCode\Renderer\Image\SvgImageBackEnd;
use BaconQrCode\Renderer\ImageRenderer;
use BaconQrCode\Renderer\RendererStyle\RendererStyle;
use BaconQrCode\Writer;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class MejaController extends Controller
{
    public function index(): JsonResponse
    {
        Gate::authorize('viewAny', Meja::class);

        return response()->json([
            'data' => Meja::query()->orderBy('meja_id')->get(),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        Gate::authorize('create', Meja::class);

        $warungId = $request->user()->warung_id;
        $data = $request->validate([
            'nomor_meja' => ['required', 'string', 'max:30', Rule::unique('meja', 'nomor_meja')->where('warung_id', $warungId)],
            'kode_qr' => ['nullable', 'string', 'max:64', 'unique:meja,kode_qr'],
            'kapasitas' => ['sometimes', 'integer', 'min:1', 'max:50'],
            'status_meja' => ['sometimes', Rule::in(['tersedia', 'terisi', 'nonaktif'])],
        ]);

        if (empty($data['kode_qr'])) {
            $data['kode_qr'] = 'MEJA-'.strtoupper(Str::random(6));
        }

        $meja = Meja::query()->create($data);

        return response()->json(['data' => $meja], 201);
    }

    public function update(Request $request, Meja $meja): JsonResponse
    {
        Gate::authorize('update', $meja);

        $rules = [
            'status_meja' => ['sometimes', Rule::in(['tersedia', 'terisi', 'nonaktif'])],
        ];

        if ($request->user()->hasRole('owner')) {
            $warungId = $request->user()->warung_id;
            $rules['nomor_meja'] = ['sometimes', 'required', 'string', 'max:30', Rule::unique('meja', 'nomor_meja')->where('warung_id', $warungId)->ignore($meja->meja_id, 'meja_id')];
            $rules['kode_qr'] = ['sometimes', 'required', 'string', 'max:64', Rule::unique('meja', 'kode_qr')->ignore($meja->meja_id, 'meja_id')];
            $rules['kapasitas'] = ['sometimes', 'integer', 'min:1', 'max:50'];
        }

        $meja->update($request->validate($rules));

        return response()->json(['data' => $meja->fresh()]);
    }

    public function destroy(Meja $meja): JsonResponse
    {
        Gate::authorize('delete', $meja);

        $meja->delete();

        return response()->json(['message' => 'Meja berhasil dihapus.']);
    }

    public function qr(Meja $meja): JsonResponse
    {
        Gate::authorize('viewAny', Meja::class);

        $url = rtrim(config('app.url'), '/').'/m/'.$meja->kode_qr;
        $renderer = new ImageRenderer(
            new RendererStyle(300, 2),
            new SvgImageBackEnd()
        );
        $writer = new Writer($renderer);
        $svg = $writer->writeString($url);

        return response()->json([
            'data' => [
                'meja_id' => $meja->meja_id,
                'nomor_meja' => $meja->nomor_meja,
                'kode_qr' => $meja->kode_qr,
                'url' => $url,
                'qr_svg' => $svg,
                'qr_data_uri' => 'data:image/svg+xml;base64,'.base64_encode($svg),
            ],
        ]);
    }
}
