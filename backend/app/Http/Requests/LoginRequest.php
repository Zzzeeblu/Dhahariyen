<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class LoginRequest extends FormRequest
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
            'no_hp' => ['required', 'string', 'min:9', 'max:20'],
            'pin' => ['required', 'digits:6'],
        ];
    }
}
