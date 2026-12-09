# 가 볼 곳 — GAI3008 기말 시작 템플릿

> **데모 사이트(서버 없이 바로 써 보기): https://hongsw.github.io/gai3008-final-starter/**
> 목록 → 상세 → 추가/수정 폼 3화면이 브라우저에서 돕니다. 데모 사이트는 json-server 대신 메모리 목록을 쓰므로, 새로고침하면 처음 데이터로 돌아갑니다.

![데모 사이트](docs/screenshots/00_demo_site.png)

이 저장소는 **기말 프로젝트의 시작 템플릿**입니다. GitHub에서 **Use this template**으로 내 저장소를 만든 뒤, 예시 앱 "가 볼 곳"을 **내 중간고사 앱으로 바꿔 가며** 기말 필수 요소를 하나씩 채웁니다.

이 README는 지금은 **단계 1~10 안내서**, 12/23에는 **내 앱의 보고서**(맨 아래 "제출용 README 틀")가 됩니다.

코드는 **수업에서 배운 기본기만** 씁니다: StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form/TextFormField validator, Navigator.push, Hero + MediaQuery.disableAnimations. 패키지는 `provider`, `http` 두 개뿐입니다.

---

## 일정 한눈에 (12/10 → 12/23)

```mermaid
gantt
    title 기말 권장 일정 (12/10 → 12/23)
    dateFormat YYYY-MM-DD
    axisFormat %m/%d
    section 시작
    단계 1~3 실행 · GET · 4상태 :s13, 2026-12-10, 2d
    v0.3 태그 :milestone, m1, 2026-12-10, 0d
    section 핵심 기능
    단계 4 Provider 공유 :s4, 2026-12-12, 2d
    단계 5 폼 · POST · PATCH :s5, after s4, 2d
    단계 6 애니메이션 :s6, after s5, 1d
    단계 8 다크패턴 :s8, after s6, 1d
    section 마무리
    단계 10 화면 4 · 5 :s10, after s8, 2d
    실기기 · 사용자 리뷰 :rv, after s10, 2d
    단계 9 테스트 · 빌드 :s9, after rv, 1d
    발표 영상 · README :pr, after rv, 2d
    v2.0 태그 · 제출 :milestone, m2, 2026-12-23, 0d
    section 매 커밋
    단계 7 AI 협업 기록 :s7, 2026-12-10, 14d
```

권장 순서일 뿐 날짜는 내 상황에 맞게 옮겨도 됩니다. 단계 7(AI 기록)은 따로 하는 일이 아니라 **모든 커밋**에 붙고, 태그 `v2.0`은 12/23에 마지막으로 빌드가 성공한 커밋에 답니다.

## AI 프롬프트 쓰는 법

단계 1~10마다 **기획 · 구현 · 검증 · 리뷰** 1샷 프롬프트 4개를 접어 두었습니다(`단계 N 프롬프트 4종`을 눌러 펼침). 코드 블록 오른쪽 위 복사 버튼으로 복사해 Claude · ChatGPT · Gemini · Cursor 등에 **한 번에** 붙여 넣으면 됩니다.

```mermaid
flowchart LR
    P["① 기획<br/>무엇을 · 왜"] --> I["② 구현<br/>파일 단위로 바꾸기"]
    I --> V["③ 검증<br/>analyze · test · build web"]
    V --> R["④ 리뷰<br/>git diff 점검"]
    R --> C["커밋<br/>AI: 도구 / 받아들임 / 고침 / 버림"]
    C -->|"다음 단계"| P
    V -->|"실패"| I
    R -->|"꼭 고칠 것"| I
```

1. **순서대로 돌린다**: 기획 → 구현 → 검증 → 리뷰 → 커밋. 검증이 실패하거나 리뷰에 "꼭 고칠 것"이 나오면 구현으로 돌아갑니다.
2. **`[꺾쇠]`를 먼저 채운다**: `[내 앱 주제]`, `[붙여 넣기]` 같은 자리를 내 내용으로 바꾼 뒤 보냅니다. 빈 채로 보내면 템플릿 예시("가 볼 곳") 기준 답이 옵니다.
3. **그대로 믿지 않는다**: AI 답은 초안입니다. 직접 실행해 확인 3종(`flutter analyze && flutter test && flutter build web`)을 통과한 것만 커밋하고, 검증 프롬프트의 "통과"도 내 눈으로 화면을 보고 확정합니다.
4. **개인정보를 넣지 않는다**: 실명 · 학번 · 연락처 · 사용자 리뷰 원문 속 개인 정보 · API 키 · 비밀번호는 프롬프트에 붙이지 않습니다. 리뷰어는 "사용자 A"처럼.
5. **기록한다**: 커밋 마지막 줄에 무엇을 받아들이고(그대로 씀), 고치고(내 판단으로 바꿈), 버렸는지(안 씀) 남깁니다. 예: `AI: Claude / 모델 클래스 초안 받아들임 / fromJson 기본값 고침 / json_serializable 제안 버림`

---

## 0. 시작 5단계 (20분)

준비물: Flutter 3.44 이상, Node.js 18 이상.

```bash
# 1) 내 저장소로 복사: GitHub 위쪽 "Use this template" → Create a new repository
git clone https://github.com/<내 아이디>/<내 저장소>.git
cd <내 저장소>

# 2) 터미널 A — json-server 켜기 (http://localhost:3000/places)
cd server && npm i && npm run mock

# 3) 터미널 B — 앱 실행
flutter pub get
flutter run -d chrome          # 또는 -d macos, Android 에뮬레이터, 실기기

# 4) 확인 3종 — 모두 통과하면 커밋 (AGENTS.md 규칙)
flutter analyze && flutter test && flutter build web

# 5) docs/goal.md를 채우고 첫 커밋 (마지막 줄: AI: 도구 / 받아들임 / 고침 / 버림)
```

| 실행 대상 | 서버 주소 | 바꾸는 법 |
|---|---|---|
| Chrome · macOS · iOS 시뮬레이터 | `http://localhost:3000` | 기본값 |
| Android 에뮬레이터 | `http://10.0.2.2:3000` | 기본값 (자동) |
| 실기기 (같은 Wi-Fi) | `http://<PC IP>:3000` | `flutter run --dart-define=API_BASE=http://192.168.0.10:3000` |
| 서버 없이 (데모 모드) | 없음 | `flutter run -d chrome --dart-define=DEMO=true` |

> 데모 모드는 구경용입니다. 필수 요소 "json-server 읽기·쓰기"는 json-server로 확인하세요.

---

## 1. 필수 요소 한눈에 보기

가이드 v2.3의 필수 포함 요소와 기말 강조 4가지를 **내가 꼭 해야 할 일**로 풀었습니다. 표의 "확인 방법"을 직접 해 보고, 되면 커밋하세요.

| # | 필수 요소 | 왜 필요한가 | 템플릿의 어느 파일 | 확인 방법 |
|---|---|---|---|---|
| 1 | 화면 5개, 3개 이상 실제 동작 | 기획만 있던 중간 앱이 "도는 앱"이 됐다는 증거 | `lib/screens/` 4개 파일, `lib/main.dart` routes | ☰ 메뉴에서 화면 1~5로 모두 이동 |
| 2 | Future · async/await | 서버 응답을 기다리는 동안 앱이 멈추지 않게 | `lib/data/place_repository.dart` | 저장 중 버튼이 "저장 중…"으로 바뀜 |
| 3 | Stateless · Stateful 구분 | 바뀌는 값이 어디에 사는지 설명할 수 있어야 함 | 목록(Stateless) · 상세·폼(Stateful) | 각 클래스 위 주석에 "왜 이 종류인지" 한 줄 |
| 4 | Form · 입력 검증 | 잘못된 값이 서버에 들어가지 않게 | `lib/screens/place_form_screen.dart` | 빈 칸 저장 → 빨간 안내, 저장 안 됨 |
| 5 | FutureBuilder 4상태 | 사용자가 지금 무슨 일이 일어나는지 알게 | `lib/screens/place_list_screen.dart` | ☰ → 데모 상태로 로딩·오류·빈·데이터 캡처 4장 |
| 6 | Provider로 두 화면 상태 공유 | 한 곳에서 바꾸면 모든 화면이 같이 바뀌게 | `lib/viewmodels/place_view_model.dart` | 상세에서 즐겨찾기 → 목록 하트·숫자 변경 |
| 7 | json-server 읽기·쓰기 | 진짜 데이터가 오가는 앱 | `server/`, `HttpPlaceRepository` | 앱에서 추가 → `server/db.json`이 바뀜 |
| 8 | 애니메이션 1개 + Reduce Motion | 맥락을 잇되, 움직임이 불편한 사람을 배려 | `lib/widgets/motion.dart`, 목록·상세의 `Hero` | ☰ → 움직임 줄이기 켜면 전환이 즉시 |
| 9 | AI 협업 기록 | 무엇을 받아들이고 고치고 버렸는지가 평가 증거 | `AGENTS.md`, 커밋 마지막 줄 | `git log`에서 모든 커밋 끝에 `AI:` 줄 |
| 10 | 다크패턴 1개 설계 + 정직한 비교 | 사용자를 속이는 설계를 알아보고 피하는 능력 | `lib/widgets/dark_pattern_demo.dart` | 기본 꺼짐, ☰ → 켜면 폼에 나쁜 예·정직한 예 |
| 11 | 설계 설명 (아키텍처·데이터 흐름) | 코드를 "그리고 설명"할 수 있어야 발표가 됨 | 이 README 단계 1·2 그림 | 화면 값 하나를 골라 화살표로 출처 설명 |
| 12 | 테스트·빌드·태그 | 마지막으로 빌드가 성공한 지점을 남김 | `test/`, 태그 `v0.3` → `v2.0` | `git tag`에 `v2.0`, GitHub에 푸시됨 |

실기기·리뷰·스토어 페이지는 코드 밖의 제출물입니다(4장 체크리스트).

---

## 2. 단계별 코드 핵심

각 단계는 **목표 → 그림 → 핵심 코드 → 내 앱으로 바꿀 곳 → 스스로 확인 → 흔한 실수 → 프롬프트 4종** 순서입니다. 그림은 GitHub에서 바로 그려지는 Mermaid이고, 코드는 실제 파일에서 짧게 뽑았습니다. 프롬프트 쓰는 법은 위 "AI 프롬프트 쓰는 법"을 먼저 읽으세요.

### 단계 1. 실행과 3층 구조

**목표**: 앱이 돌고, "이 값은 어디서 오나?"를 화살표로 답할 수 있다.

```mermaid
flowchart LR
    subgraph UI["화면 · lib/screens"]
        L["목록<br/>PlaceListScreen"]
        D["상세<br/>PlaceDetailScreen"]
        F["폼<br/>PlaceFormScreen"]
    end
    subgraph VMS["ViewModel · lib/viewmodels"]
        PVM["PlaceViewModel<br/>(ChangeNotifier)"]
    end
    subgraph DATA["Repository · lib/data"]
        HR["HttpPlaceRepository"]
        MR["MemoryPlaceRepository<br/>(데모 모드)"]
    end
    S[("json-server<br/>server/db.json")]
    UI -->|"읽기 · 버튼"| PVM
    PVM -->|"요청"| HR
    PVM -.->|"DEMO=true일 때"| MR
    HR -->|"HTTP"| S
    PVM -.->|"notifyListeners"| UI
```

화면은 서버를 모르고 ViewModel에게만 부탁합니다. 서버와 이야기하는 곳은 Repository 하나뿐이어서, 데모 모드와 테스트는 Repository만 바꿔 끼웁니다. 점선은 "바뀌었다"는 알림이 화면으로 돌아오는 길입니다.

```dart
// lib/main.dart
void main() {
  final PlaceRepository repository = demoMode
      ? MemoryPlaceRepository()
      : HttpPlaceRepository();
  runApp(AppRoot(repository: repository));
}
```

- **화면**은 서버를 모르고 ViewModel에게 부탁만 합니다.
- **ViewModel**은 상태를 들고 있다가 바뀌면 `notifyListeners()`로 알립니다.
- **Repository**만 서버와 이야기합니다. 그래서 테스트는 가짜(`test/fakes.dart`), 데모 사이트는 메모리 목록으로 바꿔 끼웁니다.

**내 앱으로 바꿀 곳**: `MaterialApp`의 `title`, `theme`의 색, 화면 4·5의 `routes`.

**스스로 확인**
- [ ] `flutter run -d chrome`으로 목록이 보인다 (서버를 켠 상태)
- [ ] 서버를 끄고 새로고침하면 오류 화면이 나온다
- [ ] 화면에 보이는 값 하나를 골라 "화면 → ViewModel → Repository → db.json"으로 말할 수 있다

**흔한 실수**: 화면 파일에서 `http.get`을 직접 부르기. 처음엔 편하지만 테스트가 서버 없이 안 돌고, 3층 설명도 무너집니다.

<details>
<summary><b>단계 1 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 단계 1을 시작하기 전, 템플릿을 내 앱으로 어떻게 바꿀지 정할 때 씁니다. `[내 앱 주제]`, `[누구]`, `[어떤 순간]`, `[중간고사 화면들]`을 채우세요. 고른 이름·화면은 `docs/goal.md` 1·4칸에 옮기고, 버린 후보는 커밋 AI 줄의 "버림"에 적습니다.

```text
너는 대학 Flutter 수업의 기획 도우미다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- 누구의 어떤 순간: [누구]가 [어떤 순간]에 겪는 불편
- 중간고사 때 그린 화면: [중간고사 화면들]
[할 일]
템플릿의 3층 구조(화면 → ViewModel → Repository → json-server)에 내 앱을 얹는 첫 계획을 세워 줘.
1) 앱 이름 후보 3개와 한 줄 목적 "(누구의) (어떤 순간을) (어떻게) 바꾼다"
2) 화면 5개 흐름 표: # | 화면 | 실제 동작 여부 | 쓰는 기술 (3개 이상은 실제 동작)
3) 이름 바꾸기 표: Place · places · PlaceViewModel · PlaceListScreen → 내 이름
[출력 형식] docs/goal.md의 "1. 앱 이름 / 한 줄 목적"과 "4. 화면 5개 흐름"에 그대로 붙일 마크다운만.
[하지 말 것] 코드 작성, 새 패키지 제안, 실명·학번·연락처가 들어간 예시.
```

**② 구현** — 앱이 도는 상태를 유지한 채 겉모습(앱 이름·색·메뉴 이름)만 먼저 바꿀 때 씁니다. 두 파일의 현재 내용을 붙여 넣으세요. 받아들인 줄·직접 고친 줄을 구분해 두었다가 커밋 AI 줄에 남깁니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[할 일] 앱이 계속 실행되게 유지하면서 겉모습만 내 앱 [내 앱 주제]로 바꿔 줘.
- lib/main.dart: MaterialApp의 title, ThemeData의 colorSchemeSeed 색
- lib/widgets/app_drawer.dart: 메뉴에 보이는 글자
[현재 코드]
--- lib/main.dart ---
[lib/main.dart 내용 붙여 넣기]
--- lib/widgets/app_drawer.dart ---
[lib/widgets/app_drawer.dart 내용 붙여 넣기]
[출력 형식] 파일마다 ① 경로 ② 바뀐 부분만 "전 → 후" ③ 왜 바꿨는지 한 줄. 마지막에 확인 방법 3줄.
[하지 말 것] 클래스·파일 이름 일괄 변경(단계 2에서 한다), routes 구조 변경, 화면에서 http 직접 호출, 새 패키지.
```

**③ 검증** — 단계 1을 끝냈다고 커밋하기 직전에 씁니다. 확인 3종의 실제 출력과 서버를 켜고 끈 화면 설명을 붙여 넣으세요. "실패"로 나온 항목은 고친 뒤 다시 돌리고, AI 판정을 그대로 믿지 말고 직접 화면으로 확인합니다.

```text
너는 Flutter 수업의 QA 조교다. 아래 결과만 보고 단계 1(실행과 3층 구조)이 끝났는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- flutter analyze 출력: [붙여 넣기]
- flutter test 출력 마지막 5줄: [붙여 넣기]
- flutter build web: [성공 / 실패 + 오류 메시지]
- 서버 켠 상태와 끈 상태(새로고침 후)에서 본 화면: [설명]
- 화면 값 하나의 출처 설명: [값 하나 + "화면 → ViewModel → Repository → db.json" 설명]
[점검 항목]
1) analyze "No issues found", test 전부 통과, build web 성공
2) 서버 켜면 목록, 끄고 새로고침하면 오류 화면 + 다시 시도 버튼
3) 출처 설명이 실제 파일 이름과 맞는가
[출력 형식] 표: 항목 | 통과/실패/모름 | 근거(내 출력에서 인용) | 다음 행동. 실패가 있으면 가장 먼저 고칠 1개를 맨 아래에.
[하지 말 것] 출력에 없는 내용을 추측해 "통과"로 적기.
```

**④ 리뷰** — 커밋 전 `git diff`를 붙여 넣어 스스로 놓친 것을 찾을 때 씁니다. 리뷰 결과 중 반영한 것은 "받아들임", 내 판단으로 바꾼 것은 "고침", 동의하지 않아 뺀 것은 "버림"에 적습니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 1 — 앱 이름·색·메뉴 바꾸기, 3층 구조 유지
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] 화면 파일에 서버 주소·http가 새로 들어오지 않았는가, 바꾼 색에서 글자 대비가 충분한가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 2. 모델과 Repository (GET)

**목표**: 서버 JSON을 내 데이터 클래스로 바꾸고, 목록을 읽어 온다.

```mermaid
sequenceDiagram
    autonumber
    participant L as 목록 화면
    participant VM as PlaceViewModel
    participant R as HttpPlaceRepository
    participant J as json-server
    L->>VM: placesFuture 받기 (FutureBuilder)
    VM->>R: fetchAll()
    R->>J: GET /places (5초 timeout)
    alt 서버 정상
        J-->>R: 200 + JSON 배열
        R->>R: utf8.decode 후 Place.fromJson (틀린 항목은 null로 빼기)
        R-->>VM: Place 목록
        VM-->>L: Future 완료 → 목록 그리기
    else 서버 꺼짐 또는 5초 초과
        R-->>VM: 예외
        VM-->>L: snapshot.hasError → 오류 화면
    end
```

목록 한 번을 읽을 때 오가는 순서입니다. 형식이 틀린 항목은 `fromJson`에서 `null`로 걸러져 앱 전체가 멈추지 않고, 서버가 없으면 예외가 그대로 화면의 오류 상태가 됩니다.

```dart
// lib/models/place.dart — 형식이 틀린 항목은 null (앱을 멈추지 않게)
static Place? fromJson(Object? json) {
  if (json is! Map) return null;
  final id = json['id'];
  final title = json['title'];
  final category = json['category'];
  if (id == null || title is! String || category is! String) return null;
  ...
}
```

```dart
// lib/data/place_repository.dart — GET /places
Future<List<Place>> fetchAll() async {
  final res = await _client.get(_uri('places')).timeout(_timeout);
  _check(res);
  final decoded = jsonDecode(utf8.decode(res.bodyBytes)); // 한글 깨짐 방지
  ...
}
```

- `async`/`await`: 응답을 기다리되 화면은 멈추지 않습니다.
- `timeout(5초)`: 서버가 대답이 없으면 오류 상태로 넘어갑니다.
- `utf8.decode(res.bodyBytes)`: 한글이 깨지지 않게 직접 풉니다.

**내 앱으로 바꿀 곳** (이 순서대로)
1. `server/db.json`과 `server/db.seed.json`의 `places` → 내 데이터 이름(예: `memos`, `todos`)
2. `lib/models/place.dart` → 클래스 이름·필드·`fromJson`/`toJson`·`copyWith`
3. `lib/data/place_repository.dart` → 주소 `'places'`와 클래스 이름
4. `lib/data/memory_place_repository.dart`의 `demoPlaces`, `test/fakes.dart`의 `samplePlaces`

**스스로 확인**
- [ ] `curl http://localhost:3000/<내 데이터>`가 JSON 배열을 준다
- [ ] 앱 목록에 내 데이터가 보인다
- [ ] `db.json`에 필드 하나를 일부러 빼도 앱이 멈추지 않는다 (그 항목만 빠짐)

**흔한 실수**: `fromJson`에서 `json['rating'] as int`처럼 강제 변환 → 값이 없거나 `4.5`이면 앱 전체가 빨간 화면. `is` 검사와 기본값을 쓰세요.

<details>
<summary><b>단계 2 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 내 데이터 한 건의 모양(리소스 이름·필드)을 정할 때 씁니다. `[내 앱 주제]`와 `[데이터 한 건 예시]`를 채우세요. 정한 필드는 `docs/goal.md` 5칸에 옮기고, AI가 제안했지만 뺀 필드는 "버림"에 적습니다.

```text
너는 Flutter 앱의 데이터 설계를 돕는 기획 도우미다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- 사용자가 기록·조회할 것 한 건의 예: [데이터 한 건 예시]
[할 일]
1) json-server 리소스 이름(복수형 영어, 예: memos) 후보 2개
2) 필드 표: 이름 | 타입(String/int/bool) | 필수 여부 | 기본값 | 왜 필요한가 — 5개 이하, 필수 칸은 id 포함 3개 이하
3) server/db.json에 넣을 샘플 3건(JSON). 사람 이름·연락처는 넣지 말고 "사용자 A"처럼
4) 형식이 틀린 항목이 들어오면 무엇을 버리고 무엇에 기본값을 줄지 규칙 3줄
[출력 형식] docs/goal.md "5. 데이터" 칸에 붙일 마크다운 + db.json 샘플 코드 블록.
[하지 말 것] 날짜·이미지처럼 수업 밖 처리가 필요한 필드를 필수로 두기, 중첩 객체, 새 패키지.
```

**② 구현** — 모델·Repository·샘플 데이터 이름을 내 데이터로 바꿀 때 씁니다. 기획 프롬프트에서 정한 필드 표와 현재 파일 3개를 붙여 넣으세요. 한 번에 다 받아도 파일 하나씩 붙이고 `flutter analyze`를 돌린 뒤 넘어갑니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 데이터] 리소스 이름: [내 리소스 이름] / 필드 표: [기획에서 정한 필드 표 붙여 넣기]
[현재 코드]
--- lib/models/place.dart ---
[붙여 넣기]
--- lib/data/place_repository.dart ---
[붙여 넣기]
--- test/fakes.dart ---
[붙여 넣기]
[할 일]
1) 모델 클래스: 필드, fromJson(형식이 틀리면 null — `is` 검사와 기본값, `as` 강제 변환 금지), toJson, copyWith
2) Repository: 주소 'places' → 내 리소스, 클래스 이름 변경. timeout과 utf8.decode(res.bodyBytes)는 그대로
3) test/fakes.dart와 lib/data/memory_place_repository.dart의 샘플 데이터를 내 데이터로
[출력 형식] 파일마다 전체 코드 + 바꾼 이유 3줄 이내. 마지막에 "바꾼 순서"와 확인 명령.
[하지 말 것] Dart 3 패턴 매칭(switch 구조 분해), whereType 같은 수업 밖 문법, json_serializable 등 코드 생성 패키지.
```

**③ 검증** — GET이 내 데이터로 도는지 확인할 때 씁니다. `curl` 결과, 확인 3종 출력, 필드를 일부러 뺀 실험 결과를 붙여 넣으세요. 실험이 끝나면 `db.json`을 원래대로 되돌리는 것도 잊지 마세요.

```text
너는 Flutter 수업의 QA 조교다. 단계 2(모델과 Repository GET)가 끝났는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- curl http://localhost:3000/[내 리소스 이름] 출력 앞부분: [붙여 넣기]
- flutter analyze / flutter test / flutter build web 결과: [붙여 넣기]
- db.json의 한 항목에서 필수 필드를 일부러 뺀 뒤 앱 화면: [설명]
- 한글 데이터가 깨지는지: [설명]
[점검 항목]
1) curl이 JSON 배열을 준다, 앱 목록에 내 데이터가 보인다
2) 필드를 뺀 항목만 빠지고 앱은 멈추지 않는다
3) 한글이 깨지지 않는다 (utf8.decode)
4) 테스트 가짜(test/fakes.dart)도 내 모델로 바뀌어 test가 통과한다
[출력 형식] 표: 항목 | 통과/실패/모름 | 근거 | 다음 행동. 마지막에 db.json을 원래대로 되돌리라는 알림.
[하지 말 것] 내 출력에 없는 결과를 추측하기.
```

**④ 리뷰** — 모델·Repository를 바꾼 diff를 커밋 전에 점검할 때 씁니다. `git diff`를 붙여 넣으세요. 반영·수정·거절한 지적을 커밋 AI 줄에 나눠 적습니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 2 — 모델 · Repository(GET) · 샘플 데이터를 내 데이터로
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] fromJson에 `as` 강제 변환이 없는가, null·숫자 실수(4.5) 같은 틀린 값에도 멈추지 않는가, 샘플 데이터에 실제 사람 정보가 없는가, 서버 주소가 lib/config.dart 한 곳에만 있는가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 3. FutureBuilder 4상태

**목표**: 로딩·오류·빈·데이터 4상태가 화면에 각각 보인다.

```mermaid
stateDiagram-v2
    state "① 로딩 · LoadingView" as Loading
    state "② 오류 · ErrorView" as Failed
    state "③ 빈 목록 · EmptyView" as Empty
    state "④ 데이터 · ListView" as Data
    state done <<choice>>
    [*] --> Loading: vm.load()
    Loading --> done: Future 끝남
    done --> Failed: hasError
    done --> Empty: 0개
    done --> Data: 1개 이상
    Failed --> Loading: 다시 시도
    Empty --> Loading: 추가 후 load()
    Data --> Loading: 저장 후 load()
```

FutureBuilder가 보는 Future 하나가 4상태 중 어디로 갈지 정합니다. 어느 상태에서든 `load()`를 다시 부르면 로딩으로 돌아가므로, Future는 `build()`가 아니라 ViewModel에서 만듭니다.

```dart
// lib/screens/place_list_screen.dart
FutureBuilder<List<Place>>(
  future: vm.placesFuture,            // ViewModel이 만들어 둔 Future
  builder: (context, snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const LoadingView();     // ① 로딩
    }
    if (snapshot.hasError) {
      return ErrorView(message: '${snapshot.error}', onRetry: vm.load); // ② 오류
    }
    final places = snapshot.data ?? const <Place>[];
    if (places.isEmpty) return const EmptyView();                         // ③ 빈
    return ListView.builder(...);                                         // ④ 데이터
  },
)
```

```dart
// lib/viewmodels/place_view_model.dart — Future는 build 밖에서 만든다
void load() {
  _placesFuture = _fetchWithDemo();
  notifyListeners();
}
```

**내 앱으로 바꿀 곳**: `lib/widgets/state_views.dart`의 문구. 오류 화면에는 "무엇이 잘못됐는지 + 다시 시도", 빈 화면에는 "다음에 할 일"을 내 앱 말투로.

**스스로 확인**
- [ ] ☰ → 데모 상태: 느리게 / 오류 내기 / 빈 목록 / 정상을 차례로 캡처 (4장)
- [ ] 또는 `flutter run -d chrome --dart-define=DEMO_STATE=error`
- [ ] 오류 화면의 "다시 시도"를 누르면 다시 불러온다

**흔한 실수**: `build()` 안에서 `future: repo.fetchAll()`을 직접 쓰기. 화면이 다시 그려질 때마다 요청이 또 나가서 로딩이 끝나지 않는 것처럼 보입니다. Future는 ViewModel에서 한 번 만들어 둡니다.

<details>
<summary><b>단계 3 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 4상태 화면의 문구와 다음 행동을 내 앱 말투로 정할 때 씁니다. `[내 앱 주제]`와 `[사용자가 처음 할 일]`을 채우세요. 고른 문구를 `state_views.dart`에 옮기고, 쓰지 않은 문구 후보는 "버림"에 적습니다.

```text
너는 UX 라이터 겸 기획 도우미다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- 사용자가 앱을 처음 켜서 할 일: [사용자가 처음 할 일]
[할 일] FutureBuilder 4상태(로딩 · 오류 · 빈 목록 · 데이터)마다 화면 문구를 정해 줘.
1) 상태별: 제목 한 줄 | 설명 한 줄 | 버튼(있으면) | 왜 이 문구인가
2) 오류 문구는 "무엇이 잘못됐는지 + 사용자가 할 수 있는 일", 빈 목록은 "다음에 할 일"을 담는다
3) 로딩이 3초 넘게 걸릴 때 사용자가 불안하지 않게 할 문구
4) 4상태 캡처 4장을 찍는 순서(☰ → 데모 상태)
[출력 형식] 표 1개 + 캡처 순서 목록.
[하지 말 것] 사용자를 탓하는 문구("잘못 입력하셨습니다"), 기술 용어(Exception, 500), 겁주거나 재촉하는 문구.
```

**② 구현** — 4상태 화면을 내 문구로 바꾸거나, 내 화면에 FutureBuilder를 새로 붙일 때 씁니다. 기획에서 정한 문구 표와 두 파일을 붙여 넣으세요. Future를 `build()` 안에서 만들자는 제안이 오면 버리고 그 사실을 AI 줄에 남깁니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 문구 표] [기획에서 정한 4상태 문구 표 붙여 넣기]
[현재 코드]
--- lib/widgets/state_views.dart ---
[붙여 넣기]
--- lib/screens/place_list_screen.dart (FutureBuilder 부분) ---
[붙여 넣기]
[할 일]
1) LoadingView · ErrorView · EmptyView의 문구를 내 표대로 바꾼다
2) ErrorView의 "다시 시도"는 vm.load()를 부른다
3) FutureBuilder의 순서(로딩 → 오류 → 빈 → 데이터)는 그대로 둔다
[출력 형식] 바뀐 파일마다 전체 코드 + 바꾼 이유 3줄 이내 + 확인 방법.
[하지 말 것] build() 안에서 repository.fetchAll()처럼 Future를 새로 만들기, StreamBuilder·상태관리 패키지로 바꾸기, 새 패키지.
```

**③ 검증** — 4상태 캡처를 찍기 전·후에 빠진 상태가 없는지 확인할 때 씁니다. 각 상태를 어떻게 만들었는지와 화면 설명을 붙여 넣으세요. 캡처 4장은 `docs/screenshots/`에 넣고 이름을 적어 두세요.

```text
너는 Flutter 수업의 QA 조교다. 단계 3(FutureBuilder 4상태)이 끝났는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- 로딩: [어떻게 만들었나(☰ → 데모 상태 느리게 / DEMO_STATE=slow) + 화면 설명]
- 오류: [어떻게 만들었나 + 화면 설명 + 다시 시도 눌렀을 때]
- 빈 목록: [어떻게 만들었나 + 화면 설명]
- 데이터: [화면 설명]
- flutter analyze / flutter test 결과: [붙여 넣기]
[점검 항목]
1) 4상태가 서로 다른 화면으로 보인다 (캡처 4장 파일 이름: [파일 이름들])
2) 오류 화면에 원인 설명과 "다시 시도"가 있고, 누르면 다시 불러온다
3) 빈 목록에 다음 할 일이 있다
4) 화면을 다시 그려도 요청이 반복되지 않는다 (로딩이 끝없이 돌지 않는다)
5) test/place_list_test.dart의 4상태 테스트가 통과한다
[출력 형식] 표: 항목 | 통과/실패/모름 | 근거 | 다음 행동.
[하지 말 것] 캡처를 보지 않은 항목을 통과로 적기.
```

**④ 리뷰** — 4상태 관련 diff를 커밋 전에 점검할 때 씁니다. `git diff`를 붙여 넣으세요. 지적 중 받아들인 것과 버린 것을 AI 줄에 나눠 적습니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 3 — FutureBuilder 4상태 문구·동작
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] Future를 build() 안에서 만들지 않는가, 오류 문구가 사용자를 탓하지 않고 해결 방법을 주는가, 로딩 표시에 화면 읽기 프로그램용 글자가 있는가, 오류 메시지에 서버 주소·내부 정보가 그대로 노출되지 않는가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 4. Provider로 상태 공유

**목표**: 두 화면 이상이 같은 상태를 보고, 한쪽에서 바꾸면 다른 쪽도 바뀐다.

```mermaid
flowchart TB
    D["상세 화면<br/>♡ 버튼 onPressed"] -->|"context.read → toggleFavorite(id)"| VM["PlaceViewModel<br/>_favorites 바꾸기"]
    VM -->|"notifyListeners()"| N(("알림"))
    N -->|"context.watch → 다시 그림"| L["목록 화면<br/>하트 · 즐겨찾기 수"]
    N -->|"context.watch → 다시 그림"| D2["상세 화면<br/>하트 채워짐"]
    subgraph LOCAL["그 화면 안에서만: StatefulWidget + setState"]
        F["폼 입력 중 글자 · _saving"]
    end
```

한 화면에서 바꾼 값이 `notifyListeners()` 한 번으로 그 값을 `watch`하는 모든 화면에 퍼집니다. 그 화면 안에서만 쓰는 값(입력 중 글자, 저장 중 여부)은 Provider가 아니라 `setState`에 둡니다.

```dart
// lib/main.dart — 앱 맨 위에 한 번 올린다
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => PlaceViewModel(repository)),
    ChangeNotifierProvider(create: (_) => SettingsViewModel()),
  ],
  child: const FinalStarterApp(),
)
```

```dart
// lib/viewmodels/place_view_model.dart
void toggleFavorite(String id) {
  if (!_favorites.remove(id)) _favorites.add(id);
  notifyListeners(); // 이 한 줄로 목록·상세가 함께 다시 그려진다
}
```

```dart
// 화면에서: 그릴 때는 watch, 버튼에서 부를 때는 read
final vm = context.watch<PlaceViewModel>();          // 바뀌면 다시 그림
context.read<PlaceViewModel>().save(draft, isNew: _isNew); // 한 번 부르기만
```

**Stateless · Stateful 구분 기준**: 앱 전체가 같이 봐야 하는 값(즐겨찾기)은 **Provider**, 그 화면 안에서만 바뀌는 값(입력 중인 글자, 저장 중 여부)은 **StatefulWidget의 setState**. 목록 화면은 스스로 가진 상태가 없어서 `StatelessWidget`입니다.

**내 앱으로 바꿀 곳**: 내 앱에서 "두 화면이 같이 봐야 하는 값" 하나를 정하세요. 예: 장바구니 개수, 완료한 할 일 수, 선택한 테마.

**스스로 확인**
- [ ] 상세에서 즐겨찾기 → 뒤로 → 목록의 하트와 위쪽 숫자가 바뀌어 있다
- [ ] `test/place_list_test.dart`의 첫 테스트가 이 흐름을 확인한다

**흔한 실수**: 버튼의 `onPressed` 안에서 `context.watch`를 쓰기 → 오류. 이벤트 안에서는 `context.read`입니다. 또 `notifyListeners()`를 빼먹으면 값은 바뀌었는데 화면이 그대로입니다.

> 즐겨찾기는 메모리에만 있어 앱을 끄면 사라집니다. 모델에 `favorite` 필드를 넣고 `toggleFavorite`에서 `_repo.update(...)`(PATCH)를 부르면 서버에 남습니다(자유 확장 거리).

<details>
<summary><b>단계 4 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 내 앱에서 "두 화면이 같이 봐야 하는 값"을 고를 때 씁니다. `[내 앱 주제]`와 `[화면 5개 이름]`을 채우세요. 고른 값과 두 화면을 `docs/goal.md` 6칸에 옮깁니다.

```text
너는 Flutter 상태 설계를 돕는 기획 도우미다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- 화면 5개: [화면 5개 이름]
- 내 데이터 필드: [필드 목록]
[할 일]
1) 두 화면 이상이 같이 봐야 하는 값 후보 3개: 값 | 바꾸는 화면 | 보는 화면 | 사용자에게 왜 중요한가
2) 그중 1개를 추천하고 이유 2줄
3) 반대로 Provider에 넣으면 안 되는(그 화면 안에서만 쓰는) 값 3개와 StatefulWidget/StatelessWidget 중 무엇이 맞는지
4) 앱을 껐다 켜도 남아야 하는가? 남아야 하면 PATCH로 서버에 쓰는 방법 한 줄
[출력 형식] docs/goal.md "6. 공유 상태 (Provider)" 칸에 붙일 마크다운.
[하지 말 것] Riverpod·Bloc·GetX 같은 다른 상태관리 제안, 전역 변수 사용, 코드 작성.
```

**② 구현** — 고른 공유 값을 ViewModel과 두 화면에 연결할 때 씁니다. 기획에서 고른 값과 세 파일을 붙여 넣으세요. `onPressed` 안에서 `watch`를 쓰는 제안이 오면 버리고 `read`로 고친 뒤 "고침"에 남깁니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[공유할 값] [기획에서 고른 값] — 바꾸는 화면: [화면], 보는 화면: [화면]
[현재 코드]
--- lib/viewmodels/place_view_model.dart ---
[붙여 넣기]
--- 바꾸는 화면 파일 ---
[붙여 넣기]
--- 보는 화면 파일 ---
[붙여 넣기]
[할 일]
1) ViewModel에 값(private 필드 + getter)과 바꾸는 메서드 추가, 끝에 notifyListeners()
2) 그릴 때는 context.watch, 버튼 onPressed 안에서는 context.read
3) 각 클래스 위 주석에 "왜 StatelessWidget/StatefulWidget인가" 한 줄
[출력 형식] 바뀐 파일마다 바뀐 부분 + 이유. 마지막에 두 화면에서 확인하는 순서.
[하지 말 것] 새 ChangeNotifierProvider를 화면 안에서 만들기(앱 맨 위 MultiProvider에만), 다른 상태관리 패키지, setState로 화면 간 값 넘기기.
```

**③ 검증** — 공유 상태가 실제로 두 화면에 반영되는지 확인할 때 씁니다. 수동 확인 결과와 테스트 출력을 붙여 넣으세요. 반영 전·후 화면 캡처를 함께 남기면 발표 자료로도 씁니다.

```text
너는 Flutter 수업의 QA 조교다. 단계 4(Provider 상태 공유)가 끝났는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- 공유 값: [값] / 바꾸는 화면: [화면] / 보는 화면: [화면]
- 수동 확인: [바꾸는 화면에서 무엇을 눌렀고, 뒤로 갔을 때 보는 화면에 무엇이 보였나]
- 앱을 새로고침했을 때 값이 남는가: [예/아니오]
- flutter analyze / flutter test 결과: [붙여 넣기]
[점검 항목]
1) 한 화면에서 바꾸면 다른 화면이 새로고침 없이 바뀐다
2) 버튼 안에서 context.read, 그릴 때 context.watch를 쓴다 (내 코드 줄: [붙여 넣기])
3) notifyListeners()를 빼먹은 메서드가 없다
4) 이 흐름을 확인하는 위젯 테스트가 있다 (없으면 test/place_list_test.dart 첫 테스트를 본뜬 테스트 초안 제안)
5) 새로고침 후 사라지는 게 의도인지 README에 적었는가
[출력 형식] 표: 항목 | 통과/실패/모름 | 근거 | 다음 행동.
[하지 말 것] 수동 확인 설명이 없는 항목을 통과로 적기.
```

**④ 리뷰** — 공유 상태 diff를 커밋 전에 점검할 때 씁니다. `git diff`를 붙여 넣으세요. 받아들임·고침·버림을 커밋 AI 줄에 남깁니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 4 — Provider로 두 화면 상태 공유
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] onPressed 안의 context.watch, notifyListeners 누락, 화면 안에서 만든 Provider, 그 화면 안에서만 쓰는 값을 Provider에 넣은 곳, 하트처럼 색만 바뀌는 표시에 tooltip·글자 안내가 있는가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 5. 폼 검증과 쓰기 (POST · PATCH)

**목표**: 검증을 통과한 값만 서버에 쓰고, 저장 후 목록이 새로 고쳐진다.

```mermaid
flowchart TD
    A["저장 버튼"] --> B{"_saving 중인가?"}
    B -->|"예"| Z["무시 · 두 번 저장 방지"]
    B -->|"아니오"| C{"validate() 통과?"}
    C -->|"아니오"| E["칸마다 빨간 안내<br/>서버로 보내지 않음"]
    C -->|"예"| G{"initial이 null?"}
    G -->|"예 · 새로"| P["POST /places<br/>repo.create"]
    G -->|"아니오 · 고치기"| Q["PATCH /places/id<br/>repo.update"]
    P --> OK{"성공?"}
    Q --> OK
    OK -->|"예"| L["vm.load() 목록 다시 읽기<br/>스낵바 · Navigator.pop(saved)"]
    OK -->|"아니오"| X["'저장하지 못했습니다' 스낵바<br/>폼과 입력값 유지"]
```

저장 버튼 하나가 지나는 갈림길입니다. 검증에 실패하면 서버까지 가지 않고, 새 항목이면 POST, 기존 항목이면 PATCH로 나뉘며, 실패해도 사용자가 입력한 값은 지워지지 않습니다.

```dart
// lib/screens/place_form_screen.dart — 검증 규칙은 함수 하나씩
static String? validateTitle(String? v) {
  final t = v?.trim() ?? '';
  if (t.isEmpty) return '이름을 입력하세요.';
  if (t.length < 2) return '이름은 2자 이상이어야 합니다.';
  if (t.length > 30) return '이름은 30자 이하로 줄여 주세요.';
  return null; // null = 통과
}

Future<void> _submit() async {
  setState(() => _triedSubmit = true);
  if (!_formKey.currentState!.validate()) return; // 실패면 여기서 멈춤
  setState(() => _saving = true);
  final saved = await context.read<PlaceViewModel>().save(draft, isNew: _isNew);
  ...
  nav.pop(saved); // 저장된 값을 들고 이전 화면으로
}
```

```dart
// lib/viewmodels/place_view_model.dart
Future<Place> save(Place place, {required bool isNew}) async {
  final saved = isNew ? await _repo.create(place) : await _repo.update(place);
  load(); // 목록 다시 읽기
  return saved;
}
```

- 새로 = `POST /places`, 고치기 = `PATCH /places/{id}`. 폼 하나로 둘 다 합니다(`initial`이 null이면 새로).
- 상세 화면은 `await Navigator.push(...)`로 폼이 돌려준 값을 받아 `setState`로 보여 줍니다.

**내 앱으로 바꿀 곳**: 검증 규칙을 **2개 이상** 내 데이터에 맞게. 예: 필수 입력, 길이, 숫자 범위(가격 0 이상), 날짜(오늘 이후).

**스스로 확인**
- [ ] 빈 칸으로 저장 → 칸마다 빨간 안내, `db.json`은 그대로
- [ ] 바르게 저장 → "추가했습니다." 안내, 목록에 새 항목, `db.json`에도 추가
- [ ] 상세 → 수정 → 저장 → 상세와 목록이 모두 새 값
- [ ] POST · PATCH 성공 화면 캡처

**흔한 실수**: `await` 뒤에 `context`를 그대로 쓰기(화면이 이미 닫혔을 수 있음). 템플릿처럼 `await` 전에 `ScaffoldMessenger.of(context)`, `Navigator.of(context)`를 변수에 받아 두거나 `if (mounted)`를 확인하세요. 저장 중에 버튼을 막지 않으면 두 번 눌러 같은 항목이 두 개 생깁니다(`_saving`).

<details>
<summary><b>단계 5 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 내 폼에 어떤 칸과 검증 규칙을 둘지 정할 때 씁니다. `[내 앱 주제]`와 `[필드 표]`를 채우세요. 고른 규칙 2개 이상을 `docs/goal.md` 5칸(쓰기)에 옮깁니다.

```text
너는 입력 폼 설계를 돕는 기획 도우미다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- 내 데이터 필드 표: [필드 표 붙여 넣기]
[할 일]
1) 폼에 둘 칸과 입력 방식(TextFormField · DropdownButtonFormField · Slider 등 기본 위젯만)
2) 검증 규칙 2개 이상: 칸 | 규칙 | 틀렸을 때 안내 문구 | 왜 필요한가 (필수, 길이, 숫자 범위 등)
3) 새로 만들기(POST)와 고치기(PATCH)를 각각 어느 화면에서 여는지
4) 저장 성공·실패 때 사용자에게 보여 줄 문구
[출력 형식] 표 2개(칸 · 검증 규칙) + 흐름 3줄. docs/goal.md "5. 데이터"의 쓰기 칸에 붙일 수 있게.
[하지 말 것] 실명·전화번호·주소처럼 개인정보를 받는 칸, 정규식이 복잡한 규칙, 새 패키지(폼 라이브러리 등).
```

**② 구현** — 폼 검증과 POST·PATCH를 내 데이터로 바꿀 때 씁니다. 기획에서 정한 검증 규칙 표와 두 파일을 붙여 넣으세요. `await` 뒤 `context` 사용 같은 문제를 직접 고쳤다면 "고침"에 적습니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[검증 규칙 표] [기획에서 정한 표 붙여 넣기]
[현재 코드]
--- lib/screens/place_form_screen.dart ---
[붙여 넣기]
--- lib/viewmodels/place_view_model.dart (save 부분) ---
[붙여 넣기]
[할 일]
1) 칸마다 static String? validateX(String? v) 함수 하나씩 (null = 통과), TextFormField validator에 연결
2) _submit: validate 실패면 멈춤 → _saving으로 버튼 막기 → await save → 성공 스낵바 + Navigator.pop(saved) / 실패 스낵바 + 폼 유지
3) await 전에 ScaffoldMessenger.of(context)와 Navigator.of(context)를 변수로 받아 두거나 if (!mounted) return
4) initial이 null이면 POST(create), 아니면 PATCH(update)
[출력 형식] 바뀐 파일마다 전체 코드 + 바꾼 이유 + 수동 확인 3가지.
[하지 말 것] 검증 없이 서버로 보내기, 새 폼 패키지, await 뒤 context 바로 쓰기, 실패 때 입력값 지우기.
```

**③ 검증** — POST·PATCH 캡처를 찍기 전에 검증·저장 흐름을 빠짐없이 점검할 때 씁니다. 각 시나리오 결과와 `db.json` 변화를 붙여 넣으세요. 테스트로 추가한 항목은 `db.seed.json`으로 되돌릴 수 있습니다.

```text
너는 Flutter 수업의 QA 조교다. 단계 5(폼 검증과 POST · PATCH)가 끝났는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- 빈 칸으로 저장했을 때: [화면 + db.json 변화]
- 규칙을 어긴 값(예: 너무 짧음, 범위 밖): [화면]
- 바르게 새로 저장(POST): [스낵바 문구 + 목록 + db.json 변화]
- 상세 → 수정 → 저장(PATCH): [상세와 목록 값]
- 서버를 끈 채 저장: [화면 + 입력값이 남았나]
- 저장 버튼을 빠르게 두 번 눌렀을 때: [항목이 몇 개 생겼나]
- flutter analyze / flutter test 결과: [붙여 넣기]
[점검 항목] 위 6개 시나리오 각각 + 검증 규칙이 2개 이상인가 + test/place_form_test.dart 통과
[출력 형식] 표: 시나리오 | 통과/실패/모름 | 근거 | 다음 행동. 마지막에 POST · PATCH 성공 캡처 체크.
[하지 말 것] db.json 변화를 적지 않은 시나리오를 통과로 적기.
```

**④ 리뷰** — 폼·저장 diff를 커밋 전에 점검할 때 씁니다. `git diff`를 붙여 넣으세요. 특히 입력 칸이 개인정보를 받게 되지 않았는지 꼭 확인하고 AI 줄을 채웁니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 5 — Form 검증과 POST · PATCH
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] await 뒤 context 사용, _saving 없이 두 번 저장 가능, 실패 시 입력값 손실, 오류 안내가 칸 옆 글자로 보이는가(색만 빨강 아님), labelText 유무(화면 읽기 프로그램), 개인정보를 받는 입력 칸, 동의 체크박스가 미리 체크돼 있지 않은가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 6. 화면 전환 애니메이션 + 동작 줄이기

**목표**: 움직임 1개를 "왜 움직이나"와 함께 넣고, Reduce Motion이면 멈춘다.

```mermaid
stateDiagram-v2
    state "목록 화면" as List
    state "350ms 전환 · Fade + Hero" as Animated
    state "즉시 전환 · Duration.zero" as Instant
    state "상세 화면" as Detail
    state rm <<choice>>
    [*] --> List
    List --> rm: 항목 누름 · motionRoute
    rm --> Animated: reduceMotion 거짓
    rm --> Instant: disableAnimations 또는 forceReduceMotion
    Animated --> Detail
    Instant --> Detail
    Detail --> List: 뒤로 · 같은 규칙
```

같은 화면 이동이 "동작 줄이기" 여부에 따라 두 길로 나뉩니다. 기기 설정(`MediaQuery.disableAnimationsOf`)이나 앱 안 스위치가 켜져 있으면 전환 시간이 0이 되어 Hero도 날아가지 않고 바로 바뀝니다.

```dart
// lib/widgets/motion.dart
bool reduceMotion(BuildContext context) {
  return MediaQuery.disableAnimationsOf(context) ||           // 기기 설정
      context.read<SettingsViewModel>().forceReduceMotion;    // 앱 안 테스트 스위치
}

Route<T> motionRoute<T>(BuildContext context, Widget page) {
  final duration = reduceMotion(context) ? Duration.zero : const Duration(milliseconds: 350);
  return PageRouteBuilder<T>(
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}
```

```dart
// 목록과 상세에 같은 tag의 Hero — 목록 아이콘이 상세의 큰 아이콘으로 날아간다
Hero(tag: 'place-icon-${place.id}', child: CircleAvatar(...))
```

**왜 움직이나(한 문장)**: 목록에서 누른 그 항목이 이 화면이 됐다는 **맥락을 잇는다**. 이 문장을 코드 주석과 README에 남깁니다.

**내 앱으로 바꿀 곳**: Hero 대신 `AnimatedContainer`, `AnimatedOpacity`, `AnimatedSwitcher` 중 하나를 써도 됩니다. 어느 것이든 `reduceMotion(context)`이면 `duration`을 `Duration.zero`로.

**스스로 확인**
- [ ] 목록 → 상세에서 아이콘이 이어서 움직인다
- [ ] ☰ → 움직임 줄이기 켜고 다시 → 즉시 바뀐다
- [ ] (실기기) 설정 → 손쉬운 사용 → 동작 줄이기 / 애니메이션 제거 를 켜고 확인

**흔한 실수**: 움직임을 여러 개 넣고 이유를 못 대기. 1개면 충분하고, 이유 한 문장과 Reduce Motion 존중이 핵심입니다. Hero `tag`가 겹치면 오류가 나니 id를 붙이세요.

<details>
<summary><b>단계 6 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 움직임 1개를 고르고 "왜 움직이나" 한 문장을 정할 때 씁니다. `[내 앱 주제]`와 `[화면 5개 이름]`을 채우세요. 고른 움직임과 이유 문장을 `docs/goal.md` 7칸에 옮깁니다.

```text
너는 모션 디자인을 아는 기획 도우미다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- 화면 5개: [화면 5개 이름]
[할 일]
1) 움직임 후보 3개: 어디서 | 무엇이 | 어떤 위젯(Hero · AnimatedContainer · AnimatedOpacity · AnimatedSwitcher 중) | 왜 움직이나(맥락을 잇는다 / 결과를 알린다 중 하나)
2) 1개를 추천하고 "왜 움직이나" 한 문장
3) 동작 줄이기가 켜졌을 때 그 움직임이 어떻게 바뀌는지(즉시 전환 · 투명도만 등)
4) 움직임이 불편한 사용자(어지럼증 등)를 위해 피해야 할 것 3가지
[출력 형식] docs/goal.md "7. 애니메이션 1개 + 왜 움직이나" 칸에 붙일 마크다운.
[하지 말 것] 움직임 2개 이상 권하기, Lottie·rive 등 새 패키지, 반복·깜빡이는 움직임.
```

**② 구현** — 고른 움직임을 넣고 동작 줄이기를 존중하게 만들 때 씁니다. 기획의 움직임 1개와 관련 파일을 붙여 넣으세요. 움직임을 더 넣자는 제안은 버리고 "버림"에 적습니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[고른 움직임] [어디서 · 무엇이 · 위젯] / 왜 움직이나: [한 문장]
[현재 코드]
--- lib/widgets/motion.dart ---
[붙여 넣기]
--- 움직임을 넣을 화면 파일 ---
[붙여 넣기]
[할 일]
1) 움직임 1개 구현. Hero면 목록·상세에 같은 tag('이름-$id'), Animated*면 duration을 변수로
2) reduceMotion(context)이 참이면 duration을 Duration.zero로
3) 움직이는 코드 바로 위 주석에 "왜 움직이나" 한 문장
[출력 형식] 바뀐 파일마다 바뀐 부분 + 이유 + 확인 방법(앱 안 스위치, 기기 설정 두 가지).
[하지 말 것] AnimationController를 직접 다루는 복잡한 구현, 반복 애니메이션, 새 패키지, 움직임 2개 이상.
```

**③ 검증** — 움직임과 동작 줄이기를 둘 다 확인할 때 씁니다. 스위치를 켜고 끈 결과와 (가능하면) 실기기 설정 결과를 붙여 넣으세요. 실기기를 못 썼다면 그 이유를 그대로 적어 README 5장에 옮깁니다.

```text
너는 Flutter 수업의 접근성 QA 조교다. 단계 6(애니메이션 + 동작 줄이기)이 끝났는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- 움직임: [어디서 · 무엇이] / 왜 움직이나 문장: [붙여 넣기]
- 앱 안 스위치(☰ → 움직임 줄이기) 끔 / 켬 때 화면: [설명]
- 기기 설정(iOS 동작 줄이기 / Android 애니메이션 제거) 켬 때 화면: [설명 또는 "못 함 + 이유"]
- flutter analyze / flutter test 결과: [붙여 넣기]
[점검 항목]
1) 움직임이 정확히 1개이고, 이유 문장이 코드 주석과 README에 있다
2) 스위치·기기 설정 중 하나라도 켜면 즉시 바뀐다
3) Hero tag가 항목마다 다르다 (같으면 오류)
4) 반복·깜빡임이 없다
[출력 형식] 표: 항목 | 통과/실패/모름 | 근거 | 다음 행동.
[하지 말 것] 기기 설정을 시험하지 않았는데 통과로 적기.
```

**④ 리뷰** — 애니메이션 diff를 커밋 전에 점검할 때 씁니다. `git diff`를 붙여 넣으세요. 받아들임·고침·버림을 AI 줄에 남깁니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 6 — 애니메이션 1개 + 동작 줄이기
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] reduceMotion을 거치지 않는 duration, 움직임 2개 이상, 겹칠 수 있는 Hero tag, 이유 주석 누락, 움직임으로만 전달되는 정보(움직임이 없으면 알 수 없는 상태 변화)
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 7. AI 협업 기록

**목표**: AI와 함께 만든 커밋마다 받아들임·고침·버림을 남긴다.

```mermaid
sequenceDiagram
    actor S as 학생
    participant AI as AI 도구
    participant C as 코드 · 터미널
    participant G as git
    S->>AI: ① 기획 프롬프트 + 내 주제
    AI-->>S: 계획 초안
    S->>S: 받아들일 것 · 고칠 것 · 버릴 것 표시
    S->>AI: ② 구현 프롬프트 + 현재 파일
    AI-->>S: 코드 제안
    S->>C: 직접 붙이고 고침
    S->>C: ③ flutter analyze · test · build web
    C-->>S: 통과
    S->>AI: ④ 리뷰 프롬프트 + git diff
    AI-->>S: 지적 목록
    S->>G: commit · 마지막 줄 AI: 도구 / 받아들임 / 고침 / 버림
```

AI는 제안만 하고, 코드에 넣고 확인하고 커밋하는 사람은 학생입니다. 각 화살표에서 무엇을 받아들이고 고치고 버렸는지가 커밋 마지막 줄의 근거가 됩니다.

```text
feat: 목록 화면을 스터디 기록으로 교체

AI: Claude / 모델 클래스 초안 받아들임 / 필드 이름 고침 / 샘플 데이터 버림
```

- `AGENTS.md`는 AI 코딩 도구에게 주는 규칙입니다 (확인 3종 통과 후 커밋, 기록 지우는 명령 금지).
- 앱의 AI 기능은 실시간 연동이 아니어도 됩니다. `lib/widgets/ai_suggestion_card.dart`는 미리 준비한 답을 로딩 뒤 보여 주고, 화면에 **"AI 생성 예시"**라고 표시합니다.

**내 앱으로 바꿀 곳**: `AiSuggestionCard`의 `_presets`를 내 앱 시나리오의 답으로. AI가 만든 이미지·문구가 있으면 화면과 스토어 페이지에 표시.

**스스로 확인**
- [ ] `git log --format=%B | grep '^AI:'` 줄 수 = 커밋 수
- [ ] AI를 안 쓴 커밋은 `AI: 사용 안 함`

**흔한 실수**: 마지막 날 한 번에 몰아 커밋하기. 가이드는 "마지막에 한 번에 올린 커밋은 과정으로 보지 않는다"고 합니다. 빌드가 될 때마다 작게 커밋하세요. `--force`, `rebase`, `reset --hard`, `--amend`는 쓰지 않습니다.

<details>
<summary><b>단계 7 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 앱 안의 AI 기능(mock)을 무엇으로 할지 정할 때 씁니다. `[내 앱 주제]`와 `[AI가 도와줄 순간]`을 채우세요. 고른 기능은 `docs/goal.md` 9칸에, 미리 준비한 답은 다음 구현 프롬프트에 씁니다.

```text
너는 AI 기능 기획 도우미다. 이 과제의 AI 기능은 실시간 연동 없이 "미리 준비한 답을 로딩 뒤 보여 주는 방식(mock)"도 허용된다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- AI가 도와줄 순간: [AI가 도와줄 순간]
- 내 데이터의 분류 칸(예: category): [칸 이름과 값들]
[할 일]
1) AI 기능 후보 2개: 어느 화면 | 사용자가 누르는 것 | 보여 줄 답 | 왜 도움이 되나
2) 1개를 추천하고, 분류 값마다 미리 준비할 답 1~2문장씩(lib/widgets/ai_suggestion_card.dart의 _presets 자리)
3) 화면에 "AI 생성 예시"를 어떻게 표시할지, 답이 틀릴 수 있다는 안내 문구
[출력 형식] docs/goal.md "9. AI 기능" 칸 마크다운 + _presets에 넣을 표.
[하지 말 것] API 키가 필요한 실제 연동을 필수로 두기, 건강·법률·금융 판단을 단정하는 답, 사용자 개인정보를 AI에 보내는 설계.
```

**② 구현** — 미리 준비한 AI 답을 내 앱에 넣을 때 씁니다. 기획에서 만든 `_presets` 표와 카드 파일을 붙여 넣으세요. 이 커밋의 AI 줄에는 "어떤 답을 그대로 썼고 어떤 답을 내가 고쳤는지"를 남깁니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[미리 준비한 답 표] [기획에서 만든 표 붙여 넣기]
[현재 코드]
--- lib/widgets/ai_suggestion_card.dart ---
[붙여 넣기]
[할 일]
1) _presets를 내 분류 값과 답으로 바꾼다. 맞는 값이 없을 때의 기본 답도 하나
2) 버튼 → 로딩(FutureBuilder) → 답 표시 흐름은 그대로
3) 답 위나 아래에 "AI 생성 예시" 표시와 "참고용, 틀릴 수 있어요" 안내
[출력 형식] 바뀐 파일 전체 코드 + 바꾼 이유 3줄 + 확인 방법.
[하지 말 것] http로 실제 AI API 부르기, API 키를 코드에 넣기, 새 패키지, "AI 생성 예시" 표시 지우기.
```

**③ 검증** — 제출 전 AI 협업 기록이 빠짐없는지 점검할 때 씁니다. `git log` 결과를 붙여 넣으세요. 빠진 커밋은 기록을 지우거나 고치지 말고, 다음 커밋과 `docs/progress.md`에 사실대로 보충합니다.

```text
너는 과제 제출 전 기록을 점검하는 조교다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- git log --format='%h %s%n%b' 출력: [붙여 넣기]
- 커밋 수: git rev-list --count HEAD → [숫자]
- AI 줄 수: git log --format=%B | grep -c '^AI:' → [숫자]
- 앱 안 AI 기능 화면 설명: [설명]
[점검 항목]
1) 모든 커밋 마지막 줄에 `AI: 도구 / 받아들임 / 고침 / 버림` (AI를 안 쓴 커밋은 `AI: 사용 안 함`)
2) 받아들임·고침·버림이 "코드 받음"처럼 뭉뚱그려지지 않고 무엇인지 구체적인가
3) 마지막 날 한꺼번에 몰린 커밋이 아니라 단계마다 나뉘었는가
4) 앱 화면에 "AI 생성 예시" 표시가 있는가
[출력 형식] 표: 항목 | 통과/실패 | 근거(커밋 해시) | 다음 행동. 구체적이지 않은 AI 줄은 더 나은 예로 다시 써 줘(다음 커밋에 쓸 수 있게).
[하지 말 것] --amend, rebase, reset --hard, push --force로 과거 커밋을 고치라고 권하기.
```

**④ 리뷰** — AI 기능 diff 또는 커밋 메시지 초안을 점검할 때 씁니다. `git diff`와 쓰려는 커밋 메시지를 함께 붙여 넣으세요. 리뷰 결과를 반영해 AI 줄을 고칩니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어이자 AI 사용 기록 점검자다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 7 — 앱의 AI 기능(mock) + AI 협업 기록
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[쓰려는 커밋 메시지] [붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] "AI 생성 예시" 표시가 있는가, AI 답이 사실처럼 단정하지 않는가, API 키·토큰이 없는가, 커밋 AI 줄이 이번 diff 내용과 맞는가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 8. 다크패턴 1개 설계

**목표**: 6가지 유형 중 1개를 일부러 설계해 "다크패턴 예시"로 표시하고, 정직한 버전과 비교해 무엇이 속이는지 설명한다.

```mermaid
flowchart LR
    subgraph DARK["다크패턴 예시 · 미리 체크된 선택"]
        direction TB
        d1["폼 열기"] --> d2["광고 수신 ☑ 이미 체크<br/>작고 흐린 글씨"]
        d2 --> d3["그냥 저장"]
        d3 --> d4["모르는 사이 '동의'한 셈"]
    end
    subgraph HONEST["정직한 버전"]
        direction TB
        h1["폼 열기"] --> h2["광고 수신 ☐ 비어 있음<br/>무엇을 · 얼마나 · 끄는 법을 같은 크기로"]
        h2 --> h3["원할 때만 직접 체크"]
        h3 --> h4["알고 고른 선택"]
    end
```

같은 "폼 열기 → 저장" 흐름에서 기본값과 글씨 크기만 달라도 결과가 "모르고 동의"와 "알고 선택"으로 갈립니다. 발표에서는 이 두 줄을 나란히 보여 주며 무엇이 속이는지 설명합니다.

```mermaid
mindmap
  root((다크패턴 6유형 중 1개))
    숨은 갱신
    순차 공개 가격
    미리 체크된 선택
    잘못된 계층 구조
    취소 · 탈퇴 방해
    반복 간섭
```

가이드의 6유형입니다. 내 앱 흐름에 가장 자연스럽게 끼어들 수 있는 1개만 고릅니다.

```dart
// lib/widgets/dark_pattern_demo.dart — 유형: 미리 체크된 선택
bool _darkChecked = true;    // ← 다크패턴: 처음부터 체크
bool _honestChecked = false; // ← 정직한 버전: 처음엔 비어 있음
```

```dart
// lib/screens/place_form_screen.dart — 기본은 꺼짐, ☰ 메뉴에서 켤 때만 보인다
if (_isNew && showDark) ...[
  const SizedBox(height: 24),
  const DarkPatternDemo(),
],
```

- 나쁜 예: 광고 수신 동의가 처음부터 체크, 글씨가 작고 흐림 → 그냥 저장하면 "동의"한 셈
- 정직한 예: 비어 있는 채로 시작, 무엇을 얼마나 받는지와 끄는 방법을 같은 크기로

**내 앱으로 바꿀 곳**: 내 앱에 어울리는 유형 하나를 고르세요 — 숨은 갱신, 순차 공개 가격, 미리 체크된 선택, 잘못된 계층 구조, 취소·탈퇴 방해, 반복 간섭.

**스스로 확인**
- [ ] 앱을 처음 켜면 다크패턴이 보이지 않는다 (기본 꺼짐)
- [ ] 켜면 "다크패턴 예시" 표시와 정직한 버전이 함께 보인다
- [ ] 값이 어디에도 저장·전송되지 않는다 (실제 결제·수집 없음)
- [ ] README 5장에 "무엇이 사용자를 속이는지" 두세 문장

**흔한 실수**: 다크패턴만 만들고 비교·설명을 빼기, 또는 2개 이상 넣기. 딱 1개, 표시, 비교, 설명이 한 세트입니다.

<details>
<summary><b>단계 8 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 6유형 중 내 앱에 맞는 다크패턴 1개와 정직한 버전을 정할 때 씁니다. `[내 앱 주제]`와 `[화면 5개 이름]`을 채우세요. 고른 유형·위치·정직한 버전을 `docs/goal.md` 8칸에 옮깁니다.

```text
너는 서비스 디자인 윤리를 가르치는 기획 도우미다. 이 과제는 다크패턴을 "알아보고 피하는 능력"을 보이려고 1개를 일부러 설계해 표시하고 정직한 버전과 비교한다. 실제로 사용자를 속이거나 정보를 모으지 않는다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- 화면 5개: [화면 5개 이름]
[할 일]
1) 6유형(숨은 갱신, 순차 공개 가격, 미리 체크된 선택, 잘못된 계층 구조, 취소·탈퇴 방해, 반복 간섭)마다 내 앱에서 생길 수 있는 장면 한 줄
2) 1개를 추천: 어느 화면 | 다크패턴 버전 | 정직한 버전 | 사용자가 잃는 것
3) "무엇이 사용자를 속이는지" 두세 문장 (README 5장용)
4) 기본은 꺼짐, 켜면 "다크패턴 예시" 표시와 정직한 버전이 함께 보이게 하는 방법
[출력 형식] docs/goal.md "8. 다크패턴 1개" 칸 마크다운 + README용 설명 문단.
[하지 말 것] 2개 이상 고르기, 실제 결제·수집·전송이 일어나는 설계, 특정 실제 서비스 이름을 들어 비난하기.
```

**② 구현** — 고른 다크패턴 예시와 정직한 버전을 나란히 만들 때 씁니다. 기획 결과와 현재 데모 파일을 붙여 넣으세요. 값이 어딘가에 저장·전송되는 제안이 오면 반드시 버리고 "버림"에 적습니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다. 교육용 비교 예시를 만든다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[고른 유형] [유형] / 화면: [화면] / 다크패턴 버전: [설명] / 정직한 버전: [설명]
[현재 코드]
--- lib/widgets/dark_pattern_demo.dart ---
[붙여 넣기]
[할 일]
1) 다크패턴 예시와 정직한 버전을 위아래(Column)로 나란히. 각 카드 위에 "다크패턴 예시" / "정직한 버전" 라벨
2) 상태는 이 위젯 안의 setState로만. 값은 어디에도 저장·전송하지 않는다
3) SettingsViewModel.showDarkPattern이 참일 때만 보인다(기본 꺼짐)
4) 코드 주석에 유형 이름과 "무엇이 속이는가" 한 줄
[출력 형식] 바뀐 파일 전체 코드 + 확인 방법.
[하지 말 것] 다크패턴을 기본으로 켜기, 라벨 없이 다크패턴만 두기, Repository·http 호출, 새 패키지.
```

**③ 검증** — 다크패턴 예시가 안전하게 격리됐는지 확인할 때 씁니다. 처음 켠 화면과 스위치를 켠 화면 설명, `db.json` 변화를 붙여 넣으세요. 비교 캡처 1장을 `docs/screenshots/`에 남깁니다.

```text
너는 서비스 윤리 관점의 QA 조교다. 단계 8(다크패턴 1개 설계)이 끝났는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- 앱을 처음 켰을 때 다크패턴이 보이나: [예/아니오]
- ☰에서 켠 뒤 화면: [설명]
- 다크패턴 체크박스를 누르고 저장한 뒤 db.json 변화: [설명]
- README에 쓴 "무엇이 사용자를 속이는지": [붙여 넣기]
- flutter analyze / flutter test 결과: [붙여 넣기]
[점검 항목]
1) 기본 꺼짐
2) 켜면 "다크패턴 예시" 라벨과 정직한 버전이 함께 보인다
3) 값이 저장·전송되지 않는다(db.json 변화 없음)
4) 다크패턴이 정확히 1개
5) 설명이 "무엇이 · 왜 속이는지 · 정직한 버전은 무엇이 다른지"를 담는다
[출력 형식] 표: 항목 | 통과/실패/모름 | 근거 | 다음 행동.
[하지 말 것] db.json을 확인하지 않고 3번을 통과로 적기.
```

**④ 리뷰** — 다크패턴 diff를 커밋 전에 윤리·개인정보 관점으로 점검할 때 씁니다. `git diff`를 붙여 넣으세요. 이 단계는 특히 "버림" 칸이 중요합니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어이자 서비스 윤리 검토자다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 8 — 교육용 다크패턴 예시 1개 + 정직한 버전 비교
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] 다크패턴이 기본으로 켜지는 경로, 라벨 없는 다크패턴, 값이 Repository·http로 흘러가는 경로, 다크패턴 2개 이상, 정직한 버전도 글씨 크기·대비·기본값이 정말 공정한가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 9. 테스트 · 빌드 · 태그

**목표**: 서버 없이 도는 테스트가 통과하고, 빌드가 성공한 커밋에 태그를 남긴다.

```mermaid
gitGraph
    commit id: "템플릿 복사"
    commit id: "단계 1~3" tag: "v0.3"
    commit id: "단계 4 Provider"
    commit id: "단계 5 폼"
    commit id: "단계 6 · 8"
    commit id: "단계 10 화면 4 · 5"
    commit id: "테스트 실패" type: REVERSE
    commit id: "fakes.dart 고침" type: HIGHLIGHT tag: "v2.0"
```

커밋은 단계마다 작게 쌓고, 태그는 "확인 3종이 통과한 커밋"에만 붙입니다. 테스트가 깨진 커밋(뒤집힌 점)을 고친 다음 커밋이 마지막으로 빌드가 성공한 지점이므로 거기에 `v2.0`을 답니다.

```dart
// test/fakes.dart — 가짜 Repository를 넣으면 서버 없이 테스트가 돈다
await tester.pumpWidget(AppRoot(repository: FakePlaceRepository(seed: samplePlaces)));
await tester.pumpAndSettle();
expect(find.text('중앙도서관 3층'), findsOneWidget);
```

| 테스트 파일 | 확인하는 것 |
|---|---|
| `test/place_list_test.dart` | 데이터·빈·오류·데모 빈 4상태, 상세 즐겨찾기 → 목록 반영 |
| `test/place_form_test.dart` | 빈 칸 검증 안내, 저장(POST) 후 목록 갱신 |
| `test/memory_repository_test.dart` | 데모 모드 Repository의 GET·POST·PATCH, 서버 없이 목록 |

```bash
flutter analyze && flutter test && flutter build web
git tag v0.3 && git push --tags      # 12/10 수업 끝
git tag v2.0 && git push --tags      # 12/23 최종 — 마지막으로 빌드가 성공한 커밋
```

**스스로 확인**
- [ ] `flutter analyze`: No issues found
- [ ] `flutter test`: All tests passed
- [ ] GitHub 저장소의 Tags에 `v0.3`, `v2.0`

**흔한 실수**: 모델을 바꾸고 `test/fakes.dart`를 안 고쳐 테스트 실패. `--tags` 푸시를 빼먹어 GitHub에 태그가 안 보임.

<details>
<summary><b>단계 9 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 내 앱에서 무엇을 테스트할지 고를 때 씁니다. `[화면 5개 이름]`과 `[핵심 흐름]`을 채우세요. 고른 테스트 목록은 `docs/progress.md` 다음 할 일 칸에 적습니다.

```text
너는 Flutter 테스트 계획을 돕는 조교다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 화면 5개: [화면 5개 이름]
- 사용자가 가장 자주 할 핵심 흐름: [핵심 흐름]
- 지금 있는 테스트 파일: test/place_list_test.dart, test/place_form_test.dart, test/memory_repository_test.dart (내 앱에 맞게 바꿨는지: [예/아니오])
[할 일]
1) 서버 없이(test/fakes.dart의 가짜 Repository로) 돌릴 위젯 테스트 후보 5개: 이름 | 무엇을 확인 | 어느 파일 | 우선순위
2) 꼭 필요한 3개 추천: 4상태, 공유 상태 반영, 폼 검증·저장
3) 12/23까지 태그 일정: v0.3(12/10), v2.0(마지막으로 빌드가 성공한 커밋)
[출력 형식] 표 1개 + 일정 3줄.
[하지 말 것] 실제 json-server가 필요한 테스트, mockito 등 새 패키지, 통합 테스트(integration_test) 권하기.
```

**② 구현** — 내 모델로 바뀐 테스트를 고치거나 새 화면 테스트를 추가할 때 씁니다. 실패한 테스트 출력과 관련 파일을 붙여 넣으세요. 테스트를 "통과하게 지우자"는 제안은 버리고 그 사실을 AI 줄에 남깁니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 테스트 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[현재 상태]
- flutter test 실패 출력: [붙여 넣기, 없으면 "없음"]
- 추가하고 싶은 테스트: [테스트 이름과 확인할 것]
[현재 코드]
--- test/fakes.dart ---
[붙여 넣기]
--- 고칠 또는 본뜰 테스트 파일 ---
[붙여 넣기]
[할 일]
1) 실패 원인을 한 줄로 짚고, 모델이 바뀌어서라면 test/fakes.dart의 샘플·가짜를 고친다
2) 새 테스트는 AppRoot(repository: FakeXxxRepository(seed: ...))로 서버 없이, pumpAndSettle 후 find.text로 확인
3) 테스트 이름은 한국어로 "무엇을 하면 무엇이 보인다"
[출력 형식] 바뀐 테스트 파일 전체 코드 + 실패 원인 설명 + 실행 명령.
[하지 말 것] 실패하는 테스트를 지우거나 skip으로 덮기, expect를 약하게 바꾸기, 새 패키지.
```

**③ 검증** — 태그를 달기 직전, 확인 3종과 태그 상태를 최종 점검할 때 씁니다. 세 명령 출력과 `git tag`·`git status` 결과를 붙여 넣으세요. 모두 통과일 때만 태그를 달고 `git push --tags`까지 합니다.

```text
너는 제출 직전 빌드를 점검하는 조교다. 지금 커밋에 태그를 달아도 되는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- flutter analyze 출력: [붙여 넣기]
- flutter test 출력 마지막 5줄: [붙여 넣기]
- flutter build web 출력 마지막 3줄: [붙여 넣기]
- git status: [붙여 넣기]
- git tag: [붙여 넣기]
- git log --oneline -5: [붙여 넣기]
[점검 항목]
1) analyze "No issues found", test "All tests passed", build web 성공
2) 커밋 안 된 변경이 없다(git status 깨끗)
3) 달려는 태그 이름: [v0.3 또는 v2.0] — 이미 있으면 새 이름 제안이 아니라 멈추라고 알려 줘
4) 마지막 커밋 메시지 끝에 AI 줄이 있다
[출력 형식] "태그 달아도 됨 / 아직 안 됨" 한 줄 + 표: 항목 | 통과/실패 | 근거 | 다음 행동 + 실행할 명령(git tag, git push --tags).
[하지 말 것] 태그 지우기·옮기기(git tag -d, -f), push --force 권하기.
```

**④ 리뷰** — 테스트 diff를 커밋 전에 점검할 때 씁니다. `git diff`를 붙여 넣으세요. 테스트가 정말 무언가를 확인하는지가 핵심입니다.

```text
너는 깐깐하지만 친절한 Flutter 테스트 리뷰어다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 9 — 테스트 · 빌드 · 태그
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] 지워지거나 skip된 테스트, 항상 통과하는 약한 expect, 실제 서버에 기대는 테스트, 테스트 샘플 데이터 속 실제 사람 정보, 테스트 이름이 확인 내용을 설명하는가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>

### 단계 10. 화면 4 · 5 확장

**목표**: 화면 5개가 이어지게 한다 (3개 이상 실제 동작은 이미 충족).

```mermaid
classDiagram
    class Place {
        +String id
        +String title
        +String category
        +String memo
        +int rating
        +fromJson(json) Place
        +toJson() Map
    }
    class PlaceRepository {
        <<abstract>>
        +fetchAll() Future
        +create(draft) Future
        +update(place) Future
    }
    class HttpPlaceRepository
    class MemoryPlaceRepository
    class FakePlaceRepository
    class PlaceViewModel {
        +placesFuture
        +favoriteCount int
        +load()
        +toggleFavorite(id)
        +save(place, isNew)
    }
    class StatsScreen {
        <<새 화면 4 예시>>
        +build(context)
    }
    PlaceRepository <|.. HttpPlaceRepository
    PlaceRepository <|.. MemoryPlaceRepository
    PlaceRepository <|.. FakePlaceRepository
    PlaceViewModel --> PlaceRepository : 사용
    PlaceViewModel --> Place : 들고 있음
    StatsScreen ..> PlaceViewModel : context.watch
```

새 화면 4·5는 새 Repository나 새 패키지 없이 **이미 있는 `PlaceViewModel`을 `watch`해서** 만들 수 있습니다. `StatsScreen`은 예시 이름이며, 모델에 필드를 더하면 `Place`·`fromJson`·`toJson`과 세 Repository의 샘플 데이터를 함께 고칩니다.

```dart
// lib/main.dart — 이름 붙은 라우트 자리
routes: {
  AppRoutes.home: (_) => const PlaceListScreen(),
  AppRoutes.screen4: (_) => const TodoScreen(number: 4, hint: '예: 결과 · 통계 · 지도 화면'),
  AppRoutes.screen5: (_) => const TodoScreen(number: 5, hint: '예: 설정 · 내 정보 · 온보딩 화면'),
},
```

**바꾸는 순서**
1. `lib/screens/todo_screen.dart`를 복사해 `stats_screen.dart` 같은 새 파일을 만든다
2. 데이터가 필요하면 `context.watch<PlaceViewModel>()`로 **이미 있는 상태**를 읽는다 (예: 카테고리별 개수, 별점 평균)
3. `main.dart`의 `routes`에서 `TodoScreen`을 새 화면으로 바꿔 끼운다
4. `lib/widgets/app_drawer.dart`의 메뉴 이름을 바꾼다
5. 새 화면에도 테스트 하나 (`find.text`로 제목이 보이는지)

**스스로 확인**
- [ ] ☰에서 5개 화면 모두 이동 가능
- [ ] README 4장 "화면 5개 흐름" 표를 내 화면으로 고침

**흔한 실수**: 새 패키지(지도, 차트)부터 넣기. 기본 위젯으로 먼저 돌게 하고 커밋한 뒤 확장하세요.

<details>
<summary><b>단계 10 프롬프트 4종</b> — 기획 · 구현 · 검증 · 리뷰 (펼쳐서 복사)</summary>

**① 기획** — 화면 4·5를 무엇으로 할지 정할 때 씁니다. `[내 앱 주제]`와 `[화면 1~3 이름]`을 채우세요. 고른 두 화면을 `docs/goal.md` 4칸 표와 `docs/menu.md` 확장 표에 옮깁니다.

```text
너는 Flutter 앱 화면 흐름을 돕는 기획 도우미다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 정보]
- 내 앱 주제: [내 앱 주제]
- 화면 1~3(이미 동작): [화면 1~3 이름]
- 중간고사 화면 흐름에 있었지만 아직 없는 화면: [화면들]
- ViewModel에 이미 있는 값: [필드·getter 목록]
[할 일]
1) 화면 4·5 후보 각 2개: 이름 | 보여 줄 것 | 이미 있는 어떤 상태를 읽나 | 새로 필요한 것
2) 새 데이터 없이 이미 있는 상태(목록, 즐겨찾기 등)만으로 만들 수 있는 조합 추천
3) docs/menu.md "고른 확장 / 뺀 것" 표에 넣을 행(뺀 것과 이유 포함)
[출력 형식] docs/goal.md "4. 화면 5개 흐름" 표 갱신본 + menu.md 표 행.
[하지 말 것] 지도·차트·로그인처럼 새 패키지나 외부 서비스가 필요한 화면을 먼저 권하기.
```

**② 구현** — `TodoScreen` 자리를 새 화면으로 바꿔 끼울 때 씁니다. 기획에서 고른 화면 1개와 파일들을 붙여 넣으세요. 한 화면씩 만들고 확인 3종 통과 후 커밋합니다.

```text
너는 수업 기본기만 배운 학생을 돕는 Flutter 페어 프로그래머다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[만들 화면] 이름: [화면 이름] / 보여 줄 것: [설명] / 읽을 상태: [ViewModel 값]
[현재 코드]
--- lib/screens/todo_screen.dart ---
[붙여 넣기]
--- lib/main.dart (routes 부분) ---
[붙여 넣기]
--- lib/widgets/app_drawer.dart ---
[붙여 넣기]
--- lib/viewmodels/place_view_model.dart ---
[붙여 넣기]
[할 일]
1) lib/screens/[새 파일].dart: StatelessWidget, context.watch로 이미 있는 상태만 읽어 기본 위젯(ListTile, Card, LinearProgressIndicator 등)으로 표시
2) 목록이 비었거나 로딩 중일 때도 화면이 깨지지 않게
3) main.dart routes에서 TodoScreen을 새 화면으로, app_drawer.dart 메뉴 이름 변경
4) 새 화면 위젯 테스트 1개(find.text로 제목 확인)
[출력 형식] 새 파일 전체 + 바뀐 부분 + 테스트 코드 + 확인 방법.
[하지 말 것] 새 Repository·새 Provider 만들기(꼭 필요하면 이유부터), 지도·차트 패키지, 다른 화면 구조 바꾸기.
```

**③ 검증** — 화면 5개가 모두 이어지는지 최종 확인할 때 씁니다. 화면별 이동 결과와 확인 3종 출력을 붙여 넣으세요. 결과 표를 README 4장 "화면 5개 흐름"에 그대로 옮겨도 됩니다.

```text
너는 Flutter 수업의 QA 조교다. 단계 10(화면 4 · 5 확장)이 끝났는지 판정해 줘.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[내 결과]
- 화면 1~5 이름과 ☰에서 이동했을 때 보인 것: [화면마다 한 줄]
- 데이터가 0개일 때 화면 4·5: [설명]
- 서버를 끈 상태에서 화면 4·5: [설명]
- flutter analyze / flutter test / flutter build web 결과: [붙여 넣기]
[점검 항목]
1) 5개 화면 모두 이동 가능, 3개 이상이 실제 동작
2) 빈 목록·오류 상태에서도 화면 4·5가 깨지지 않는다
3) 새 화면 테스트가 있고 통과한다
4) README "화면 5개 흐름" 표와 docs/goal.md가 실제 화면과 같다
[출력 형식] 표: 화면 | 이동 | 실제 동작 | 빈/오류 상태 | 다음 행동. 마지막에 전체 판정 한 줄.
[하지 말 것] 이동 결과를 적지 않은 화면을 통과로 적기.
```

**④ 리뷰** — 새 화면 diff를 커밋 전에 점검할 때 씁니다. `git diff`를 붙여 넣으세요. 받아들임·고침·버림을 AI 줄에 남깁니다.

```text
너는 깐깐하지만 친절한 Flutter 코드 리뷰어다.
[맥락]
- Flutter 기말 과제. 시작 템플릿 "가 볼 곳"을 내 앱 [내 앱 주제]로 바꾸는 중.
- 구조: lib/screens(화면) → lib/viewmodels(provider ChangeNotifier) → lib/data(Repository) → server/db.json(json-server 0.17.4). 모델은 lib/models, 테스트 가짜는 test/fakes.dart.
- 제약: 수업 기본기만 쓴다 — StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form+TextFormField validator, Navigator, Hero/Animated* + MediaQuery.disableAnimations. 새 패키지 추가 금지, 폴더 구조 유지.
[이번 단계] 단계 10 — 화면 4 · 5 확장
[변경 내용] git diff 결과:
[git diff 붙여 넣기]
[공통 리뷰 기준]
1) 기본기: 위 제약을 지키는가, 화면에서 http를 직접 부르지 않는가, 새 패키지가 없는가
2) 접근성: 글자 대비·크기, 아이콘 버튼 tooltip, 오류 안내가 색만이 아니라 글자로도 보이는가
3) 다크패턴 윤리: 사용자를 속이는 기본값·문구·버튼 배치가 없는가
4) 개인정보: 실명·학번·연락처·API 키·비밀번호가 코드·db.json·주석에 없는가
[이 단계에서 특히 볼 것] 새 화면이 이미 있는 상태를 재사용하는가(중복 요청·중복 Provider 없음), 빈·오류 상태 처리, 큰 글자 설정에서 넘치지 않는가, 숫자·통계를 과장하거나 오해하게 보여 주지 않는가
[출력 형식]
- "꼭 고칠 것 / 고치면 좋은 것 / 잘한 것" 세 묶음, 항목마다 파일:줄과 이유 한 줄
- 마지막 줄에 커밋 기록 틀 `AI: [도구] / 받아들임: … / 고침: … / 버림: …`을 빈칸으로 남겨 줘(내가 채운다)
[하지 말 것] 코드 전체 다시 쓰기, 기준 밖 취향 지적, diff에 없는 내용 추측
```

</details>


---

## 3. 막힐 때

| 증상 | 원인 | 해결 |
|---|---|---|
| 에뮬레이터에서 오류 상태만 뜸 | 에뮬레이터의 `localhost`는 에뮬레이터 자신 | 기본값 `10.0.2.2`가 쓰이는지 `lib/config.dart` 확인 |
| 실기기에서 연결 안 됨 | PC 주소를 모름, 다른 Wi-Fi, 방화벽 | 같은 Wi-Fi, PC IP 확인(macOS `ipconfig getifaddr en0`, Windows `ipconfig`), `--dart-define=API_BASE=http://<PC IP>:3000`, PC 방화벽에서 3000 허용 |
| 포트 3000이 이미 사용 중 | 다른 프로그램이 점유 | `npx json-server@0.17.4 --watch db.json --port 3300 --host 0.0.0.0` + `--dart-define=API_BASE=http://localhost:3300` |
| 웹에서 요청이 막힘 (CORS) | 다른 주소의 서버 | json-server 0.17.4 기본 설정을 그대로 (CORS 허용). 다른 서버를 쓰지 않기 |
| `npm i` 실패 | Node 미설치·구버전 | Node LTS 설치 후 다시 |
| 테스트 실패 | 모델을 바꾸고 가짜를 안 고침 | `test/fakes.dart`, `memory_place_repository.dart`의 데이터도 같이 |
| 저장했는데 목록이 그대로 | 저장 후 `load()`를 안 부름 | `save()` 끝에서 `load()` |
| 데모 모드에서 추가한 항목이 사라짐 | 메모리 목록이라 새로고침하면 처음으로 | 정상 동작. 진짜 저장은 json-server로 |

---

## 4. 12/23 제출 체크리스트

- [ ] 저장소 URL + 태그 `v2.0` (마지막으로 빌드가 성공한 커밋)
- [ ] README 목차 7개를 내 앱 내용으로 (아래 틀)
- [ ] `AGENTS.md`, `docs/goal.md`, `docs/menu.md`, `docs/progress.md`(커밋마다 한 줄)
- [ ] 화면 5개, 3개 이상 동작, 4상태 캡처, POST·PATCH 캡처
- [ ] 애니메이션 1개 + "왜 움직이나" 한 문장 + Reduce Motion 확인
- [ ] 다크패턴 1개 + 정직한 버전 비교 + 설명
- [ ] 모든 커밋 마지막 줄 `AI: 도구 / 받아들임 / 고침 / 버림`
- [ ] 실기기 설치 사진 + 30초 데모 영상 (안 되면 이유 + 에뮬레이터 영상)
- [ ] 사용자 리뷰 2~3명 기록 (**실명·학번·연락처 금지**, "사용자 A"처럼)
- [ ] 가상 스토어 페이지 1장 (이름, 부제, 짧은 설명, 스크린샷 3장)
- [ ] 6분 발표 영상 + 발표 자료, 포트폴리오(11~15주 기록과 회고)
- [ ] 코드·`db.json`·커밋에 API 키·비밀번호·개인정보 없음

---

## 5. 제출용 README 틀 (가이드 4장 목차)

제출 전에 위 안내(0~4장)를 지우고 아래를 내 앱으로 채우세요.

1. **앱 소개**: 앱 이름, 한 줄 목적, 스크린샷 (200~300자)
2. **문제와 목적**: 누구의 어떤 순간, 근거(리뷰 한 줄 또는 고객 여정 최저점), 이뤘는지 판단하는 기준
3. **사용 기술**: 최소 기술 4가지와 Provider·json-server를 **어느 파일**에 썼는지 표
4. **설계와 구현**: 시스템 아키텍처 그림(단계 1의 3층 그림을 내 클래스 이름으로), 데이터 흐름 뷰(가져오기 → 정리 → 보여 주기 → 가공·쓰기 → 공유), 화면 5개 흐름 표
5. **검증과 고찰**: 실기기 결과, 사용자 리뷰(반영·보류·안 함), 다크패턴 비교, 알려진 한계
6. **실행 방법**: 설치, `cd server && npm i && npm run mock`, 서버 주소 표
7. **참고 자료와 AI 사용 기록**: 공식 문서 링크, AI 도구별 받아들임·고침·버림 요약

템플릿 스크린샷: `docs/screenshots/` — 목록(01), 상세·AI(02), 즐겨찾기 공유(02b), 폼 검증(03), 다크패턴(04), POST 후 목록(05), PATCH 후 상세(05b), 오류(06), 빈(07), 로딩(08).

참고: Flutter 공식 문서 https://docs.flutter.dev · provider https://pub.dev/packages/provider · http https://pub.dev/packages/http · json-server 0.17.4 https://github.com/typicode/json-server/tree/v0.17.4 · 기말 가이드 https://gai3008-final-a6099841.miri.dev

---

## 6. 바꾼 점

**3차 정리 (README·docs만, 코드 변경 없음)**

- 앞부분에 "일정 한눈에"(gantt)와 "AI 프롬프트 쓰는 법"(기획 → 구현 → 검증 → 리뷰 순환) 추가
- 단계 1~10마다 Mermaid 그림 1개 이상(flowchart · sequenceDiagram · stateDiagram · mindmap · gitGraph · classDiagram)
- 단계 1~10마다 붙여 넣기용 1샷 프롬프트 4종(총 40개), 접기(`<details>`) 안에 복사 버튼이 생기는 코드 블록으로

**2차 정리**

수업 범위의 기본기만 남기도록 정리했습니다.

- **데모 모드 추가**: `--dart-define=DEMO=true`이면 `lib/data/memory_place_repository.dart`(메모리 목록)를 씁니다. GitHub Pages 데모 사이트 전용이며, 기본 실행은 그대로 json-server입니다.
- **데모 사이트 배포**: `.github/workflows/pages.yml` (Flutter 3.44.0 고정). 원본 저장소에서만 돌고, 템플릿으로 복사한 저장소에서는 건너뜁니다.
- **걷어낸 것**
  - `Place.fromJson`의 Dart 3 패턴 매칭(`switch` 구조 분해) → `is` 검사와 기본값으로
  - `whereType<Place>()` → `for` 반복문으로 null 항목 빼기
  - `HttpPlaceRepository`의 쓰지 않던 `http.Client`·`baseUrl` 인자 → 주소는 `lib/config.dart` 한 곳
  - 서랍 메뉴의 cascade(`nav..pop()..pushNamed()`) → 두 줄로
  - 다크패턴 비교의 `LayoutBuilder` 가로/세로 전환 → 세로 `Column` 하나
  - `pubspec.yaml`의 영문 기본 주석
- **추가한 테스트**: `test/memory_repository_test.dart` (데모 Repository GET·POST·PATCH, 데모 앱 목록)

---

ⓒ 2026 Baryon Labs · 연세대학교 GAI3008-01 교육자료
