<?php

namespace App\Services;

use App\Models\MenuItem;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\RekomendasiMenu;
use Illuminate\Support\Collection;

class RekomendasiGeneratorService
{
    /**
     * Hasilkan rekomendasi menu harian dari order_items 30 hari terakhir tanpa AI eksternal.
     *
     * @return Collection<int, RekomendasiMenu>
     */
    public function generateForLast30Days(): Collection
    {
        $end = now()->toDateString();
        $start = now()->subDays(30)->toDateString();

        $orders = Order::query()
            ->where('order_status', '!=', 'cancelled')
            ->where('waktu_pesan', '>=', now()->subDays(30))
            ->with('items')
            ->get();

        $created = collect();

        if ($orders->isEmpty()) {
            return $created;
        }

        // Hitung frekuensi menu, pasangan menu (co-occurrence), dan penjualan per jam
        $menuOrderCounts = [];
        $menuQtyTotals = [];
        $pairCounts = [];
        $menuHourCounts = [];

        foreach ($orders as $order) {
            $hour = (int) $order->waktu_pesan->format('G');
            $uniqueMenuIds = $order->items->pluck('menu_id')->unique()->values()->all();

            foreach ($order->items as $item) {
                $mid = (int) $item->menu_id;
                $menuQtyTotals[$mid] = ($menuQtyTotals[$mid] ?? 0) + (int) $item->qty;
                $menuHourCounts[$mid][$hour] = ($menuHourCounts[$mid][$hour] ?? 0) + (int) $item->qty;
            }

            foreach ($uniqueMenuIds as $mid) {
                $menuOrderCounts[$mid] = ($menuOrderCounts[$mid] ?? 0) + 1;
            }

            $count = count($uniqueMenuIds);
            for ($i = 0; $i < $count; $i++) {
                for ($j = $i + 1; $j < $count; $j++) {
                    $a = (int) $uniqueMenuIds[$i];
                    $b = (int) $uniqueMenuIds[$j];
                    if ($a > $b) {
                        [$a, $b] = [$b, $a];
                    }
                    $key = "{$a}:{$b}";
                    $pairCounts[$key] = ($pairCounts[$key] ?? 0) + 1;
                }
            }
        }

        $menusById = MenuItem::query()->get()->keyBy('menu_id');

        // 1. Rekomendasi Bundling (berdasarkan confidence pasangan yang sering dibeli bersama)
        arsort($pairCounts);
        $bundlingAdded = 0;
        foreach ($pairCounts as $key => $pairCount) {
            if ($pairCount < 2 || $bundlingAdded >= 3) {
                continue;
            }
            [$idA, $idB] = array_map('intval', explode(':', $key));
            $countA = $menuOrderCounts[$idA] ?? 1;
            $countB = $menuOrderCounts[$idB] ?? 1;

            // Pilih menu utama yang punya confidence lebih tinggi
            $confA = $pairCount / $countA;
            $confB = $pairCount / $countB;
            if ($confA >= $confB) {
                $utamaId = $idA;
                $pasanganId = $idB;
                $confidence = round($confA, 4);
            } else {
                $utamaId = $idB;
                $pasanganId = $idA;
                $confidence = round($confB, 4);
            }

            if ($confidence < 0.30) {
                continue;
            }

            $menuA = $menusById->get($utamaId);
            $menuB = $menusById->get($pasanganId);
            if (! $menuA || ! $menuB) {
                continue;
            }

            $rec = $this->upsertRecommendation([
                'menu_utama_id' => $utamaId,
                'menu_pasangan_id' => $pasanganId,
                'periode_mulai' => $start,
                'periode_selesai' => $end,
                'jenis_rekomendasi' => 'bundling',
                'jam_puncak' => null,
                'skor_kepercayaan' => $confidence,
                'deskripsi_rekomendasi' => sprintf(
                    'Menu %s dan %s dibeli bersamaan sebanyak %d kali dalam 30 hari terakhir (confidence %s%%). Cocok dijadikan paket bundling hemat.',
                    $menuA->nama_menu,
                    $menuB->nama_menu,
                    $pairCount,
                    number_format($confidence * 100, 1, ',', '.')
                ),
            ]);

            if ($rec) {
                $created->push($rec);
                $bundlingAdded++;
            }
        }

        // 2. Rekomendasi Waktu Promosi (jam penjualan tertinggi)
        arsort($menuQtyTotals);
        $topMenuId = array_key_first($menuQtyTotals);
        if ($topMenuId !== null && isset($menuHourCounts[$topMenuId])) {
            $hours = $menuHourCounts[$topMenuId];
            arsort($hours);
            $peakHour = (int) array_key_first($hours);
            $peakEnd = min(23, $peakHour + 2);
            $jamPuncak = sprintf('%02d:00 - %02d:00 WIB', $peakHour, $peakEnd);
            $topMenu = $menusById->get($topMenuId);

            if ($topMenu) {
                $rec = $this->upsertRecommendation([
                    'menu_utama_id' => $topMenuId,
                    'menu_pasangan_id' => null,
                    'periode_mulai' => $start,
                    'periode_selesai' => $end,
                    'jenis_rekomendasi' => 'waktu_promosi',
                    'jam_puncak' => $jamPuncak,
                    'skor_kepercayaan' => null,
                    'deskripsi_rekomendasi' => sprintf(
                        'Penjualan %s paling ramai pada pukul %s (%d porsi terjual 30 hari terakhir). Siapkan stok lebih dan promosikan menjelang jam puncak.',
                        $topMenu->nama_menu,
                        $jamPuncak,
                        $menuQtyTotals[$topMenuId]
                    ),
                ]);

                if ($rec) {
                    $created->push($rec);
                }
            }
        }

        // 3. Evaluasi Menu Kurang Laku (penjualan terendah di antara menu non-bundling)
        $activeNonBundles = $menusById->filter(fn (MenuItem $m) => ! $m->is_bundling);
        if ($activeNonBundles->count() >= 2) {
            $rankedLow = $activeNonBundles
                ->map(fn (MenuItem $m) => [
                    'menu' => $m,
                    'qty' => $menuQtyTotals[$m->menu_id] ?? 0,
                ])
                ->sortBy('qty')
                ->first();

            if ($rankedLow) {
                /** @var MenuItem $lowMenu */
                $lowMenu = $rankedLow['menu'];
                $lowQty = (int) $rankedLow['qty'];

                $rec = $this->upsertRecommendation([
                    'menu_utama_id' => $lowMenu->menu_id,
                    'menu_pasangan_id' => null,
                    'periode_mulai' => $start,
                    'periode_selesai' => $end,
                    'jenis_rekomendasi' => 'evaluasi_kurang_laku',
                    'jam_puncak' => null,
                    'skor_kepercayaan' => null,
                    'deskripsi_rekomendasi' => sprintf(
                        'Menu %s hanya terjual %d porsi dalam 30 hari terakhir. Pertimbangkan evaluasi harga, foto menu, atau jadikan bagian paket bundling.',
                        $lowMenu->nama_menu,
                        $lowQty
                    ),
                ]);

                if ($rec) {
                    $created->push($rec);
                }
            }
        }

        return $created;
    }

    private function upsertRecommendation(array $data): ?RekomendasiMenu
    {
        $existing = RekomendasiMenu::query()
            ->where('menu_utama_id', $data['menu_utama_id'])
            ->where('menu_pasangan_id', $data['menu_pasangan_id'])
            ->where('jenis_rekomendasi', $data['jenis_rekomendasi'])
            ->where('periode_selesai', $data['periode_selesai'])
            ->first();

        if ($existing) {
            $existing->update([
                'jam_puncak' => $data['jam_puncak'],
                'skor_kepercayaan' => $data['skor_kepercayaan'],
                'deskripsi_rekomendasi' => $data['deskripsi_rekomendasi'],
            ]);

            return $existing->fresh();
        }

        return RekomendasiMenu::query()->create(array_merge($data, ['status' => 'baru']));
    }
}
