<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\BahanBaku;
use App\Services\DefaultKomoditasService;
use App\Services\HppCalculatorService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Validation\Rule;

class BahanController extends Controller
{
    public function __construct(
        private readonly HppCalculatorService $hppService,
        private readonly DefaultKomoditasService $defaultKomoditas,
    ) {}

    public function index(Request $request): JsonResponse
    {
        Gate::authorize('viewAny', BahanBaku::class);

        $this->defaultKomoditas->ensureIfNoPrimaryCommodities($request->user()->warung_id);

        return response()->json([
            'data' => BahanBaku::query()
                ->orderByDesc('is_komoditas_utama')
                ->orderBy('nama_bahan')
                ->get(),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        Gate::authorize('create', BahanBaku::class);

        $data = $request->validate([
            'nama_bahan' => ['required', 'string', 'max:150'],
            'satuan_dasar' => ['required', Rule::in(['gram', 'ml', 'pcs'])],
            'harga_per_satuan_dasar' => ['required', 'numeric', 'min:0'],
            'ambang_kenaikan_persen' => ['sometimes', 'integer', 'min:1', 'max:500'],
            'is_komoditas_utama' => ['sometimes', 'boolean'],
        ]);

        $bahan = BahanBaku::query()->create($data);

        return response()->json(['data' => $bahan], 201);
    }

    public function show(BahanBaku $bahan): JsonResponse
    {
        Gate::authorize('viewAny', BahanBaku::class);

        return response()->json([
            'data' => $bahan->load(['riwayatHarga' => fn ($q) => $q->latest('tanggal_catat')->latest('price_log_id')->limit(30)]),
        ]);
    }

    public function update(Request $request, BahanBaku $bahan): JsonResponse
    {
        Gate::authorize('update', $bahan);

        $data = $request->validate([
            'nama_bahan' => ['sometimes', 'required', 'string', 'max:150'],
            'satuan_dasar' => ['sometimes', 'required', Rule::in(['gram', 'ml', 'pcs'])],
            'harga_per_satuan_dasar' => ['sometimes', 'required', 'numeric', 'min:0'],
            'ambang_kenaikan_persen' => ['sometimes', 'integer', 'min:1', 'max:500'],
            'is_komoditas_utama' => ['sometimes', 'boolean'],
        ]);

        $bahan->update($data);

        return response()->json(['data' => $bahan->fresh()]);
    }

    public function destroy(BahanBaku $bahan): JsonResponse
    {
        Gate::authorize('delete', $bahan);

        if ($bahan->resepMenus()->exists()) {
            return response()->json([
                'message' => 'Bahan baku masih digunakan dalam resep menu.',
                'errors' => ['bahan' => ['Hapus bahan ini dari resep menu terlebih dahulu.']],
            ], 422);
        }

        $bahan->delete();

        return response()->json(['message' => 'Bahan baku berhasil dihapus.']);
    }

    public function recordHarga(Request $request, BahanBaku $bahan): JsonResponse
    {
        Gate::authorize('update', $bahan);

        $warungId = $request->user()->warung_id;
        $data = $request->validate([
            'pemasok_id' => ['nullable', 'integer', Rule::exists('pemasok', 'pemasok_id')->where('warung_id', $warungId)],
            'sumber_harga' => ['required', Rule::in(['belanja_internal', 'referensi_pasar'])],
            'tanggal_catat' => ['nullable', 'date'],
            'harga_per_satuan_dasar' => ['required', 'numeric', 'gt:0'],
            'qty_beli' => ['nullable', 'numeric', 'gt:0'],
            'total_belanja' => ['nullable', 'numeric', 'min:0'],
        ]);

        $result = $this->hppService->recordPriceAndEvaluateMargin(
            $bahan,
            $data,
            $request->user()->user_id
        );

        return response()->json([
            'data' => $result['riwayat'],
            'bahan' => $bahan->fresh(),
            'alerts_created' => $result['alerts'],
        ], 201);
    }

    public function riwayatHarga(BahanBaku $bahan): JsonResponse
    {
        Gate::authorize('viewAny', BahanBaku::class);

        $riwayat = $bahan->riwayatHarga()
            ->with(['pemasok', 'recordedBy:user_id,nama'])
            ->orderByDesc('tanggal_catat')
            ->orderByDesc('price_log_id')
            ->get();

        return response()->json(['data' => $riwayat]);
    }

    public function importHargaCsv(Request $request): JsonResponse
    {
        Gate::authorize('create', BahanBaku::class);

        $request->validate([
            'file' => ['required', 'file', 'mimes:csv,txt', 'max:2048'],
        ]);

        $handle = fopen($request->file('file')->getRealPath(), 'r');
        if ($handle === false) {
            return response()->json(['message' => 'Gagal membaca file CSV.', 'errors' => (object) []], 422);
        }

        $header = fgetcsv($handle);
        if (! is_array($header)) {
            fclose($handle);

            return response()->json(['message' => 'File CSV kosong.', 'errors' => (object) []], 422);
        }

        $header = array_map(fn ($col) => strtolower(trim((string) $col)), $header);
        $imported = 0;
        $alertsCount = 0;
        $skipped = [];
        $line = 1;

        while (($row = fgetcsv($handle)) !== false) {
            $line++;
            if (count($row) !== count($header)) {
                $skipped[] = "Baris {$line}: jumlah kolom tidak cocok.";
                continue;
            }

            $assoc = array_combine($header, $row);
            $bahan = null;
            if (! empty($assoc['bahan_id'])) {
                $bahan = BahanBaku::query()->find((int) $assoc['bahan_id']);
            } elseif (! empty($assoc['nama_bahan'])) {
                $bahan = BahanBaku::query()->where('nama_bahan', trim($assoc['nama_bahan']))->first();
            }

            $harga = isset($assoc['harga_per_satuan_dasar']) ? (float) $assoc['harga_per_satuan_dasar'] : 0;
            if (! $bahan || $harga <= 0) {
                $skipped[] = "Baris {$line}: bahan tidak ditemukan atau harga tidak valid.";
                continue;
            }

            $result = $this->hppService->recordPriceAndEvaluateMargin($bahan, [
                'sumber_harga' => 'referensi_pasar',
                'tanggal_catat' => ! empty($assoc['tanggal_catat']) ? $assoc['tanggal_catat'] : now()->toDateString(),
                'harga_per_satuan_dasar' => $harga,
            ], $request->user()->user_id);

            $imported++;
            $alertsCount += $result['alerts']->count();
        }

        fclose($handle);

        return response()->json([
            'message' => "Impor selesai: {$imported} baris dicatat.",
            'imported' => $imported,
            'alerts_created_count' => $alertsCount,
            'skipped' => $skipped,
        ]);
    }
}
