<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class KategoriMenu extends Model
{
    use BelongsToWarung;
    protected $table = 'kategori_menu';

    protected $primaryKey = 'kategori_id';

    public $timestamps = false;

    protected $fillable = [
        'nama_kategori',
        'deskripsi',
    ];

    public function menuItems(): HasMany
    {
        return $this->hasMany(MenuItem::class, 'kategori_id', 'kategori_id');
    }
}
