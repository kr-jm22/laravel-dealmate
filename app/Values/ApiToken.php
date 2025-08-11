<?php

namespace App\Values;

use Illuminate\Contracts\Support\Arrayable;
use Laravel\Sanctum\NewAccessToken;

final class ApiToken implements Arrayable
{
    private function __construct(public string $apiToken)
    {
    }

    public static function fromAccessTokens(NewAccessToken $api): self
    {
        return new self($api->plainTextToken);
    }

    public function toArray(): array
    {
        return [
            'token' => $this->apiToken
        ];
    }
}
