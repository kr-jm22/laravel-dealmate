# 팀 공용 ‘레이어별 Role 가이드’

> 목표: **중복/누수 없이** 빠르게 협업  
> 핵심 원칙: **Builder = 쿼리 어휘**, **Repository = 유즈케이스 문장**, **Service = 비즈니스 로직**

---

## 0) 공통 원칙

- **Controller는 얇게**: 검증(Request) → 권한(Policy) → **Service 호출** → 응답(Resource/Response)
- **비즈니스 로직은 Service**, **DB 질의는 Repository**, **쿼리 스코프는 Builder**
- **Model**은 엔티티 정의/관계/액세서 + **간단한 팩토리/유틸**만
- **중복 금지**: 접근성/정렬/집계 같은 규칙은 **Builder 한 곳**에만 선언
- **테스트 우선**: Builder/Repository/Service 단위 테스트, Controller는 통합 위주

---

## 1) 역할 카드 (Role Cards)

### A) Controller Owner
**책임**
- 라우트 엔드포인트, 입력 수집, 호출 순서 제어  
  **Do**
- FormRequest 바인딩, `authorize()` 호출, Service 호출, 응답 반환  
  **Don’t**
- Eloquent 쿼리/파일 I/O/외부 API 직접 호출 (→ Repository/Service로 위임)

---

### B) Request/Rule Owner (검증)
**책임**
- 파라미터 유효성·형식(DataURL 등) 검증  
  **Do**
- DTO/ValueObject `fromRequest()` 제공  
  **Don’t**
- 도메인 판단/비즈니스 규칙 포함 (→ Service)

---

### C) Policy Owner (권한)
**책임**
- CE/Plus 분기, 소유자·조직, Unknown/Various 접근 허용 판단  
  **Do**
- 빠른 조회, 무거운 조인 지양  
  **Don’t**
- 저장/정합성 처리 (→ Service)

---

### D) Service Owner (비즈니스 로직)
**책임**
- 도메인 규칙(중복명, 상태전이), 파일 교체 시 이전 정리, 썸네일 생성, 외부 연계  
  **Do**
- Repository 조합, 이벤트/잡 디스패치, 캐시 무효화, 트랜잭션 경계  
  **Don’t**
- 응답 포맷 의존 로직 (→ Resource/Response)

---

### E) Repository Owner (유즈케이스 쿼리)
**책임**
- **완성형 질의**: 목록/검색/정렬/페이지네이션/집계  
  **Do**
- 여러 **Builder 스코프 조합**, 정렬 화이트리스트/노멀라이즈  
  **Don’t**
- 비즈니스 판단(→ Service), 스코프 중복 구현(→ Builder 재사용)

---

### F) Builder Owner (엔티티별 쿼리 “어휘”)
**책임**
- `accessibleBy()`, `isStandard()`, `withPlayCount()`, `sort()` 등 재사용 스코프  
  **Do**
- **단일 출처(SSOT)** 로 접근성·정렬 규칙 정의  
  **Don’t**
- 화면/유즈케이스 의존 로직 (→ Repository)

---

### G) Model Owner (엔티티)
**책임**
- 스키마/관계/캐스트/액세서, 라우트키(`public_id`), 간단한 팩토리/유틸(`getOrCreate`)
- `newEloquentBuilder()`로 커스텀 Builder 연결  
  **Don’t**
- 목록성/복잡 쿼리 (→ Repository/Builder)

---

### H) Resource/Response Owner (출력)
**책임**
- API 응답 포맷(JSON)과 브로드캐스트 페이로드 일관화  
  **Do**
- `BroadcastableResponse` 패턴 사용, N+1 방지 로딩 최적화

---

### I) Job/Listener Owner (비동기)
**책임**
- 파일 정리/동기화/알림 등 지연 작업  
  **Do**
- 재시도/실패 처리, 로깅

---

### J) Provider/Config Owner
**책임**
- 인터페이스→구현 바인딩(DI), 외부 클라이언트 구성, 캐시/큐/브로드캐스트 설정  
  **Do**
- 환경별(테스트/로컬/프로덕션) 전략 차등 바인딩

---

## 2) 결정 트리 (어디에 넣을까?)

1) **DB에서 뭘 가져온다?**
    - 반복되는 필터/정렬/집계/접근성 → **Builder**
    - 화면/유즈케이스 완성 결과(검색·페이지네이션·조합) → **Repository**
2) **도메인 규칙/상태전이/외부 연계?** → **Service**
3) **입력 검증/포맷?** → **Request/Rule**
4) **누가 할 수 있나?**(에디션/소유권) → **Policy**
5) **응답 형태/WS 이벤트?** → **Resource/Response**
6) **엔티티 정의/관계/간단 유틸?** → **Model**

---

## 3) 작업 시퀀스 (엔드포인트 한 개 기준)

1) **Request**: rules + DTO `fromRequest()`
2) **Controller**: Request 주입 → `authorize()` → Service 호출
3) **Service**: 비즈 규칙, Repository 호출, 이벤트/잡/캐시
4) **Repository**: Builder 스코프 조합으로 쿼리
5) **Response/Resource**: 출력 포맷/브로드캐스트
6) **Test**: Request·Policy·Service·Repository 단위 + E2E

---

## 4) PR 리뷰 체크리스트

- [ ] Controller에 쿼리 없음(→ Repository)
- [ ] Repository가 **Builder 스코프 재사용**(중복 SQL 없음)
- [ ] Service에 비즈니스 규칙 집약(Controller/Repository로 누수 없음)
- [ ] Policy는 허용/불허만, 무거운 조인 없음
- [ ] Request는 형식/범위 검증만(도메인 판단 없음)
- [ ] Resource/Response가 API/WS 페이로드 일관화
- [ ] 단위/통합 테스트 포함, N+1 없음

---

## 5) 코드 소유 예시 매핑 (albums/)

- **Builder**: `AlbumBuilder` (쿼리 규칙/스코프)
- **Repository**: `AlbumRepository` (목록/검색/집계/페이지네이션)
- **Service**: `AlbumService` (이름 충돌, Unknown 금지, 썸네일 트리거 등)
- **Policy**: `AlbumPolicy`
- **Requests**: `AlbumUpdateRequest`, `UploadAlbumCoverRequest`
- **Response**: `AlbumCoverUpdatedResponse`(옵션, HTTP/WS 겸용)
- **Controller**: `UpdateAlbumController`, `UploadAlbumCoverController`, `FetchAlbumThumbnailController`

---

## 6) Definition of Done (DoD)

- 기능 흐름 문서화(시퀀스 1~6 매칭)
- 레이어 배치 합의 준수(결정 트리 통과)
- 단위/통합 테스트 그린
- 성능(N+1)·권한·검증·에러 메시지 확인
- 로그/모니터링 포인트 추가(잡/외부 연계)



---

## Vaules에 Object를 사용하는 이유

- Http 의존성 차단
- 검증 완료 보장 
- 타입/의미 안정성 
- 변경 용이성
- 테이스 용이성
- 보안, 사이드 이펙트 보안
- 


꼭 Eloquent를 Service에 쓰지 말라는 법은 없음. 단순한 조회같은 경우에는 홣용해도 괜찮음.



store() -> UserResource
