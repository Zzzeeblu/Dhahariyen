<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class StoreUserRequest extends FormRequest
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
            'nama' => ['required', 'string', 'max:120'],
            'no_hp' => ['required', 'string', 'min:9', 'max:20', 'unique:users,username'],
            'role' => ['required', Rule::in(['owner', 'kasir', 'dapur', 'kurir'])],
            'pin' => ['required', 'digits:6'],
            'is_active' => ['sometimes', 'boolean'],
        ];
    }
}
