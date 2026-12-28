<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateWarungRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    protected function prepareForValidation(): void
    {
        if ($this->has('no_hp')) {
            $this->merge([
                'no_hp' => preg_replace('/\D+/', '', (string) $this->input('no_hp')),
            ]);
        }
    }

    public function rules(): array
    {
        return [
            'nama_warung' => ['sometimes', 'required', 'string', 'max:150'],
            'nama_pemilik' => ['sometimes', 'required', 'string', 'max:120'],
            'alamat' => ['nullable', 'string', 'max:500'],
            'no_hp' => ['sometimes', 'required', 'string', 'min:9', 'max:20'],
            'is_open' => ['sometimes', 'boolean'],
            'menerima_antar' => ['sometimes', 'boolean'],
            'biaya_antar_flat' => ['sometimes', 'numeric', 'min:0'],
        ];
    }
}
