# 가 볼 곳 — GAI3008 기말 시작 템플릿 (3페이지 데모)

> 이 저장소는 **시작 템플릿**입니다. GitHub에서 **Use this template**으로 복사한 뒤, 이 README의 각 장을 **내 앱 내용으로 바꿔 쓰세요**.
> 지금 들어 있는 예시 앱 "가 볼 곳"은 목록 · 상세 · 추가/수정 폼 3화면이 json-server와 실제로 동작합니다.

---

## 시작하기 (5분)

준비물: Flutter 3.44 이상, Node.js 18 이상.

```bash
# 1) 내 저장소로 복사: GitHub 페이지 위쪽 "Use this template" → Create a new repository
git clone https://github.com/<내 아이디>/<내 저장소>.git
cd <내 저장소>

# 2) 터미널 A — json-server 켜기 (http://localhost:3000/places)
cd server && npm i && npm run mock

# 3) 터미널 B — 앱 실행
flutter pub get
flutter run -d chrome          # 또는 -d macos, Android 에뮬레이터, 실기기

# 4) 확인 3종 (모두 통과하면 커밋 — AGENTS.md)
flutter analyze && flutter test && flutter build web

# 5) docs/goal.md 채우고 첫 커밋 (마지막 줄: AI: 도구 / 받아들임 / 고침 / 버림)
```

| 실행 대상 | 서버 주소 | 바꾸는 곳 |
|---|---|---|
| Chrome · macOS · iOS 시뮬레이터 | `http://localhost:3000` | 기본값 |
| Android 에뮬레이터 | `http://10.0.2.2:3000` | 기본값 (자동) |
| 실기기 (같은 Wi-Fi) | `http://<PC IP>:3000` | `flutter run --dart-define=API_BASE=http://192.168.0.10:3000` |

주소 규칙은 **`lib/config.dart` 한 곳**에만 있습니다. PC IP: macOS `ipconfig getifaddr en0`, Windows `ipconfig`.

### 4상태를 일부러 보기
- 앱 왼쪽 위 ☰ → **데모 상태**: 정상 · 느리게(3초 로딩) · 오류 내기 · 빈 목록
- 또는 시작할 때: `flutter run -d chrome --dart-define=DEMO_STATE=error` (`slow` · `empty`)
- 서버를 끄면 진짜 오류 상태가 나옵니다. 서버 응답을 늦추려면 `npm run mock:slow`.

### 데모 스위치 (☰ 메뉴)
- **다크패턴 예시 보기** (기본 꺼짐): 추가 폼에 "다크패턴 예시"와 "정직한 버전"이 나란히 나옵니다. 값은 저장 · 전송하지 않습니다.
- **움직임 줄이기 (테스트용)**: 기기의 Reduce Motion과 같은 효과 — 목록→상세 Hero 전환이 즉시 바뀝니다.

### 내 앱으로 바꾸기 (이름 바꾸는 순서)
1. `server/db.json`의 `places`를 내 데이터로 (예: `memos`, `todos`, `menus`). `db.seed.json`도 같이.
2. `lib/models/place.dart` → 클래스 이름 · 필드 · `fromJson`/`toJson`
3. `lib/data/place_repository.dart` → 주소(`'places'`)와 클래스 이름
4. `lib/viewmodels/place_view_model.dart` → 내 화면이 공유할 상태
5. `lib/screens/` 3화면 → 내 중간고사 화면 기획서대로. 화면 4 · 5는 `todo_screen.dart` 자리를 바꿔 끼움
6. `test/fakes.dart` → 가짜 데이터도 같이 바꾸고 `flutter test`

---

## 1. 앱 소개 (Abstract)

> 앱 이름, 한 줄 목적, 스크린샷 (200~300자)

**가 볼 곳 (예시)** — 캠퍼스에서 가 보고 싶은 장소를 모아 두고, 즐겨찾기와 메모로 다음 방문을 준비하는 앱입니다.

| 목록 (데이터) | 상세 (즐겨찾기 · AI mock) | 폼 (검증 · 다크패턴 비교) | 오류 상태 |
|---|---|---|---|
| ![목록](docs/screenshots/01_list_data.png) | ![상세](docs/screenshots/02_detail_favorite_ai.png) | ![폼](docs/screenshots/03_form_validation.png) | ![오류](docs/screenshots/06_state_error.png) |

더 보기: `docs/screenshots/` — 즐겨찾기 공유(02b), POST 후 목록(05), PATCH 후 상세(05b), 빈(07), 로딩(08).

## 2. 문제와 목적 (Introduction)

> 누구의 어떤 순간인지, 근거(리뷰 · 고객 여정), 이뤘는지 판단하는 기준

- 누구 · 어떤 순간: (작성)
- 근거: (리뷰 한 줄 또는 고객 여정 최저점)
- 판단 기준: (작성)

## 3. 사용 기술 (Background)

> 최소 기술 4가지와 Provider · json-server를 어디에 썼는지 — 아래는 템플릿 기준, 내 앱에 맞게 고치세요.

| 기술 | 어디에 |
|---|---|
| Future · async/await | `lib/data/place_repository.dart` (GET·POST·PATCH), `place_form_screen.dart` `_submit()`, `place_detail_screen.dart` `_edit()` |
| Stateless · Stateful 구분 | Stateless: `PlaceListScreen`, `PlaceTile`, `TodoScreen` / Stateful: `PlaceDetailScreen`, `PlaceFormScreen`, `AiSuggestionCard` |
| Form · 입력 검증 | `place_form_screen.dart` — 이름(필수·2~30자), 카테고리(필수), 메모(100자) |
| FutureBuilder | `place_list_screen.dart` — 로딩·오류·빈·데이터 4상태, `ai_suggestion_card.dart` |
| Provider (ChangeNotifier) | `PlaceViewModel` — 목록·상세가 즐겨찾기를 공유, `SettingsViewModel` — 데모 스위치 |
| json-server | `server/` — `GET /places`, `POST /places`, `PATCH /places/:id` |
| 애니메이션 + Reduce Motion | `Hero`(목록 아이콘 → 상세), `lib/widgets/motion.dart`의 `MediaQuery.disableAnimationsOf` |

## 4. 설계와 구현 (Architecture & Implementation)

### 시스템 아키텍처

```text
화면(View)                ViewModel (Provider)           Repository              서버
PlaceListScreen ─watch─▶ PlaceViewModel                 PlaceRepository         json-server
PlaceDetailScreen ─watch─▶  placesFuture · favorites ──▶ (HttpPlaceRepository) ─http─▶ server/db.json
PlaceFormScreen ─read──▶   load() · toggleFavorite()       fetchAll · create · update
                           save()                          ▲ 테스트: FakePlaceRepository
SettingsViewModel ◀─ AppDrawer (데모 상태 · 다크패턴 · 움직임 줄이기)
```

### 데이터 흐름 뷰
1. **가져오기**: `PlaceViewModel.load()` → `HttpPlaceRepository.fetchAll()` → `GET /places`
2. **정리하기**: JSON → `Place.fromJson` (형식이 틀린 항목은 버림)
3. **보여 주기**: `PlaceListScreen`의 `FutureBuilder`가 4상태로 그림
4. **가공 · 쓰기**: 폼에서 검증 → `save()` → `POST`/`PATCH` → `load()`로 목록 갱신
5. **공유 상태**: 즐겨찾기는 ViewModel 메모리에 있고 목록·상세가 같이 봄 (서버 저장은 TODO)

### 화면 5개 흐름

| # | 화면 | 파일 | 상태 |
|---|---|---|---|
| 1 | 목록 | `lib/screens/place_list_screen.dart` | 동작 (GET, 4상태) |
| 2 | 상세 | `lib/screens/place_detail_screen.dart` | 동작 (즐겨찾기 공유, Hero, AI mock) |
| 3 | 추가/수정 폼 | `lib/screens/place_form_screen.dart` | 동작 (검증, POST/PATCH) |
| 4 | TODO 화면 4 | `lib/screens/todo_screen.dart` (`/screen4`) | 자리표시 |
| 5 | TODO 화면 5 | `lib/screens/todo_screen.dart` (`/screen5`) | 자리표시 |

**왜 움직이나**: 목록에서 누른 항목의 아이콘이 상세 화면 위쪽으로 이어져, "방금 누른 그것"이라는 맥락을 잇습니다. Reduce Motion이면 전환 시간이 0이 되어 즉시 바뀝니다.

## 5. 검증과 고찰 (Results & Discussion)

> 실기기 결과, 사용자 리뷰와 반영 · 보류 · 안 함, 다크패턴 비교, 알려진 한계

- 실기기: (기기 이름 · 설치 사진 · 30초 영상 링크)
- 사용자 리뷰 (실명 · 연락처 쓰지 않기):

  | 리뷰어 | 한 말 | 반영 / 보류 / 안 함 |
  |---|---|---|
  | 사용자 A |  |  |

- 다크패턴 비교 (템플릿 예: **미리 체크된 선택**): 나쁜 예는 광고 수신 동의가 처음부터 체크돼 있고 글씨가 작고 흐림 → 정직한 버전은 비어 있는 채로 시작, 무엇을 얼마나 받는지 · 끄는 방법을 같은 크기로 보여 줌. 화면: `docs/screenshots/04_form_darkpattern.png`
- 테스트: `flutter test` — 4상태(데이터·빈·오류·데모 빈), 즐겨찾기 공유, 폼 검증, 저장 후 목록 갱신 (가짜 Repository, 서버 불필요)
- 알려진 한계 (템플릿): 즐겨찾기는 앱을 끄면 사라짐 · 삭제(DELETE) 없음 · AI 팁은 미리 준비한 답

## 6. 실행 방법

- 설치: Flutter 3.44+, Node.js 18+ → `flutter pub get`
- json-server: `cd server && npm i && npm run mock` (설치 없이: `npx json-server@0.17.4 --watch db.json --port 3000 --host 0.0.0.0`)
- 데이터 처음으로: `cd server && npm run reset`
- 서버 주소: 위 "시작하기" 표 · `lib/config.dart`
- 플랫폼 설정(이미 반영): macOS `network.client` 권한, Android `INTERNET` · `usesCleartextTraffic`(수업용 http)
- 포트 3000을 다른 프로그램이 쓰고 있으면: `npx json-server@0.17.4 --watch db.json --port 3300` + `--dart-define=API_BASE=http://localhost:3300`

자세한 서버 설명: [`server/README.md`](server/README.md)

## 7. 참고 자료와 AI 사용 기록 (References)

- Flutter 공식 문서: https://docs.flutter.dev (FutureBuilder, Form, Hero, MediaQuery.disableAnimations)
- provider: https://pub.dev/packages/provider · http: https://pub.dev/packages/http
- json-server 0.17.4: https://github.com/typicode/json-server/tree/v0.17.4
- 기말 가이드 · 틀 잡기 캔버스: https://gai3008-final-a6099841.miri.dev
- AI 사용 요약 (내 앱 기준으로 다시 쓰기):

  | 도구 | 받아들임 | 고침 | 버림 |
  |---|---|---|---|
  |  |  |  |  |

  커밋별 기록은 `git log`의 마지막 줄(`AI: …`)을 보세요.

---

ⓒ 2026 Baryon Labs · 연세대학교 GAI3008-01 교육자료
