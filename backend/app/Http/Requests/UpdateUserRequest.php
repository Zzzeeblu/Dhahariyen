<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class UpdateUserRequest extends FormRequest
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
        $userId = $this->route('user')?->user_id;

        return [
            'nama' => ['sometimes', 'required', 'string', 'max:120'],
            'no_hp' => [
                'sometimes',
                'required',
                'string',
                'min:9',
                'max:20',
                Rule::unique('users', 'username')->ignore($userId, 'user_id'),
            ],
            'role' => ['sometimes', 'required', Rule::in(['owner', 'kasir', 'dapur', 'kurir'])],
            'is_active' => ['sometimes', 'boolean'],
        ];
    }
}
