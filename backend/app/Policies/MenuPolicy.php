<?php

namespace App\Policies;

use App\Models\MenuItem;
use App\Models\User;

class MenuPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasRole('owner', 'kasir', 'dapur');
    }

    public function create(User $user): bool
    {
        return $user->hasRole('owner');
    }

    public function update(User $user, ?MenuItem $menu = null): bool
    {
        return $user->hasRole('owner');
    }

    public function toggleTersedia(User $user, MenuItem $menu): bool
    {
        return $user->hasRole('owner', 'kasir');
    }

    public function delete(User $user, MenuItem $menu): bool
    {
        return $user->hasRole('owner');
    }
}
