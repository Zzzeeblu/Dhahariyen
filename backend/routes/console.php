<?php

use Illuminate\Support\Facades\Schedule;

// Job harian untuk menghasilkan rekomendasi bundling, waktu promosi, dan evaluasi menu kurang laku
Schedule::command('warungku:generate-rekomendasi')->dailyAt('01:00');
