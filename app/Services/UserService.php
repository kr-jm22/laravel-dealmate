<?php

namespace App\Services;

use App\Models\User;
use App\Repositories\UserRepository;
use App\Values\ReigsterUser;
use Illuminate\Support\Facades\Hash;

class UserService
{
    /**
     * Create a new class instance.
     */
    public function __construct(
        private readonly UserRepository $userRepository,
    )
    {}

    public function createUser(ReigsterUser $data):User
    {
        return User::query()->create([
            'name' => $data->name,
            'email' => $data->email,
            'password' => Hash::make($data->password),
        ]);
    }

}
