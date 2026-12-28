<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Pelanggan extends Model
{
    use BelongsToWarung;
    protected $table = 'pelanggan';

    protected $primaryKey = 'pelanggan_id';

    public const UPDATED_AT = null;

    protected $fillable = [
        'nama_pelanggan',
        'no_telepon',
        'alamat_utama',
        'created_at',
    ];

    protected function casts(): array
    {
        return [
            'no_telepon' => 'encrypted',
            'alamat_utama' => 'encrypted',
            'created_at' => 'datetime',
        ];
    }

    public function orders(): HasMany
    {
        return $this->hasMany(Order::class, 'pelanggan_id', 'pelanggan_id');
    }
}
