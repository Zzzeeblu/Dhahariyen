<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PaketBundlingItem extends Model
{
    protected $table = 'paket_bundling_items';

    protected $primaryKey = 'bundle_item_id';

    public $timestamps = false;

    protected $fillable = [
        'bundle_menu_id',
        'component_menu_id',
        'qty',
    ];

    protected function casts(): array
    {
        return [
            'qty' => 'integer',
        ];
    }

    public function bundleMenu(): BelongsTo
    {
        return $this->belongsTo(MenuItem::class, 'bundle_menu_id', 'menu_id');
    }

    public function componentMenu(): BelongsTo
    {
        return $this->belongsTo(MenuItem::class, 'component_menu_id', 'menu_id');
    }
}
