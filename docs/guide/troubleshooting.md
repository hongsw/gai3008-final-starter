# 막힐 때

> [가이드 목차](README.md) | [제출 체크리스트](submission-checklist.md)

| 증상 | 원인 | 해결 |
|---|---|---|
| 에뮬레이터에서 오류 상태만 뜸 | 에뮬레이터의 `localhost`는 에뮬레이터 자신 | 기본값 `10.0.2.2`가 쓰이는지 [`lib/config.dart`](../../lib/config.dart) 확인 |
| 실기기에서 연결 안 됨 | PC 주소를 모름, 다른 Wi-Fi, 방화벽 | 같은 Wi-Fi, PC IP 확인(macOS `ipconfig getifaddr en0`, Windows `ipconfig`), `--dart-define=API_BASE=http://<PC IP>:3000`, PC 방화벽에서 3000 허용 |
| 포트 3000이 이미 사용 중 | 다른 프로그램이 점유 | `npx json-server@0.17.4 --watch db.json --port 3300 --host 0.0.0.0` + `--dart-define=API_BASE=http://localhost:3300` |
| 웹에서 요청이 막힘 (CORS) | 다른 주소의 서버 | json-server 0.17.4 기본 설정을 그대로 (CORS 허용). 다른 서버를 쓰지 않기 |
| `npm i` 실패 | Node 미설치·구버전 | Node LTS 설치 후 다시 |
| 테스트 실패 | 모델을 바꾸고 가짜를 안 고침 | `test/fakes.dart`, `memory_place_repository.dart`의 데이터도 같이 |
| 저장했는데 목록이 그대로 | 저장 후 `load()`를 안 부름 | `save()` 끝에서 `load()` |
| 데모 모드에서 추가한 항목이 사라짐 | 메모리 목록이라 새로고침하면 처음으로 | 정상 동작. 진짜 저장은 json-server로 |

서버 주소 표와 실행 명령은 [가이드 목차의 "0. 시작 5단계"](README.md#0-시작-5단계-20분)에 있습니다.

---

ⓒ 2026 Baryon Labs · 연세대학교 GAI3008-01 교육자료
