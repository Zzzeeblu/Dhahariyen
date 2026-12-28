<?php

namespace App\Policies;

use App\Models\Order;
use App\Models\User;

class OrderPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasRole('owner', 'kasir', 'dapur');
    }

    public function view(User $user, Order $order): bool
    {
        if ($user->hasRole('owner', 'kasir')) {
            return true;
        }

        if ($user->hasRole('dapur')) {
            return in_array($order->order_status, ['accepted', 'preparing', 'ready'], true);
        }

        if ($user->hasRole('kurir')) {
            return $order->delivery && $order->delivery->kurir_user_id === $user->user_id;
        }

        return false;
    }

    public function create(User $user): bool
    {
        return $user->hasRole('owner', 'kasir');
    }

    public function transition(User $user, Order $order): bool
    {
        if ($user->hasRole('owner', 'kasir')) {
            return true;
        }

        if ($user->hasRole('dapur')) {
            return in_array($order->order_status, ['accepted', 'preparing'], true);
        }

        return false;
    }

    public function cancel(User $user, Order $order): bool
    {
        return $user->hasRole('owner', 'kasir');
    }
}
