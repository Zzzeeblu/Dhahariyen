<?php

namespace App\Services;

use App\Models\BahanBaku;
use App\Models\RiwayatHargaBahan;
use App\Support\WarungContext;
use Illuminate\Support\Facades\DB;

class DefaultKomoditasService
{
    /**
     * Katalog komoditas pangan pokok referensi pasar Indonesia (satuan dasar gram/ml/pcs)
     * beserta 4 titik riwayat harga mingguan agar grafik tren & HPP langsung siap pakai.
     *
     * @return list<array{
     *     nama_bahan: string,
     *     satuan_dasar: 'gram'|'ml'|'pcs',
     *     ambang_kenaikan_persen: int,
     *     riwayat_harga: list<float|int>
     * }>
     */
    public static function catalog(): array
    {
        return [
            ['nama_bahan' => 'Beras Medium', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [14.0, 14.2, 14.5, 14.5]],
            ['nama_bahan' => 'Beras Premium', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [15.8, 16.0, 16.0, 16.2]],
            ['nama_bahan' => 'Cabai Merah Keriting', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [46.0, 50.0, 52.0, 58.0]],
            ['nama_bahan' => 'Cabai Rawit Merah', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [54.0, 58.0, 62.0, 68.0]],
            ['nama_bahan' => 'Bawang Merah', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [38.0, 40.0, 39.0, 42.0]],
            ['nama_bahan' => 'Bawang Putih', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [42.0, 42.0, 41.5, 41.0]],
            ['nama_bahan' => 'Daging Ayam Segar', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [35.0, 36.0, 35.5, 38.0]],
            ['nama_bahan' => 'Daging Sapi Murni', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [135.0, 135.0, 136.0, 136.0]],
            ['nama_bahan' => 'Telur Ayam Negeri', 'satuan_dasar' => 'pcs', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [1950, 1900, 1900, 1800]],
            ['nama_bahan' => 'Minyak Goreng Kemasan', 'satuan_dasar' => 'ml', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [16.5, 16.8, 17.0, 17.0]],
            ['nama_bahan' => 'Gula Pasir', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [17.2, 17.5, 17.8, 18.0]],
            ['nama_bahan' => 'Tepung Terigu', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [13.2, 13.0, 13.0, 13.0]],
            ['nama_bahan' => 'Garam Halus', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 15, 'riwayat_harga' => [12.0, 12.0, 12.0, 12.0]],
            ['nama_bahan' => 'Kecap Manis', 'satuan_dasar' => 'ml', 'ambang_kenaikan_persen' => 15, 'riwayat_harga' => [29.0, 29.0, 30.0, 30.0]],
            ['nama_bahan' => 'Susu UHT / Kental Manis', 'satuan_dasar' => 'ml', 'ambang_kenaikan_persen' => 10, 'riwayat_harga' => [21.0, 21.5, 21.5, 22.0]],
            ['nama_bahan' => 'Teh Seduh / Celup', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 15, 'riwayat_harga' => [85.0, 85.0, 85.0, 85.0]],
            ['nama_bahan' => 'Es Batu Kristal', 'satuan_dasar' => 'gram', 'ambang_kenaikan_persen' => 15, 'riwayat_harga' => [2.0, 2.0, 2.0, 2.0]],
        ];
    }

    /**
     * Lengkapi komoditas pangan pokok yang belum ada pada sebuah warung tanpa menimpa bahan/harga milik warung.
     */
    public function ensureForWarung(int $warungId): int
    {
        return WarungContext::runWith($warungId, function () use ($warungId): int {
            $existingNames = BahanBaku::query()
                ->pluck('nama_bahan')
                ->map(fn ($name) => mb_strtolower(trim((string) $name)))
                ->flip();

            $createdCount = 0;
            $dayOffsets = [21, 14, 7, 0];

            DB::transaction(function () use ($warungId, $existingNames, $dayOffsets, &$createdCount) {
                foreach (self::catalog() as $item) {
                    $key = mb_strtolower($item['nama_bahan']);
                    if ($existingNames->has($key)) {
                        continue;
                    }

                    $prices = $item['riwayat_harga'];
                    $latestPrice = $prices[count($prices) - 1];

                    $bahan = BahanBaku::query()->create([
                        'warung_id' => $warungId,
                        'nama_bahan' => $item['nama_bahan'],
                        'satuan_dasar' => $item['satuan_dasar'],
                        'harga_per_satuan_dasar' => $latestPrice,
                        'ambang_kenaikan_persen' => $item['ambang_kenaikan_persen'],
                        'is_komoditas_utama' => true,
                    ]);

                    foreach ($prices as $idx => $harga) {
                        $daysAgo = $dayOffsets[$idx] ?? 0;
                        RiwayatHargaBahan::query()->create([
                            'bahan_id' => $bahan->bahan_id,
                            'pemasok_id' => null,
                            'recorded_by_user_id' => null,
                            'sumber_harga' => 'referensi_pasar',
                            'tanggal_catat' => now()->subDays($daysAgo)->toDateString(),
                            'harga_per_satuan_dasar' => $harga,
                        ]);
                    }

                    $createdCount++;
                }
            });

            return $createdCount;
        });
    }

    /**
     * Failsafe ringan: hanya mengisi otomatis jika warung belum punya komoditas utama sama sekali.
     */
    public function ensureIfNoPrimaryCommodities(int $warungId): void
    {
        $hasPrimary = BahanBaku::query()->where('is_komoditas_utama', true)->exists();
        if (! $hasPrimary) {
            $this->ensureForWarung($warungId);
        }
    }
}
