<?php

namespace App\Services;

use App\Models\BahanBaku;
use App\Models\MenuItem;
use App\Models\PeringatanMargin;
use App\Models\ResepMenu;
use App\Models\RiwayatHargaBahan;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

class HppCalculatorService
{
    public function recalculateMenu(MenuItem $menu): float
    {
        $menu->refresh();

        if ($menu->is_bundling) {
            $hpp = $menu->bundlingItems()
                ->with('componentMenu')
                ->get()
                ->sum(fn ($item) => $item->qty * ($item->componentMenu?->hpp_estimasi ?? 0));
        } else {
            $hpp = ResepMenu::query()
                ->where('menu_id', $menu->menu_id)
                ->whereNull('varian_id')
                ->with('bahan')
                ->get()
                ->sum(fn (ResepMenu $r) => $r->takaran_porsi * ($r->bahan?->harga_per_satuan_dasar ?? 0));
        }

        $hpp = round((float) $hpp, 2);
        $menu->update(['hpp_estimasi' => $hpp]);

        // Perbarui juga paket bundling yang memakai menu ini sebagai komponen
        $parentBundleIds = $menu->includedInBundles()->pluck('bundle_menu_id')->unique();
        if ($parentBundleIds->isNotEmpty()) {
            $bundles = MenuItem::query()->whereIn('menu_id', $parentBundleIds)->get();
            foreach ($bundles as $bundle) {
                $bundleHpp = $bundle->bundlingItems()
                    ->with('componentMenu')
                    ->get()
                    ->sum(fn ($item) => $item->qty * ($item->componentMenu?->hpp_estimasi ?? 0));
                $bundle->update(['hpp_estimasi' => round((float) $bundleHpp, 2)]);
            }
        }

        return $hpp;
    }

    public function snapshotHppForOrderItem(MenuItem $menu, ?int $varianId = null): float
    {
        $baseHpp = (float) $menu->hpp_estimasi;

        if ($varianId === null || $menu->is_bundling) {
            return round($baseHpp, 2);
        }

        $varianExtraHpp = ResepMenu::query()
            ->where('menu_id', $menu->menu_id)
            ->where('varian_id', $varianId)
            ->with('bahan')
            ->get()
            ->sum(fn (ResepMenu $r) => $r->takaran_porsi * ($r->bahan?->harga_per_satuan_dasar ?? 0));

        return round($baseHpp + (float) $varianExtraHpp, 2);
    }

    /**
     * Catat harga bahan baru, perbarui harga bahan + HPP menu terdampak,
     * dan buat peringatan_margin jika kenaikan melebihi ambang_kenaikan_persen.
     *
     * @return array{riwayat: RiwayatHargaBahan, alerts: Collection<int, PeringatanMargin>}
     */
    public function recordPriceAndEvaluateMargin(BahanBaku $bahan, array $payload, ?int $userId = null): array
    {
        return DB::transaction(function () use ($bahan, $payload, $userId) {
            $oldPrice = (float) $bahan->harga_per_satuan_dasar;
            $newPrice = (float) $payload['harga_per_satuan_dasar'];

            $riwayat = RiwayatHargaBahan::query()->create([
                'bahan_id' => $bahan->bahan_id,
                'pemasok_id' => $payload['pemasok_id'] ?? null,
                'recorded_by_user_id' => $userId,
                'sumber_harga' => $payload['sumber_harga'],
                'tanggal_catat' => $payload['tanggal_catat'] ?? now()->toDateString(),
                'harga_per_satuan_dasar' => $newPrice,
                'qty_beli' => $payload['qty_beli'] ?? null,
                'total_belanja' => $payload['total_belanja'] ?? null,
            ]);

            $affectedMenuIds = ResepMenu::query()
                ->where('bahan_id', $bahan->bahan_id)
                ->pluck('menu_id')
                ->unique();

            $oldHpps = MenuItem::query()
                ->whereIn('menu_id', $affectedMenuIds)
                ->pluck('hpp_estimasi', 'menu_id')
                ->map(fn ($v) => (float) $v);

            $bahan->update(['harga_per_satuan_dasar' => $newPrice]);

            $persentaseKenaikan = $oldPrice > 0
                ? round((($newPrice - $oldPrice) / $oldPrice) * 100, 2)
                : 0.0;

            $alerts = collect();
            $affectedMenus = MenuItem::query()->whereIn('menu_id', $affectedMenuIds)->get();

            foreach ($affectedMenus as $menu) {
                $hppLama = (float) ($oldHpps[$menu->menu_id] ?? $menu->hpp_estimasi);
                $hppBaru = $this->recalculateMenu($menu);

                if ($oldPrice > 0 && $persentaseKenaikan > (float) $bahan->ambang_kenaikan_persen) {
                    $hargaDasar = (float) $menu->harga_dasar;
                    $marginLama = $hargaDasar > 0
                        ? round((($hargaDasar - $hppLama) / $hargaDasar) * 100, 2)
                        : 0.0;
                    $marginBaru = $hargaDasar > 0
                        ? round((($hargaDasar - $hppBaru) / $hargaDasar) * 100, 2)
                        : 0.0;

                    $rekomendasi = $this->buildActionRecommendation(
                        $bahan->nama_bahan,
                        $menu->nama_menu,
                        $persentaseKenaikan,
                        $hargaDasar,
                        $hppBaru,
                        $marginLama,
                        $marginBaru
                    );

                    $alerts->push(PeringatanMargin::query()->create([
                        'bahan_id' => $bahan->bahan_id,
                        'menu_id' => $menu->menu_id,
                        'persentase_kenaikan' => $persentaseKenaikan,
                        'hpp_lama' => $hppLama,
                        'hpp_simulasi_baru' => $hppBaru,
                        'margin_lama' => $marginLama,
                        'margin_simulasi_baru' => $marginBaru,
                        'rekomendasi_tindakan' => $rekomendasi,
                        'status_alert' => 'unread',
                    ]));
                }
            }

            return [
                'riwayat' => $riwayat->load(['bahan', 'pemasok']),
                'alerts' => $alerts,
            ];
        });
    }

    private function buildActionRecommendation(
        string $namaBahan,
        string $namaMenu,
        float $persentaseKenaikan,
        float $hargaDasar,
        float $hppBaru,
        float $marginLama,
        float $marginBaru
    ): string {
        $kenaikanText = number_format($persentaseKenaikan, 1, ',', '.');

        if ($hargaDasar > 0 && $marginLama > 0 && $marginLama < 100) {
            $hargaIdeal = $hppBaru / (1 - ($marginLama / 100));
            $selisih = max(500, (int) (ceil(($hargaIdeal - $hargaDasar) / 500) * 500));
            $hargaBaru = $hargaDasar + $selisih;

            return sprintf(
                'Harga %s naik %s%% (margin %s turun dari %s%% ke %s%%). Disarankan naikkan harga jual sekitar Rp %s (menjadi Rp %s) atau cari pemasok alternatif untuk menjaga margin semula.',
                $namaBahan,
                $kenaikanText,
                $namaMenu,
                number_format($marginLama, 1, ',', '.'),
                number_format($marginBaru, 1, ',', '.'),
                number_format($selisih, 0, ',', '.'),
                number_format($hargaBaru, 0, ',', '.')
            );
        }

        return sprintf(
            'Harga %s naik %s%% sehingga HPP %s meningkat menjadi Rp %s. Evaluasi harga jual atau takaran resep.',
            $namaBahan,
            $kenaikanText,
            $namaMenu,
            number_format($hppBaru, 0, ',', '.')
        );
    }
}
