<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Order extends Model
{
    use BelongsToWarung;
    protected $table = 'orders';

    protected $primaryKey = 'order_id';

    public $timestamps = false;

    public const VALID_TRANSITIONS = [
        'pending' => ['accepted', 'cancelled'],
        'accepted' => ['preparing', 'cancelled'],
        'preparing' => ['ready', 'cancelled'],
        'ready' => ['completed'],
        'completed' => [],
        'cancelled' => [],
    ];

    protected $fillable = [
        'nomor_order',
        'client_order_uuid',
        'external_order_ref',
        'order_channel',
        'fulfillment_method',
        'order_status',
        'meja_id',
        'pelanggan_id',
        'kasir_user_id',
        'waktu_pesan',
        'waktu_selesai_dapur',
        'gross_amount',
        'diskon_amount',
        'platform_fee',
        'payout_amount',
        'catatan_umum',
        'public_token',
    ];

    protected function casts(): array
    {
        return [
            'waktu_pesan' => 'datetime',
            'waktu_selesai_dapur' => 'datetime',
            'gross_amount' => 'float',
            'diskon_amount' => 'float',
            'platform_fee' => 'float',
            'payout_amount' => 'float',
        ];
    }

    public function canTransitionTo(string $nextStatus): bool
    {
        return in_array($nextStatus, self::VALID_TRANSITIONS[$this->order_status] ?? [], true);
    }

    public function meja(): BelongsTo
    {
        return $this->belongsTo(Meja::class, 'meja_id', 'meja_id');
    }

    public function pelanggan(): BelongsTo
    {
        return $this->belongsTo(Pelanggan::class, 'pelanggan_id', 'pelanggan_id');
    }

    public function kasir(): BelongsTo
    {
        return $this->belongsTo(User::class, 'kasir_user_id', 'user_id');
    }

    public function items(): HasMany
    {
        return $this->hasMany(OrderItem::class, 'order_id', 'order_id');
    }

    public function payments(): HasMany
    {
        return $this->hasMany(Payment::class, 'order_id', 'order_id');
    }

    public function latestPayment(): HasOne
    {
        return $this->hasOne(Payment::class, 'order_id', 'order_id')->latestOfMany('payment_id');
    }

    public function delivery(): HasOne
    {
        return $this->hasOne(Delivery::class, 'order_id', 'order_id');
    }
}
