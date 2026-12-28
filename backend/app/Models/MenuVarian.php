<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class MenuVarian extends Model
{
    protected $table = 'menu_varian';

    protected $primaryKey = 'varian_id';

    public $timestamps = false;

    protected $fillable = [
        'menu_id',
        'nama_varian',
        'tambahan_harga',
        'is_tersedia',
    ];

    protected function casts(): array
    {
        return [
            'tambahan_harga' => 'float',
            'is_tersedia' => 'boolean',
        ];
    }

    public function menu(): BelongsTo
    {
        return $this->belongsTo(MenuItem::class, 'menu_id', 'menu_id');
    }

    public function resep(): HasMany
    {
        return $this->hasMany(ResepMenu::class, 'varian_id', 'varian_id');
    }
}
