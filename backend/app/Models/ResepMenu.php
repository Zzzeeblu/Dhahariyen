<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ResepMenu extends Model
{
    protected $table = 'resep_menu';

    protected $primaryKey = 'resep_id';

    public $timestamps = false;

    protected $fillable = [
        'menu_id',
        'varian_id',
        'bahan_id',
        'takaran_porsi',
    ];

    protected function casts(): array
    {
        return [
            'takaran_porsi' => 'float',
        ];
    }

    public function menu(): BelongsTo
    {
        return $this->belongsTo(MenuItem::class, 'menu_id', 'menu_id');
    }

    public function varian(): BelongsTo
    {
        return $this->belongsTo(MenuVarian::class, 'varian_id', 'varian_id');
    }

    public function bahan(): BelongsTo
    {
        return $this->belongsTo(BahanBaku::class, 'bahan_id', 'bahan_id');
    }
}
