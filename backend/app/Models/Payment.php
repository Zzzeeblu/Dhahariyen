<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Payment extends Model
{
    use BelongsToWarung;
    protected $table = 'payments';

    protected $primaryKey = 'payment_id';

    public $timestamps = false;

    protected $fillable = [
        'order_id',
        'shift_id',
        'verified_by_user_id',
        'metode_pembayaran',
        'jumlah_tagihan',
        'uang_diterima',
        'uang_kembalian',
        'referensi_pembayaran',
        'status_pembayaran',
        'waktu_bayar',
        'klaim_bayar_at',
        'bukti_pembayaran_url',
    ];

    protected function casts(): array
    {
        return [
            'jumlah_tagihan' => 'float',
            'uang_diterima' => 'float',
            'uang_kembalian' => 'float',
            'waktu_bayar' => 'datetime',
            'klaim_bayar_at' => 'datetime',
        ];
    }

    public function order(): BelongsTo
    {
        return $this->belongsTo(Order::class, 'order_id', 'order_id');
    }

    public function shift(): BelongsTo
    {
        return $this->belongsTo(KasirShift::class, 'shift_id', 'shift_id');
    }

    public function verifiedBy(): BelongsTo
    {
        return $this->belongsTo(User::class, 'verified_by_user_id', 'user_id');
    }
}
