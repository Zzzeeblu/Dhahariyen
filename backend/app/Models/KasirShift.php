<?php

namespace App\Models;

use App\Models\Concerns\BelongsToWarung;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class KasirShift extends Model
{
    use BelongsToWarung;
    protected $table = 'kasir_shifts';

    protected $primaryKey = 'shift_id';

    public $timestamps = false;

    protected $fillable = [
        'user_id',
        'waktu_buka',
        'waktu_tutup',
        'kas_awal',
        'kas_akhir_sistem',
        'kas_akhir_aktual',
        'selisih_kas',
        'status_shift',
        'catatan',
    ];

    protected function casts(): array
    {
        return [
            'waktu_buka' => 'datetime',
            'waktu_tutup' => 'datetime',
            'kas_awal' => 'float',
            'kas_akhir_sistem' => 'float',
            'kas_akhir_aktual' => 'float',
            'selisih_kas' => 'float',
        ];
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id', 'user_id');
    }

    public function payments(): HasMany
    {
        return $this->hasMany(Payment::class, 'shift_id', 'shift_id');
    }
}
