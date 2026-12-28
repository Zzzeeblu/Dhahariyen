<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class RegisterWarungRequest extends FormRequest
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
            'nama_warung' => ['required', 'string', 'max:150'],
            'nama_pemilik' => ['required', 'string', 'max:120'],
            'no_hp' => ['required', 'string', 'min:9', 'max:20', 'unique:users,username', 'unique:users,no_hp'],
            'pin' => ['required', 'digits:6'],
            'alamat' => ['nullable', 'string', 'max:500'],
        ];
    }

    public function messages(): array
    {
        return [
            'no_hp.unique' => 'Nomor HP sudah terdaftar. Silakan login atau pakai nomor lain.',
            'no_hp.min' => 'Nomor HP minimal 9 angka.',
            'pin.digits' => 'PIN wajib 6 angka.',
        ];
    }
}
