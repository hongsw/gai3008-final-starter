# 단계 8. 다크패턴 1개 설계

> [← 단계 7](./07-ai-collaboration.md) | [가이드 목차](./README.md) | [단계 9 →](./09-test-build-tag.md)
>
> 이 단계 프롬프트: [../prompts/step08.md](../prompts/step08.md)
>
> 더 공부하기: [다크패턴과 윤리](../learn/dark-patterns-ethics.md) · [UX 휴리스틱](../learn/ux-heuristics.md)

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
- [ ] 제출 README 5장([제출용 README 틀](submission-checklist.md))에 "무엇이 사용자를 속이는지" 두세 문장

**흔한 실수**: 다크패턴만 만들고 비교·설명을 빼기, 또는 2개 이상 넣기. 딱 1개, 표시, 비교, 설명이 한 세트입니다.

## 강의자료 다시 보기 (연관 주제)

- [기말 가이드 v2.3 p.2](../learn/lectures/W15-final-guide-v2.3.pdf#page=2) — 다크패턴 6유형 중 1개를 "다크패턴 예시"로 표시하고 정직한 버전과 나란히 비교
- [6주 강의자료 p.46](../learn/lectures/W06-design-guide-ai-code.pdf#page=46) — 닐슨 사용성 10원칙: 다크패턴이 어기는 원칙을 이름으로 말할 때

전체 목록: [주차별 강의자료](../learn/lectures/README.md)

이 단계 프롬프트 4종(기획 · 구현 · 검증 · 리뷰) → [docs/prompts/step08.md](../prompts/step08.md)

---

[← 단계 7](./07-ai-collaboration.md) | [가이드 목차](./README.md) | [단계 9 →](./09-test-build-tag.md)

---

ⓒ 2026 Baryon Labs · 연세대학교 GAI3008-01 교육자료
