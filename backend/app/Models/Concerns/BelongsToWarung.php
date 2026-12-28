<?php

namespace App\Models\Concerns;

use App\Support\WarungContext;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;

trait BelongsToWarung
{
    public static function bootBelongsToWarung(): void
    {
        static::addGlobalScope('warung', function (Builder $builder): void {
            $warungId = WarungContext::id();
            if ($warungId !== null) {
                $builder->where($builder->qualifyColumn('warung_id'), $warungId);
            }
        });

        static::creating(function (Model $model): void {
            if (empty($model->warung_id) && ($warungId = WarungContext::id()) !== null) {
                $model->warung_id = $warungId;
            }
        });
    }

    public function initializeBelongsToWarung(): void
    {
        if (! in_array('warung_id', $this->fillable, true)) {
            $this->fillable[] = 'warung_id';
        }
    }
}
