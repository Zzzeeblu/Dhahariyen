<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PeringatanMargin extends Model
{
    use BelongsToWarung;
    protected $table = 'peringatan_margin';

    protected $primaryKey = 'alert_id';

    public const UPDATED_AT = null;

    protected $fillable = [
        'bahan_id',
        'menu_id',
        'persentase_kenaikan',
        'hpp_lama',
        'hpp_simulasi_baru',
        'margin_lama',
        'margin_simulasi_baru',
        'rekomendasi_tindakan',
        'status_alert',
        'created_at',
    ];

    protected function casts(): array
    {
        return [
            'persentase_kenaikan' => 'float',
            'hpp_lama' => 'float',
            'hpp_simulasi_baru' => 'float',
            'margin_lama' => 'float',
            'margin_simulasi_baru' => 'float',
            'created_at' => 'datetime',
        ];
    }

    public function bahan(): BelongsTo
    {
        return $this->belongsTo(BahanBaku::class, 'bahan_id', 'bahan_id');
    }

    public function menu(): BelongsTo
    {
        return $this->belongsTo(MenuItem::class, 'menu_id', 'menu_id');
    }
}
