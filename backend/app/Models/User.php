<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $table = 'users';

    protected $primaryKey = 'user_id';

    public const UPDATED_AT = null;

    protected $fillable = [
        'warung_id',
        'nama',
        'username',
        'password_hash',
        'role',
        'no_hp',
        'is_active',
        'created_at',
    ];

    protected $hidden = [
        'password_hash',
    ];

    protected function casts(): array
    {
        return [
            'warung_id' => 'integer',
            'is_active' => 'boolean',
            'created_at' => 'datetime',
        ];
    }

    public function warung(): BelongsTo
    {
        return $this->belongsTo(WarungSetting::class, 'warung_id', 'id');
    }

    public function getAuthPassword(): string
    {
        return (string) $this->password_hash;
    }

    public function getAuthPasswordName(): string
    {
        return 'password_hash';
    }

    public function hasRole(string ...$roles): bool
    {
        return in_array($this->role, $roles, true);
    }

    public function shifts(): HasMany
    {
        return $this->hasMany(KasirShift::class, 'user_id', 'user_id');
    }

    public function ordersAsKasir(): HasMany
    {
        return $this->hasMany(Order::class, 'kasir_user_id', 'user_id');
    }

    public function deliveriesAsKurir(): HasMany
    {
        return $this->hasMany(Delivery::class, 'kurir_user_id', 'user_id');
    }
}
