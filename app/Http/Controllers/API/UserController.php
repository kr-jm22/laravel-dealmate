<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Requests\StoreUserRequest;
use App\Http\Resources\UserResource;
use App\Repositories\UserRepository;
use App\Services\UserService;
use App\Values\ReigsterUser;


class UserController extends Controller
{

    public function __construct(
        private readonly UserRepository $userRepository,
        private readonly UserService $userService
    ){

    }

    public function index(){
        return UserResource::collection($this->userRepository->getAll());
    }

    public function store(StoreUserRequest $request){
        return UserResource::make($this->userService->createUser(
            ReigsterUser::fromRequest($request)
        ));
    }

    public function update(){

    }

    public function destroy(){

    }

    //
}
