<?php

namespace App\Values;

use App\Http\Requests\StoreUserRequest;
use Illuminate\Contracts\Support\Arrayable;
use Laravel\Sanctum\NewAccessToken;

final class ReigsterUser implements Arrayable
{
    private function __construct(
        public ?string $name,
        public ?string $email,
        public ?string $password,
    )
    {
    }

    public static function fromRequest(StoreUserRequest $request): self
    {
        return new self(
            name : $request->input('name'),
            email : $request->input('email'),
            password : $request->input('password'),
        );
    }

    public function toArray(): array
    {
        return [
            'name' => $this->name,
            'email' => $this->email,
            'password' => $this->password,
        ];
    }
}
