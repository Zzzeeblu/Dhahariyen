<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Delivery extends Model
{
    use BelongsToWarung;
    protected $table = 'deliveries';

    protected $primaryKey = 'delivery_id';

    public $timestamps = false;

    protected $fillable = [
        'order_id',
        'kurir_user_id',
        'nama_kurir_eksternal',
        'alamat_pengantaran',
        'no_hp_penerima',
        'biaya_antar',
        'delivery_status',
        'waktu_ditugaskan',
        'waktu_terkirim',
        'catatan_pengantaran',
    ];

    protected function casts(): array
    {
        return [
            'alamat_pengantaran' => 'encrypted',
            'no_hp_penerima' => 'encrypted',
            'biaya_antar' => 'float',
            'waktu_ditugaskan' => 'datetime',
            'waktu_terkirim' => 'datetime',
        ];
    }

    public function order(): BelongsTo
    {
        return $this->belongsTo(Order::class, 'order_id', 'order_id');
    }

    public function kurir(): BelongsTo
    {
        return $this->belongsTo(User::class, 'kurir_user_id', 'user_id');
    }
}
