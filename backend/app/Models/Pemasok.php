<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Pemasok extends Model
{
    use BelongsToWarung;
    protected $table = 'pemasok';

    protected $primaryKey = 'pemasok_id';

    public $timestamps = false;

    protected $fillable = [
        'nama_pemasok',
        'no_telepon',
        'alamat',
        'catatan',
    ];

    public function riwayatHarga(): HasMany
    {
        return $this->hasMany(RiwayatHargaBahan::class, 'pemasok_id', 'pemasok_id');
    }
}
