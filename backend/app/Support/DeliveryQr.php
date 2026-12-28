<?php

namespace App\Support;

use App\Models\Meja;

class DeliveryQr
{
    public static function codeForWarung(int $warungId): string
    {
        return 'ANTAR-'.$warungId;
    }

    public static function parseWarungId(string $kodeQr): ?int
    {
        if (preg_match('/^ANTAR-(\d+)$/i', trim($kodeQr), $m) === 1) {
            $id = (int) $m[1];

            return $id > 0 ? $id : null;
        }

        return null;
    }

    public static function isDeliveryCode(string $kodeQr): bool
    {
        return self::parseWarungId($kodeQr) !== null;
    }

    public static function virtualMeja(int $warungId): Meja
    {
        $meja = new Meja;
        $meja->forceFill([
            'meja_id' => null,
            'warung_id' => $warungId,
            'nomor_meja' => 'Pesan Antar',
            'kode_qr' => self::codeForWarung($warungId),
            'kapasitas' => 0,
            'status_meja' => 'tersedia',
        ]);

        return $meja;
    }
}
