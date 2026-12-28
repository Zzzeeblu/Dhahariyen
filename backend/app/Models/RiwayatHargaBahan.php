<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RiwayatHargaBahan extends Model
{
    protected $table = 'riwayat_harga_bahan';

    protected $primaryKey = 'price_log_id';

    public $timestamps = false;

    protected $fillable = [
        'bahan_id',
        'pemasok_id',
        'recorded_by_user_id',
        'sumber_harga',
        'tanggal_catat',
        'harga_per_satuan_dasar',
        'qty_beli',
        'total_belanja',
    ];

    protected function casts(): array
    {
        return [
            'tanggal_catat' => 'date:Y-m-d',
            'harga_per_satuan_dasar' => 'float',
            'qty_beli' => 'float',
            'total_belanja' => 'float',
        ];
    }

    public function bahan(): BelongsTo
    {
        return $this->belongsTo(BahanBaku::class, 'bahan_id', 'bahan_id');
    }

    public function pemasok(): BelongsTo
    {
        return $this->belongsTo(Pemasok::class, 'pemasok_id', 'pemasok_id');
    }

    public function recordedBy(): BelongsTo
    {
        return $this->belongsTo(User::class, 'recorded_by_user_id', 'user_id');
    }
}
