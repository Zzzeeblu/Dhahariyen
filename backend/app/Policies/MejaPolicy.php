<?php

namespace App\Policies;

use App\Models\Meja;
use App\Models\User;

class MejaPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasRole('owner', 'kasir');
    }

    public function create(User $user): bool
    {
        return $user->hasRole('owner');
    }

    public function update(User $user, Meja $meja): bool
    {
        return $user->hasRole('owner', 'kasir');
    }

    public function delete(User $user, Meja $meja): bool
    {
        return $user->hasRole('owner');
    }
}
