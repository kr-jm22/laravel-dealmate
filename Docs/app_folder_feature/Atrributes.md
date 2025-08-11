### Atrribute(속성)
- 특정 클래스, 메서드에 메타데이터 선언적으로 부여가능
- 이 속성 실제로 동작하게 하는건 미들웨어, 커스텀 리졸버, 컨트롤러 디스패치 확장 등,

```
#[RequiresPlus]
class GoogleCallbackController extends Controller
```

- 위 코드에는 GoogleCallbackController 에 Attribute를 부여한 것
- Attribute에 정의한 코드에 따라, 조건검증, 동작이 가능해짐

---
```
#[Attribute(Attribute::TARGET_METHOD | Attribute::TARGET_CLASS)]
class RequiresPlus
{
    public function __construct(public int $code = Response::HTTP_FORBIDDEN)
    {
    }
}
```
- 위 코드에서 TARGET_METHOD | TARGET_CLASS는 이 속성이 클래스 또는 메서드에 적용 가능하다는 뜻
- 생성자에 code파라미터 를 받을 수 있음


---
주로 사용되는 시점
- 접근제어, 로깅, 권한검증, 기능제한에 따라 사용
- GoogleCallbackController 접근 시
  - Request Dispatch에서 해당 Class, Method로 속성을 읽고
  - Attribute가 붙어 있다면, 그에 따른 판단여부
  - 아니라면 기재되어 있는 응답코드로 응답반환

동작할 수 있게 만들려면
- Attribute를 미들웨어에서 감지하기
- RouteServiceProvider 또는 커스텀 Dispatcher에서 Reflection 사용 가능


사용 예시
1. Controller 에 해당 Attribute를 포함하고 있는지를 체크하기
2. 결국엔 해당 Controller에 대한 권한검증, 기능제한 인 것 같음..
3. 
