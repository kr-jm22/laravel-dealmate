
1. Bootstrap/provider.php
   2. ServiceProvider 로딩할 프로바이더 정리해놓는 곳 (왜 여기에 정리해두는지? 실행순서 혹은 개념에 대한 것)
   3. ServiceProvider 역활은 컨테이너 바인딩, 이벤트 리스너 등록, 매크로 등록, 설정병합, 라우팅/미들웨어 등 프레임 확장 지점 담당
2. index.php -> vendor/autoload.php, bootstrap/app.php 컨테이너 인스턴스 생성 (미리 인스턴스를 생성한다라)
3. 커널 부트스트랩 : 환경 변수로드 -> 설정로드 -> 예외 처리기 등록 -> 파사드 등록.. 
4. 프로바이더 등록 : 목록에 있는 모든 ServiceProiver를 register() 메서도로 호출. register() 끝나면 boot() 실행
5. 이후에 모든 register()된 인스턴스의 boot() 매서드를 호출.. 여기서 다른 프로바이더가 등록해 둔 의존성을 안전하게 주입하여 사용..
6. 라우트 로드, 이벤트/리스너 연결, 뷰컴포즈.. 등 실행 준비 마무리
7. 요청 디스패치/아티즌 실행 -> 웹 요청은 라우팅,미들웨어 거쳐 컨트롤러로, 콘솔명령은 커맨드 핸들러로 

아래의 코드에서는 register() : 무엇을 컨테이너에 넣을지 ( 의존성 주입)
boot() : 실행을 위해 연결/초기화 ..
```
use Illuminate\Support\ServiceProvider;

class YouTubeServiceProvider extends ServiceProvider
{
    public function register()
    {
        // 의존성 바인딩 (컨테이너 등록)
        $this->app->singleton(YouTubeClient::class, function ($app) {
            $key = config('services.youtube.key');
            return new YouTubeClient($key);
        });
    }

    public function boot()
    {
        // 다른 프로바이더 등록 이후 실행됨
        // 이벤트 리스너, 라우트, 매크로, 설정 병합 등
        // Event::listen(...); Route::middleware(...); 등
    }
}
```


1. 요청마다 실행됨
2. 지연 로딩 -> 일부 프로바이더는 서비스 명시를 통해 필요한 시점때 부터 부팅/등록 할 수 있음..
