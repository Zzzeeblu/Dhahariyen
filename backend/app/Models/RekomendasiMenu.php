<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RekomendasiMenu extends Model
{
    use BelongsToWarung;
    protected $table = 'rekomendasi_menu';

    protected $primaryKey = 'rekomendasi_id';

    public const UPDATED_AT = null;

    protected $fillable = [
        'menu_utama_id',
        'menu_pasangan_id',
        'periode_mulai',
        'periode_selesai',
        'jenis_rekomendasi',
        'jam_puncak',
        'skor_kepercayaan',
        'deskripsi_rekomendasi',
        'status',
        'created_at',
    ];

    protected function casts(): array
    {
        return [
            'periode_mulai' => 'date:Y-m-d',
            'periode_selesai' => 'date:Y-m-d',
            'skor_kepercayaan' => 'float',
            'created_at' => 'datetime',
        ];
    }

    public function menuUtama(): BelongsTo
    {
        return $this->belongsTo(MenuItem::class, 'menu_utama_id', 'menu_id');
    }

    public function menuPasangan(): BelongsTo
    {
        return $this->belongsTo(MenuItem::class, 'menu_pasangan_id', 'menu_id');
    }
}
