<?php

namespace App\Policies;

use App\Models\User;
use App\Models\WarungSetting;

class WarungPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasRole('owner', 'kasir', 'dapur', 'kurir');
    }

    public function update(User $user, ?WarungSetting $warung = null): bool
    {
        return $user->hasRole('owner');
    }
}
