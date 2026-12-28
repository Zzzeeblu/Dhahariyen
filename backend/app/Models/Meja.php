<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Meja extends Model
{
    use BelongsToWarung;
    protected $table = 'meja';

    protected $primaryKey = 'meja_id';

    public $timestamps = false;

    protected $fillable = [
        'nomor_meja',
        'kode_qr',
        'kapasitas',
        'status_meja',
    ];

    protected function casts(): array
    {
        return [
            'kapasitas' => 'integer',
        ];
    }

    public function orders(): HasMany
    {
        return $this->hasMany(Order::class, 'meja_id', 'meja_id');
    }
}
