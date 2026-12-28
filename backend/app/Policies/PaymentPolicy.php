<?php

namespace App\Policies;

use App\Models\KasirShift;
use App\Models\Payment;
use App\Models\User;

class PaymentPolicy
{
    public function create(User $user): bool
    {
        return $user->hasRole('owner', 'kasir');
    }

    public function verify(User $user, Payment $payment): bool
    {
        return $user->hasRole('owner', 'kasir');
    }
}
