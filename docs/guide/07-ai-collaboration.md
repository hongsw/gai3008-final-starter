# 단계 7. AI 협업 기록

> [← 단계 6](./06-animation-motion.md) | [가이드 목차](./README.md) | [단계 8 →](./08-dark-pattern.md)
>
> 이 단계 프롬프트: [../prompts/step07.md](../prompts/step07.md)
>
> 더 공부하기: [AI 협업 코딩](../learn/ai-pair-programming.md) · [Git과 버전 관리](../learn/git-versioning.md)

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

## 강의자료 다시 보기 (연관 주제)

- [7주 강의자료 p.35](../learn/lectures/W07-midterm-json-server.pdf#page=35) — prompt-log: 요청 · AI 결과 · 내 판단 · 이유 네 칸 한 줄
- [7주 강의자료 p.42](../learn/lectures/W07-midterm-json-server.pdf#page=42) — AI와의 협업 기록은 설계 근거(Design Rationale)다: 질문 · 선택지 · 기준
- [7주 강의자료 p.31](../learn/lectures/W07-midterm-json-server.pdf#page=31) — AI 가드레일 AGENTS.md

전체 목록: [주차별 강의자료](../learn/lectures/README.md)

이 단계 프롬프트 4종(기획 · 구현 · 검증 · 리뷰) → [docs/prompts/step07.md](../prompts/step07.md)

---

[← 단계 6](./06-animation-motion.md) | [가이드 목차](./README.md) | [단계 8 →](./08-dark-pattern.md)

---

ⓒ 2026 Baryon Labs · 연세대학교 GAI3008-01 교육자료
