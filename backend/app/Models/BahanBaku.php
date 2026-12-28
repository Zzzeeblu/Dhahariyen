<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class BahanBaku extends Model
{
    use BelongsToWarung;
    protected $table = 'bahan_baku';

    protected $primaryKey = 'bahan_id';

    public $timestamps = false;

    protected $fillable = [
        'nama_bahan',
        'satuan_dasar',
        'harga_per_satuan_dasar',
        'ambang_kenaikan_persen',
        'is_komoditas_utama',
    ];

    protected function casts(): array
    {
        return [
            'harga_per_satuan_dasar' => 'float',
            'ambang_kenaikan_persen' => 'integer',
            'is_komoditas_utama' => 'boolean',
        ];
    }

    public function resepMenus(): HasMany
    {
        return $this->hasMany(ResepMenu::class, 'bahan_id', 'bahan_id');
    }

    public function riwayatHarga(): HasMany
    {
        return $this->hasMany(RiwayatHargaBahan::class, 'bahan_id', 'bahan_id');
    }

    public function peringatanMargin(): HasMany
    {
        return $this->hasMany(PeringatanMargin::class, 'bahan_id', 'bahan_id');
    }
}
