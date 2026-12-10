# 단계 5. 폼 검증과 쓰기 (POST · PATCH)

> [← 단계 4](./04-provider.md) | [가이드 목차](./README.md) | [단계 6 →](./06-animation-motion.md)
>
> 이 단계 프롬프트: [../prompts/step05.md](../prompts/step05.md)
>
> 더 공부하기: [폼과 입력 검증](../learn/forms-validation.md) · [REST와 json-server](../learn/rest-json-server.md)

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

## 강의자료 다시 보기 (연관 주제)

- [5주 위젯 치트시트 p.18](../learn/lectures/W05-widget-cheatsheet.pdf#page=18) — TextField와, 입력값 검사가 필요할 때 쓰는 Form · TextFormField의 차이
- [14주 기말 안내 p.5](../learn/lectures/W14-final-guide.pdf#page=5) — 메뉴 "json-server 쓰기 1종 (POST/PATCH)"
- [7주 강의자료 p.24 하단](../learn/lectures/W07-midterm-json-server.pdf#page=24) — json-server는 POST · PUT · DELETE도 받아 db.json에 실제로 저장한다

전체 목록: [주차별 강의자료](../learn/lectures/README.md)

이 단계 프롬프트 4종(기획 · 구현 · 검증 · 리뷰) → [docs/prompts/step05.md](../prompts/step05.md)

---

[← 단계 4](./04-provider.md) | [가이드 목차](./README.md) | [단계 6 →](./06-animation-motion.md)

---

ⓒ 2026 Baryon Labs · 연세대학교 GAI3008-01 교육자료
