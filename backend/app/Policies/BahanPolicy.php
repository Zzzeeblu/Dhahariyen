<?php

namespace App\Policies;

use App\Models\BahanBaku;
use App\Models\User;

class BahanPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasRole('owner');
    }

    public function create(User $user): bool
    {
        return $user->hasRole('owner');
    }

    public function update(User $user, ?BahanBaku $bahan = null): bool
    {
        return $user->hasRole('owner');
    }

    public function delete(User $user, BahanBaku $bahan): bool
    {
        return $user->hasRole('owner');
    }
}
