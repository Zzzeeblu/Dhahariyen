<?php

namespace App\Console\Commands;

use App\Models\WarungSetting;
use App\Services\RekomendasiGeneratorService;
use App\Support\WarungContext;
use Illuminate\Console\Command;

class GenerateRekomendasiCommand extends Command
{
    protected $signature = 'warungku:generate-rekomendasi';

    protected $description = 'Menghasilkan rekomendasi bundling, waktu promosi, dan evaluasi menu kurang laku dari data 30 hari terakhir';

    public function handle(RekomendasiGeneratorService $service): int
    {
        $total = 0;
        foreach (WarungSetting::query()->pluck('id') as $warungId) {
            $results = WarungContext::runWith((int) $warungId, fn () => $service->generateForLast30Days());
            $total += $results->count();
        }
        $this->info('Berhasil memproses '.$total.' rekomendasi menu.');

        return self::SUCCESS;
    }
}
