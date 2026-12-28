<?php

namespace App\Policies;

use App\Models\User;

class UserPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasRole('owner');
    }

    public function view(User $user, User $target): bool
    {
        return $user->warung_id === $target->warung_id
            && ($user->hasRole('owner') || $user->user_id === $target->user_id);
    }

    public function create(User $user): bool
    {
        return $user->hasRole('owner');
    }

    public function update(User $user, User $target): bool
    {
        return $user->warung_id === $target->warung_id && $user->hasRole('owner');
    }

    public function delete(User $user, User $target): bool
    {
        return $user->warung_id === $target->warung_id
            && $user->hasRole('owner')
            && $user->user_id !== $target->user_id;
    }
}
