# 앱 출시 — 실기기 설치 · 스토어 가이드라인 · 스토어 페이지

**이 주제가 템플릿 어디에 쓰이나.** 실제 스토어에 올리지는 않지만, 최종 제출에는 실기기 설치 사진 + 30초 데모 영상, 그리고 **가상 스토어 페이지 1장**(이름, 부제, 짧은 설명, 스크린샷 3장)이 들어갑니다([제출 체크리스트](../guide/submission-checklist.md)). 앱 이름 · 버전은 `pubspec.yaml`(`version: 1.0.0+1`)과 `android/` · `ios/` 폴더 설정에 있고, 웹 데모 빌드는 [단계 9](../guide/09-test-build-tag.md), 화면 완성과 스토어 페이지는 [단계 10. 화면 4 · 5 확장](../guide/10-screens-4-5.md)에서 다룹니다. 스토어 정책을 읽으면 다크패턴([단계 8](../guide/08-dark-pattern.md))이 실제 심사에서 왜 문제가 되는지도 보입니다.

| 자료 | 출처(기관·저자·연도) | 왜 읽나(한 줄) | 난이도 | 가이드 단계 |
|---|---|---|---|---|
| [Build and release an Android app](https://docs.flutter.dev/deployment/android) | Flutter 공식 문서(Google) | 앱 아이콘 · 이름 · 서명 · APK/App Bundle — 실기기 설치의 바탕 | 중급 | [10](../guide/10-screens-4-5.md) |
| [Build and release an iOS app](https://docs.flutter.dev/deployment/ios) | Flutter 공식 문서(Google) | Xcode 설정 · 번들 ID · TestFlight 흐름 | 중급 | [10](../guide/10-screens-4-5.md) |
| [Build and release a web app](https://docs.flutter.dev/deployment/web) | Flutter 공식 문서(Google) | 웹 빌드로 데모 링크 만들기 | 입문 | [09](../guide/09-test-build-tag.md) |
| [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/) | Apple Developer | 심사 기준 — 오해를 부르는 UI · 개인정보 조항 | 중급 | [08](../guide/08-dark-pattern.md), [10](../guide/10-screens-4-5.md) |
| [Creating your product page](https://developer.apple.com/app-store/product-page/) | Apple Developer | 이름 · 부제 · 설명 · 스크린샷 작성법 — 가상 스토어 페이지 틀 | 입문 | [10](../guide/10-screens-4-5.md) |
| [App privacy details](https://developer.apple.com/app-store/app-privacy-details/) | Apple Developer | 어떤 데이터를 모으는지 스토어에 밝히는 '개인정보 라벨' | 중급 | [10](../guide/10-screens-4-5.md) |
| [Developer Program Policy](https://play.google.com/about/developer-content-policy/) | Google Play | Play 정책 전체 — 기만적 행위 · 사용자 데이터 항목 | 중급 | [08](../guide/08-dark-pattern.md), [10](../guide/10-screens-4-5.md) |
| [메타데이터(앱 이름 · 설명 규칙)](https://support.google.com/googleplay/android-developer/answer/9898842?hl=ko) | Play Console 고객센터(Google) | 스토어 문구에서 하면 안 되는 표현(한국어) | 입문 | [10](../guide/10-screens-4-5.md) |
| [미리보기 애셋을 추가하여 앱 홍보하기](https://support.google.com/googleplay/android-developer/answer/9866151?hl=ko) | Play Console 고객센터(Google) | 아이콘 · 스크린샷 · 그래픽 이미지 규격(한국어) | 입문 | [10](../guide/10-screens-4-5.md) |
| [Google Play의 데이터 보안 섹션 정보 제공](https://support.google.com/googleplay/android-developer/answer/10787469?hl=ko) | Play Console 고객센터(Google) | 데이터 수집 · 공유를 밝히는 법(한국어) | 중급 | [10](../guide/10-screens-4-5.md) |

## 먼저 읽을 3개

1. [Creating your product page](https://developer.apple.com/app-store/product-page/) — 가상 스토어 페이지를 쓰기 전에
2. [미리보기 애셋을 추가하여 앱 홍보하기](https://support.google.com/googleplay/android-developer/answer/9866151?hl=ko) — 스크린샷 3장 고를 때
3. [Build and release an Android app](https://docs.flutter.dev/deployment/android) — 실기기 설치가 막힐 때

ⓒ 2026 Baryon Labs · 연세대학교 GAI3008-01 교육자료
