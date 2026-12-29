<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\MenuItem;
use App\Models\MenuVarian;
use App\Models\PaketBundlingItem;
use App\Models\ResepMenu;
use App\Services\HppCalculatorService;
use App\Support\ImageDataUri;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Gate;
use Illuminate\Validation\Rule;

class MenuController extends Controller
{
    public function __construct(private readonly HppCalculatorService $hppService) {}

    public function index(Request $request): JsonResponse
    {
        Gate::authorize('viewAny', MenuItem::class);

        $isOwner = $request->user()->hasRole('owner');
        $relations = ['kategori', 'varians', 'bundlingItems.componentMenu'];
        if ($isOwner) {
            $relations[] = 'resep.bahan';
        }

        $query = MenuItem::query()->with($relations);

        if ($request->filled('kategori_id')) {
            $query->where('kategori_id', $request->integer('kategori_id'));
        }
        if ($request->filled('is_tersedia')) {
            $query->where('is_tersedia', $request->boolean('is_tersedia'));
        }
        if ($request->filled('search')) {
            $term = '%'.$request->string('search').'%';
            $query->whereLike('nama_menu', $term);
        }

        $menus = $query->orderBy('menu_id')->get();
        if (! $isOwner) {
            $menus->makeHidden(['hpp_estimasi']);
        }

        return response()->json(['data' => $menus]);
    }

    public function store(Request $request): JsonResponse
    {
        Gate::authorize('create', MenuItem::class);

        $this->normalizeBooleanInputs($request, ['is_bundling', 'is_tersedia']);

        $warungId = $request->user()->warung_id;
        $data = $request->validate([
            'kategori_id' => ['required', 'integer', Rule::exists('kategori_menu', 'kategori_id')->where('warung_id', $warungId)],
            'nama_menu' => ['required', 'string', 'max:150'],
            'deskripsi' => ['nullable', 'string'],
            'harga_dasar' => ['required', 'numeric', 'min:0'],
            'hpp_estimasi' => ['sometimes', 'numeric', 'min:0'],
            'is_bundling' => ['sometimes', 'boolean'],
            'is_tersedia' => ['sometimes', 'boolean'],
            'gambar_url' => ['nullable', 'string', 'max:900000'],
            'gambar_data_url' => ['nullable', 'string', 'max:900000'],
            'gambar' => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp', 'max:2048'],
        ]);

        $gambarDataUri = ImageDataUri::fromRequest($request, 'gambar', 'gambar_data_url');
        if ($gambarDataUri !== null) {
            $data['gambar_url'] = $gambarDataUri;
        }
        unset($data['gambar'], $data['gambar_data_url']);

        $menu = MenuItem::query()->create($data);

        return response()->json([
            'data' => $menu->load(['kategori', 'varians', 'resep.bahan', 'bundlingItems.componentMenu']),
        ], 201);
    }

    public function show(Request $request, MenuItem $menu): JsonResponse
    {
        Gate::authorize('viewAny', MenuItem::class);

        $isOwner = $request->user()->hasRole('owner');
        $relations = ['kategori', 'varians', 'bundlingItems.componentMenu'];
        if ($isOwner) {
            $relations[] = 'resep.bahan';
        }

        $menu->load($relations);
        if (! $isOwner) {
            $menu->makeHidden(['hpp_estimasi']);
        }

        return response()->json(['data' => $menu]);
    }

    public function update(Request $request, MenuItem $menu): JsonResponse
    {
        Gate::authorize('update', $menu);

        $this->normalizeBooleanInputs($request, ['is_bundling', 'is_tersedia']);

        $warungId = $request->user()->warung_id;
        $data = $request->validate([
            'kategori_id' => ['sometimes', 'required', 'integer', Rule::exists('kategori_menu', 'kategori_id')->where('warung_id', $warungId)],
            'nama_menu' => ['sometimes', 'required', 'string', 'max:150'],
            'deskripsi' => ['nullable', 'string'],
            'harga_dasar' => ['sometimes', 'required', 'numeric', 'min:0'],
            'hpp_estimasi' => ['sometimes', 'numeric', 'min:0'],
            'is_bundling' => ['sometimes', 'boolean'],
            'is_tersedia' => ['sometimes', 'boolean'],
            'gambar_url' => ['nullable', 'string', 'max:900000'],
            'gambar_data_url' => ['nullable', 'string', 'max:900000'],
            'gambar' => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp', 'max:2048'],
        ]);

        $gambarDataUri = ImageDataUri::fromRequest($request, 'gambar', 'gambar_data_url');
        if ($gambarDataUri !== null) {
            $data['gambar_url'] = $gambarDataUri;
        }
        unset($data['gambar'], $data['gambar_data_url']);

        $menu->update($data);

        return response()->json([
            'data' => $menu->fresh(['kategori', 'varians', 'resep.bahan', 'bundlingItems.componentMenu']),
        ]);
    }

    /**
     * Multipart form-data dari klien mobile mengirim boolean sebagai string "true"/"false".
     */
    private function normalizeBooleanInputs(Request $request, array $fields): void
    {
        $normalized = [];
        foreach ($fields as $field) {
            if (! $request->has($field)) {
                continue;
            }
            $val = $request->input($field);
            if (is_string($val)) {
                $lower = strtolower(trim($val));
                if ($lower === 'true') {
                    $normalized[$field] = true;
                } elseif ($lower === 'false') {
                    $normalized[$field] = false;
                }
            }
        }
        if ($normalized !== []) {
            $request->merge($normalized);
        }
    }

    public function destroy(MenuItem $menu): JsonResponse
    {
        Gate::authorize('delete', $menu);

        if ($menu->orderItems()->exists()) {
            return response()->json([
                'message' => 'Menu tidak dapat dihapus karena sudah tercatat pada pesanan. Nonaktifkan ketersediaan saja.',
                'errors' => ['menu' => ['Menu sudah dipakai pada riwayat transaksi.']],
            ], 422);
        }

        $menu->delete();

        return response()->json(['message' => 'Menu berhasil dihapus.']);
    }

    public function toggleTersedia(Request $request, MenuItem $menu): JsonResponse
    {
        Gate::authorize('toggleTersedia', $menu);

        $data = $request->validate([
            'is_tersedia' => ['required', 'boolean'],
        ]);

        $menu->update(['is_tersedia' => $data['is_tersedia']]);

        $fresh = $menu->fresh();
        if (! $request->user()->hasRole('owner')) {
            $fresh->makeHidden(['hpp_estimasi']);
        }

        return response()->json(['data' => $fresh]);
    }

    public function listVarian(MenuItem $menu): JsonResponse
    {
        Gate::authorize('viewAny', MenuItem::class);

        return response()->json(['data' => $menu->varians()->orderBy('varian_id')->get()]);
    }

    public function storeVarian(Request $request, MenuItem $menu): JsonResponse
    {
        Gate::authorize('update', $menu);

        $data = $request->validate([
            'nama_varian' => ['required', 'string', 'max:100'],
            'tambahan_harga' => ['required', 'numeric', 'min:0'],
            'is_tersedia' => ['sometimes', 'boolean'],
        ]);

        $varian = $menu->varians()->create($data);

        return response()->json(['data' => $varian], 201);
    }

    public function updateVarian(Request $request, MenuItem $menu, MenuVarian $varian): JsonResponse
    {
        Gate::authorize('update', $menu);

        if ($varian->menu_id !== $menu->menu_id) {
            return response()->json(['message' => 'Varian tidak ditemukan pada menu ini.', 'errors' => (object) []], 404);
        }

        $data = $request->validate([
            'nama_varian' => ['sometimes', 'required', 'string', 'max:100'],
            'tambahan_harga' => ['sometimes', 'required', 'numeric', 'min:0'],
            'is_tersedia' => ['sometimes', 'boolean'],
        ]);

        $varian->update($data);

        return response()->json(['data' => $varian->fresh()]);
    }

    public function destroyVarian(MenuItem $menu, MenuVarian $varian): JsonResponse
    {
        Gate::authorize('update', $menu);

        if ($varian->menu_id !== $menu->menu_id) {
            return response()->json(['message' => 'Varian tidak ditemukan pada menu ini.', 'errors' => (object) []], 404);
        }

        $varian->delete();

        return response()->json(['message' => 'Varian berhasil dihapus.']);
    }

    public function syncResep(Request $request, MenuItem $menu): JsonResponse
    {
        Gate::authorize('update', $menu);

        $warungId = $request->user()->warung_id;
        $data = $request->validate([
            'items' => ['required', 'array'],
            'items.*.bahan_id' => ['required', 'integer', Rule::exists('bahan_baku', 'bahan_id')->where('warung_id', $warungId)],
            'items.*.varian_id' => ['nullable', 'integer', Rule::exists('menu_varian', 'varian_id')->where('menu_id', $menu->menu_id)],
            'items.*.takaran_porsi' => ['required', 'numeric', 'gt:0'],
        ]);

        DB::transaction(function () use ($menu, $data) {
            ResepMenu::query()->where('menu_id', $menu->menu_id)->delete();
            foreach ($data['items'] as $item) {
                ResepMenu::query()->create([
                    'menu_id' => $menu->menu_id,
                    'varian_id' => $item['varian_id'] ?? null,
                    'bahan_id' => $item['bahan_id'],
                    'takaran_porsi' => $item['takaran_porsi'],
                ]);
            }
            $this->hppService->recalculateMenu($menu);
        });

        return response()->json([
            'data' => $menu->fresh(['resep.bahan']),
        ]);
    }

    public function syncBundling(Request $request, MenuItem $menu): JsonResponse
    {
        Gate::authorize('update', $menu);

        $warungId = $request->user()->warung_id;
        $data = $request->validate([
            'items' => ['required', 'array', 'min:1'],
            'items.*.component_menu_id' => ['required', 'integer', Rule::exists('menu_items', 'menu_id')->where('warung_id', $warungId), 'different:menu_id'],
            'items.*.qty' => ['required', 'integer', 'min:1'],
        ]);

        foreach ($data['items'] as $item) {
            if ((int) $item['component_menu_id'] === $menu->menu_id) {
                return response()->json([
                    'message' => 'Menu bundling tidak boleh berisi dirinya sendiri.',
                    'errors' => ['items' => ['component_menu_id tidak boleh sama dengan menu bundling.']],
                ], 422);
            }
        }

        DB::transaction(function () use ($menu, $data) {
            PaketBundlingItem::query()->where('bundle_menu_id', $menu->menu_id)->delete();
            foreach ($data['items'] as $item) {
                PaketBundlingItem::query()->create([
                    'bundle_menu_id' => $menu->menu_id,
                    'component_menu_id' => $item['component_menu_id'],
                    'qty' => $item['qty'],
                ]);
            }
            $menu->update(['is_bundling' => true]);
            $this->hppService->recalculateMenu($menu);
        });

        return response()->json([
            'data' => $menu->fresh(['bundlingItems.componentMenu']),
        ]);
    }
}
