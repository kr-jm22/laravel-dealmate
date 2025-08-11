<?php

namespace App\Services;

use App\Models\User;
use App\Values\ApiToken;
use Laravel\Sanctum\NewAccessToken;

class TokenManager
{
    public function createToken(User $user, array $abilities = ['*']): NewAccessToken
    {
        return $user->createToken(config('app.name'), $abilities );
    }

    public function createApiToken(User $user): ApiToken
    {
        return ApiToken::fromAccessTokens( api: $this->createToken($user) );
    }

}
