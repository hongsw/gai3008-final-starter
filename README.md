# 가 볼 곳 — GAI3008 기말 시작 템플릿

> **데모 사이트(서버 없이 바로 써 보기): https://hongsw.github.io/gai3008-final-starter/**
> 목록 → 상세 → 추가/수정 폼 3화면이 브라우저에서 돕니다. 데모 사이트는 json-server 대신 메모리 목록을 쓰므로, 새로고침하면 처음 데이터로 돌아갑니다.

![데모 사이트](docs/screenshots/00_demo_site.png)

이 저장소는 **기말 프로젝트의 시작 템플릿**입니다. GitHub에서 **Use this template**으로 내 저장소를 만든 뒤, 예시 앱 "가 볼 곳"을 **내 중간고사 앱으로 바꿔 가며** 기말 필수 요소를 하나씩 채웁니다.

이 README는 지금은 **단계 1~10 안내서**, 12/23에는 **내 앱의 보고서**(맨 아래 "제출용 README 틀")가 됩니다.

코드는 **수업에서 배운 기본기만** 씁니다: StatelessWidget/StatefulWidget, Future·async/await, FutureBuilder, provider(ChangeNotifier), http, Form/TextFormField validator, Navigator.push, Hero + MediaQuery.disableAnimations. 패키지는 `provider`, `http` 두 개뿐입니다.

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

각 단계는 **목표 → 핵심 코드 → 내 앱으로 바꿀 곳 → 스스로 확인 → 흔한 실수** 순서입니다. 코드는 실제 파일에서 짧게 뽑았습니다.

### 단계 1. 실행과 3층 구조

**목표**: 앱이 돌고, "이 값은 어디서 오나?"를 화살표로 답할 수 있다.

```text
화면 (lib/screens)  ──읽기/버튼──▶  ViewModel (Provider)  ──요청──▶  Repository  ──HTTP──▶  json-server
        ▲                                   │
        └────────── notifyListeners ────────┘
```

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

### 단계 2. 모델과 Repository (GET)

**목표**: 서버 JSON을 내 데이터 클래스로 바꾸고, 목록을 읽어 온다.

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

### 단계 3. FutureBuilder 4상태

**목표**: 로딩·오류·빈·데이터 4상태가 화면에 각각 보인다.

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

### 단계 4. Provider로 상태 공유

**목표**: 두 화면 이상이 같은 상태를 보고, 한쪽에서 바꾸면 다른 쪽도 바뀐다.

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

### 단계 5. 폼 검증과 쓰기 (POST · PATCH)

**목표**: 검증을 통과한 값만 서버에 쓰고, 저장 후 목록이 새로 고쳐진다.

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

### 단계 6. 화면 전환 애니메이션 + 동작 줄이기

**목표**: 움직임 1개를 "왜 움직이나"와 함께 넣고, Reduce Motion이면 멈춘다.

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

### 단계 7. AI 협업 기록

**목표**: AI와 함께 만든 커밋마다 받아들임·고침·버림을 남긴다.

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

### 단계 8. 다크패턴 1개 설계

**목표**: 6가지 유형 중 1개를 일부러 설계해 "다크패턴 예시"로 표시하고, 정직한 버전과 비교해 무엇이 속이는지 설명한다.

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

### 단계 9. 테스트 · 빌드 · 태그

**목표**: 서버 없이 도는 테스트가 통과하고, 빌드가 성공한 커밋에 태그를 남긴다.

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

### 단계 10. 화면 4 · 5 확장

**목표**: 화면 5개가 이어지게 한다 (3개 이상 실제 동작은 이미 충족).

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

## 6. 바꾼 점 (2차 정리)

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
