<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class OrderItem extends Model
{
    protected $table = 'order_items';

    protected $primaryKey = 'order_item_id';

    public $timestamps = false;

    protected $fillable = [
        'order_id',
        'menu_id',
        'varian_id',
        'qty',
        'harga_satuan',
        'hpp_satuan',
        'subtotal',
        'catatan_item',
    ];

    protected function casts(): array
    {
        return [
            'qty' => 'integer',
            'harga_satuan' => 'float',
            'hpp_satuan' => 'float',
            'subtotal' => 'float',
        ];
    }

    public function order(): BelongsTo
    {
        return $this->belongsTo(Order::class, 'order_id', 'order_id');
    }

    public function menu(): BelongsTo
    {
        return $this->belongsTo(MenuItem::class, 'menu_id', 'menu_id');
    }

    public function varian(): BelongsTo
    {
        return $this->belongsTo(MenuVarian::class, 'varian_id', 'varian_id');
    }
}
