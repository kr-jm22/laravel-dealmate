<?php

namespace App\Services;

use App\Exceptions\InvalidCredentialsException;
use App\Models\User;
use App\Repositories\UserRepository;
use App\Values\ApiToken;
use Illuminate\Support\Facades\Hash;

class AuthenticationService
{


    /**
     * UserRepository
     * TokenManager
     * PasswordBroker
     */
    public function __construct(
        private readonly UserRepository $userRepository,
        private readonly TokenManager $tokenManager,
    )
    {
    }

    public function login(string $email, string $password): ApiToken
    {
        $user = $this->userRepository->findFirstWhere('email', $email);

        if(!$user || !Hash::check($password, $user->password)) {
            throw new InvalidCredentialsException();
        }

        return $this->logUserIn($user);

    }

    public function logUserIn(User $user): ApiToken
    {
        return $this->tokenManager->createApiToken($user);
    }
}
