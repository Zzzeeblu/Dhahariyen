<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\BahanBaku;
use App\Models\MenuItem;
use App\Models\OrderItem;
use App\Models\PaketBundlingItem;
use App\Models\PeringatanMargin;
use App\Models\RekomendasiMenu;
use App\Services\DefaultKomoditasService;
use App\Services\HppCalculatorService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Gate;
use Illuminate\Validation\Rule;

class AnalitikController extends Controller
{
    public function __construct(
        private readonly HppCalculatorService $hppService,
        private readonly DefaultKomoditasService $defaultKomoditas,
    ) {}

    public function perkiraanMingguan(Request $request): JsonResponse
    {
        Gate::authorize('access-analitik');

        $warungId = $request->user()->warung_id;
        $start4Weeks = now()->subDays(27)->startOfDay();
        $endToday = now()->endOfDay();
        $startThisWeek = now()->subDays(6)->startOfDay();

        $sales4Weeks = OrderItem::query()
            ->join('orders', 'order_items.order_id', '=', 'orders.order_id')
            ->join('menu_items', 'order_items.menu_id', '=', 'menu_items.menu_id')
            ->where('orders.warung_id', $warungId)
            ->where('orders.order_status', '!=', 'cancelled')
            ->whereBetween('orders.waktu_pesan', [$start4Weeks, $endToday])
            ->select(
                'order_items.menu_id',
                'menu_items.nama_menu',
                DB::raw('SUM(order_items.qty) as total_qty_28d')
            )
            ->groupBy('order_items.menu_id', 'menu_items.nama_menu')
            ->get();

        $salesThisWeek = OrderItem::query()
            ->join('orders', 'order_items.order_id', '=', 'orders.order_id')
            ->where('orders.warung_id', $warungId)
            ->where('orders.order_status', '!=', 'cancelled')
            ->whereBetween('orders.waktu_pesan', [$startThisWeek, $endToday])
            ->select('order_items.menu_id', DB::raw('SUM(order_items.qty) as qty_7d'))
            ->groupBy('order_items.menu_id')
            ->pluck('qty_7d', 'menu_id');

        $items = $sales4Weeks->map(function ($row) use ($salesThisWeek) {
            $qty28d = (int) $row->total_qty_28d;
            $avgPerDay = round($qty28d / 28, 2);
            $forecastWeekly = (int) round($avgPerDay * 7);
            $thisWeek = (int) ($salesThisWeek[$row->menu_id] ?? 0);
            $deltaPersen = $thisWeek > 0
                ? round((($forecastWeekly - $thisWeek) / $thisWeek) * 100, 1)
                : 0.0;

            return [
                'menu_id' => (int) $row->menu_id,
                'nama_menu' => $row->nama_menu,
                'label' => 'Perkiraan',
                'rata_rata_harian' => $avgPerDay,
                'perkiraan_porsi_mingguan' => $forecastWeekly,
                'realisasi_minggu_ini' => $thisWeek,
                'perubahan_persen' => $deltaPersen,
            ];
        })->sortByDesc('perkiraan_porsi_mingguan')->values();

        $totalForecast = (int) $items->sum('perkiraan_porsi_mingguan');
        $totalThisWeek = (int) $items->sum('realisasi_minggu_ini');
        $overallDelta = $totalThisWeek > 0
            ? round((($totalForecast - $totalThisWeek) / $totalThisWeek) * 100, 1)
            : 0.0;

        return response()->json([
            'data' => [
                'label' => 'Perkiraan',
                'metode' => 'Rata-rata bergerak 4 minggu',
                'periode_mulai' => now()->addDay()->toDateString(),
                'periode_selesai' => now()->addDays(7)->toDateString(),
                'total_perkiraan_porsi' => $totalForecast,
                'perubahan_persen_vs_minggu_ini' => $overallDelta,
                'items' => $items,
            ],
        ]);
    }

    public function hargaBahan(Request $request): JsonResponse
    {
        Gate::authorize('access-analitik');

        $this->defaultKomoditas->ensureIfNoPrimaryCommodities($request->user()->warung_id);

        $bahans = BahanBaku::query()
            ->with(['riwayatHarga' => fn ($q) => $q->orderByDesc('tanggal_catat')->orderByDesc('price_log_id')->limit(10)])
            ->orderByDesc('is_komoditas_utama')
            ->orderBy('nama_bahan')
            ->get()
            ->map(function (BahanBaku $b) {
                $logs = $b->riwayatHarga;
                $latest = $logs->first();
                $previous = $logs->skip(1)->first();

                $hargaTerbaru = $latest ? (float) $latest->harga_per_satuan_dasar : (float) $b->harga_per_satuan_dasar;
                $hargaSebelumnya = $previous ? (float) $previous->harga_per_satuan_dasar : $hargaTerbaru;
                $selisih = round($hargaTerbaru - $hargaSebelumnya, 4);
                $persen = $hargaSebelumnya > 0 ? round(($selisih / $hargaSebelumnya) * 100, 2) : 0.0;

                $tren = 'stabil';
                if ($selisih > 0) {
                    $tren = 'naik';
                } elseif ($selisih < 0) {
                    $tren = 'turun';
                }

                return [
                    'bahan_id' => $b->bahan_id,
                    'nama_bahan' => $b->nama_bahan,
                    'satuan_dasar' => $b->satuan_dasar,
                    'is_komoditas_utama' => $b->is_komoditas_utama,
                    'ambang_kenaikan_persen' => $b->ambang_kenaikan_persen,
                    'harga_terbaru' => $hargaTerbaru,
                    'harga_sebelumnya' => $hargaSebelumnya,
                    'selisih_harga' => $selisih,
                    'persentase_perubahan' => $persen,
                    'status_tren' => $tren,
                    'riwayat' => $logs->values(),
                ];
            });

        return response()->json(['data' => $bahans]);
    }

    public function rekomendasi(Request $request): JsonResponse
    {
        Gate::authorize('access-analitik');

        $query = RekomendasiMenu::query()
            ->with(['menuUtama', 'menuPasangan'])
            ->orderByDesc('created_at')
            ->orderByDesc('rekomendasi_id');

        if ($request->filled('status')) {
            $query->where('status', $request->string('status'));
        }
        if ($request->filled('jenis_rekomendasi')) {
            $query->where('jenis_rekomendasi', $request->string('jenis_rekomendasi'));
        }

        return response()->json(['data' => $query->get()]);
    }

    public function updateRekomendasi(Request $request, RekomendasiMenu $rekomendasi): JsonResponse
    {
        Gate::authorize('access-analitik');

        $data = $request->validate([
            'status' => ['required', Rule::in(['baru', 'diterapkan', 'diabaikan'])],
            'buat_draf_bundling' => ['sometimes', 'boolean'],
        ]);

        $draftBundle = null;

        DB::transaction(function () use ($rekomendasi, $data, &$draftBundle) {
            $rekomendasi->update(['status' => $data['status']]);

            if (
                $data['status'] === 'diterapkan'
                && ($data['buat_draf_bundling'] ?? false)
                && $rekomendasi->jenis_rekomendasi === 'bundling'
                && $rekomendasi->menu_pasangan_id
            ) {
                $menuA = MenuItem::query()->find($rekomendasi->menu_utama_id);
                $menuB = MenuItem::query()->find($rekomendasi->menu_pasangan_id);

                if ($menuA && $menuB) {
                    $hargaPaket = round(($menuA->harga_dasar + $menuB->harga_dasar) * 0.9, -2);
                    $draftBundle = MenuItem::query()->create([
                        'kategori_id' => $menuA->kategori_id,
                        'nama_menu' => "Paket {$menuA->nama_menu} + {$menuB->nama_menu}",
                        'deskripsi' => 'Draf paket bundling dari rekomendasi otomatis.',
                        'harga_dasar' => $hargaPaket,
                        'hpp_estimasi' => 0,
                        'is_bundling' => true,
                        'is_tersedia' => false,
                    ]);

                    PaketBundlingItem::query()->create([
                        'bundle_menu_id' => $draftBundle->menu_id,
                        'component_menu_id' => $menuA->menu_id,
                        'qty' => 1,
                    ]);
                    PaketBundlingItem::query()->create([
                        'bundle_menu_id' => $draftBundle->menu_id,
                        'component_menu_id' => $menuB->menu_id,
                        'qty' => 1,
                    ]);

                    $this->hppService->recalculateMenu($draftBundle);
                    $draftBundle->refresh()->load('bundlingItems.componentMenu');
                }
            }
        });

        return response()->json([
            'data' => $rekomendasi->fresh(['menuUtama', 'menuPasangan']),
            'draft_bundling' => $draftBundle,
        ]);
    }

    public function peringatanMargin(Request $request): JsonResponse
    {
        Gate::authorize('access-analitik');

        $query = PeringatanMargin::query()
            ->with(['bahan', 'menu'])
            ->orderByDesc('created_at')
            ->orderByDesc('alert_id');

        if ($request->filled('status_alert')) {
            $query->where('status_alert', $request->string('status_alert'));
        }

        return response()->json([
            'data' => $query->get(),
            'unread_count' => PeringatanMargin::query()->where('status_alert', 'unread')->count(),
        ]);
    }

    public function updatePeringatanMargin(Request $request, PeringatanMargin $peringatan): JsonResponse
    {
        Gate::authorize('access-analitik');

        $data = $request->validate([
            'status_alert' => ['required', Rule::in(['unread', 'acknowledged', 'resolved'])],
        ]);

        $peringatan->update(['status_alert' => $data['status_alert']]);

        return response()->json([
            'data' => $peringatan->fresh(['bahan', 'menu']),
        ]);
    }
}
