<?php

namespace App\Models;

use App\Support\WarungContext;
use Illuminate\Database\Eloquent\Model;

class WarungSetting extends Model
{
    protected $table = 'warung_settings';

    protected $fillable = [
        'nama_warung',
        'nama_pemilik',
        'alamat',
        'no_hp',
        'is_open',
        'qris_image_url',
        'qris_pengantaran_image_url',
        'menerima_antar',
        'biaya_antar_flat',
    ];

    protected function casts(): array
    {
        return [
            'is_open' => 'boolean',
            'menerima_antar' => 'boolean',
            'biaya_antar_flat' => 'float',
        ];
    }

    public static function current(): ?self
    {
        $warungId = WarungContext::id();
        if ($warungId !== null) {
            return self::query()->find($warungId);
        }

        return self::query()->first();
    }

    public function qrisForFulfillment(?string $fulfillmentMethod): ?string
    {
        if ($fulfillmentMethod === 'self_delivery' && ! empty($this->qris_pengantaran_image_url)) {
            return $this->qris_pengantaran_image_url;
        }

        return $this->qris_image_url;
    }
}
