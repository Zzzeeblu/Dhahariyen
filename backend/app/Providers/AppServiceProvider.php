<?php

namespace App\Providers;

use App\Models\BahanBaku;
use App\Models\Delivery;
use App\Models\KasirShift;
use App\Models\Meja;
use App\Models\MenuItem;
use App\Models\Order;
use App\Models\Payment;
use App\Models\User;
use App\Models\WarungSetting;
use App\Policies\BahanPolicy;
use App\Policies\DeliveryPolicy;
use App\Policies\MejaPolicy;
use App\Policies\MenuPolicy;
use App\Policies\OrderPolicy;
use App\Policies\PaymentPolicy;
use App\Policies\ShiftPolicy;
use App\Policies\UserPolicy;
use App\Policies\WarungPolicy;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        Gate::policy(User::class, UserPolicy::class);
        Gate::policy(WarungSetting::class, WarungPolicy::class);
        Gate::policy(MenuItem::class, MenuPolicy::class);
        Gate::policy(BahanBaku::class, BahanPolicy::class);
        Gate::policy(Meja::class, MejaPolicy::class);
        Gate::policy(Order::class, OrderPolicy::class);
        Gate::policy(Delivery::class, DeliveryPolicy::class);
        Gate::policy(Payment::class, PaymentPolicy::class);
        Gate::policy(KasirShift::class, ShiftPolicy::class);

        Gate::define('access-laporan', fn (User $user) => $user->hasRole('owner'));
        Gate::define('access-laporan-shift', fn (User $user) => $user->hasRole('owner', 'kasir'));
        Gate::define('access-analitik', fn (User $user) => $user->hasRole('owner'));
        Gate::define('manage-pemasok', fn (User $user) => $user->hasRole('owner'));
        Gate::define('manage-kategori', fn (User $user) => $user->hasRole('owner'));

        RateLimiter::for('login', function (Request $request) {
            $phone = preg_replace('/\D+/', '', (string) $request->input('no_hp', ''));

            return Limit::perMinute(5)->by($phone.'|'.$request->ip());
        });

        RateLimiter::for('public-api', function (Request $request) {
            return Limit::perMinute(60)->by($request->ip());
        });

        RateLimiter::for('public-order', function (Request $request) {
            return Limit::perMinute(20)->by($request->ip());
        });
    }
}
