<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;

// EXTENSION: Model jadwal jam operasional harian warung (1=Senin..7=Minggu)
class JamOperasional extends Model
{
    use BelongsToWarung;
    protected $table = 'jam_operasional';

    protected $fillable = [
        'hari',
        'jam_buka',
        'jam_tutup',
        'is_libur',
    ];

    protected function casts(): array
    {
        return [
            'hari' => 'integer',
            'is_libur' => 'boolean',
        ];
    }
}
