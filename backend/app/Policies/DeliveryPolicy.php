<?php

namespace App\Policies;

use App\Models\Delivery;
use App\Models\User;

class DeliveryPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasRole('owner', 'kasir', 'kurir');
    }

    public function view(User $user, Delivery $delivery): bool
    {
        if ($user->hasRole('owner', 'kasir')) {
            return true;
        }

        return $user->hasRole('kurir') && $delivery->kurir_user_id === $user->user_id;
    }

    public function manage(User $user): bool
    {
        return $user->hasRole('owner', 'kasir');
    }

    public function updateStatus(User $user, Delivery $delivery): bool
    {
        if ($user->hasRole('owner', 'kasir')) {
            return true;
        }

        return $user->hasRole('kurir') && $delivery->kurir_user_id === $user->user_id;
    }
}
