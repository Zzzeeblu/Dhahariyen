<?php

namespace App\Support;

use Illuminate\Support\Facades\Auth;

class WarungContext
{
    private static ?int $overrideId = null;

    public static function set(?int $warungId): void
    {
        self::$overrideId = $warungId;
    }

    public static function clear(): void
    {
        self::$overrideId = null;
    }

    /**
     * @template T
     *
     * @param  callable(): T  $callback
     * @return T
     */
    public static function runWith(?int $warungId, callable $callback): mixed
    {
        $previous = self::$overrideId;
        self::$overrideId = $warungId;

        try {
            return $callback();
        } finally {
            self::$overrideId = $previous;
        }
    }

    public static function id(): ?int
    {
        if (self::$overrideId !== null) {
            return self::$overrideId;
        }

        // Pakai hasUser() agar tidak memicu autentikasi ulang/rekursi pada User model
        foreach (['sanctum', null] as $guard) {
            $g = Auth::guard($guard);
            if ($g->hasUser()) {
                $wid = $g->user()?->warung_id;

                return $wid ? (int) $wid : null;
            }
        }

        return null;
    }
}
