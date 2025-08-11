
1. sanctum를 composer로 설치하기
``` 
composer require laravel/sanctum

php artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider"
php artisan migrate  # personal_access_tokens 테이블 생성  
```

2. env 세팅 
```
SESSION_DRIVER=redis              # 파일/DB도 가능
SESSION_DOMAIN=.example.com       # 서브도메인 공유 시
APP_URL=https://app.example.com
FRONTEND_URL=https://app.example.com
SANCTUM_STATEFUL_DOMAINS=app.example.com,localhost:3000,127.0.0.1:3000
```



- AuthController
- [AuthenticationService.php](../app/Services/AuthenticationService.php)
- [LoginRequest.php](../app/Http/Requests/Auth/LoginRequest.php)
- 

TokenManager (Service) -> CompositeToken (DTO) -> AuthenticationService (Service) -> UserController (Controller) -> response

throttleLoginRequest -> Request 검증 -> callback 실행 [ AuthService -> login() ]

AuthenticationService [ login() -> userRepository -> find(), Hash Rehash여부 체크 -> Hash make -> save -> logUserIn() ]

### logUserIn(User) : CompositeToken
1. AuthController -> login: JsonResponse -> (AuthenticationService, login)
1. AuthenticationService -> login: CompositeToken -> loginUserIn:CompositeToken -> (tokenManager, createCompositeToken)
1. tokenManager -> createCompositeToken(User):JSON
2. createCompositeToken -> CompositeToken(DTO) -> fromAcessToken -> AcessToken,plainText
3. 


AuthController (login, throttleLoginRequest) ->  AuthService(login)



1. Sanctum 을 통해서 토큰값을 발급. 이게 User와 같은 모델에서 trait 으로 사용하면 DB에 personal_token값이 DB와 묶여서 만들어지나
2. 
