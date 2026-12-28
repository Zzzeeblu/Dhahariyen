<?php

namespace App\Policies;

use App\Models\KasirShift;
use App\Models\User;

class ShiftPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasRole('owner', 'kasir');
    }

    public function open(User $user): bool
    {
        return $user->hasRole('owner', 'kasir');
    }

    public function close(User $user, KasirShift $shift): bool
    {
        if ($user->hasRole('owner')) {
            return true;
        }

        return $user->hasRole('kasir') && $shift->user_id === $user->user_id;
    }
}
