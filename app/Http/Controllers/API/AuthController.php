<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\LoginRequest;
use App\Services\AuthenticationService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Closure;
use Illuminate\Http\Response as ResponseAlias;
use Throwable;
class AuthController extends Controller
{
    public function __construct(private readonly AuthenticationService $auth)
    {
    }
    //

    public function login(LoginRequest $request): JsonResponse
    {
        try{
            $apiToken = $this->auth->login($request->email, $request->password);
        }catch (Throwable){
            abort(ResponseAlias::HTTP_UNAUTHORIZED, '비밀번호 확인 필요');
        }

        return response()->json($apiToken->toArray());
    }

    private function throttleLoginRequest(Closure $callback, Request $request){

    }

}
