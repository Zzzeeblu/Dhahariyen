<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateJamOperasionalRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        return [
            'jadwal' => ['required', 'array', 'min:1', 'max:7'],
            'jadwal.*.hari' => ['required', 'integer', 'between:1,7', 'distinct'],
            'jadwal.*.jam_buka' => ['required', 'date_format:H:i'],
            'jadwal.*.jam_tutup' => ['required', 'date_format:H:i'],
            'jadwal.*.is_libur' => ['required', 'boolean'],
        ];
    }
}
