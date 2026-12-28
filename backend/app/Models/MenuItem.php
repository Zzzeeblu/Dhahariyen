<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class MenuItem extends Model
{
    use BelongsToWarung;
    protected $table = 'menu_items';

    protected $primaryKey = 'menu_id';

    public const CREATED_AT = null;

    protected $fillable = [
        'kategori_id',
        'nama_menu',
        'deskripsi',
        'harga_dasar',
        'hpp_estimasi',
        'is_bundling',
        'is_tersedia',
        'gambar_url',
        'updated_at',
    ];

    protected function casts(): array
    {
        return [
            'harga_dasar' => 'float',
            'hpp_estimasi' => 'float',
            'is_bundling' => 'boolean',
            'is_tersedia' => 'boolean',
            'updated_at' => 'datetime',
        ];
    }

    public function kategori(): BelongsTo
    {
        return $this->belongsTo(KategoriMenu::class, 'kategori_id', 'kategori_id');
    }

    public function varians(): HasMany
    {
        return $this->hasMany(MenuVarian::class, 'menu_id', 'menu_id');
    }

    public function resep(): HasMany
    {
        return $this->hasMany(ResepMenu::class, 'menu_id', 'menu_id');
    }

    public function bundlingItems(): HasMany
    {
        return $this->hasMany(PaketBundlingItem::class, 'bundle_menu_id', 'menu_id');
    }

    public function includedInBundles(): HasMany
    {
        return $this->hasMany(PaketBundlingItem::class, 'component_menu_id', 'menu_id');
    }

    public function orderItems(): HasMany
    {
        return $this->hasMany(OrderItem::class, 'menu_id', 'menu_id');
    }

    public function peringatanMargin(): HasMany
    {
        return $this->hasMany(PeringatanMargin::class, 'menu_id', 'menu_id');
    }
}
