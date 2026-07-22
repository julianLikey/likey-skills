# likey-skills — Julian LIKEY 스킬 모음

## 스킬 실행 규칙

1. **SKILL.md 먼저 읽기**: 스킬을 실행하기 전에 반드시 해당 스킬의 SKILL.md를 읽는다.
   - 경로: `skills/julian/{스킬명}/SKILL.md`
   - SKILL.md에 워크플로우, 인자, 데이터 소스, 제약사항이 모두 정의되어 있다.
2. **Admin API 직접 호출 시 레퍼런스 먼저**: 스킬 스크립트 없이 LIKEY Admin API를 직접 호출(curl/python)할 땐 `tpcint/biz-global-ops` repo의 `docs/likey-admin-api.md`를 먼저 확인한다.
3. **인증은 read-only 캐시 토큰만**: `~/.claude/.likey-tpc-oauth.json`의 `access_token`을 사용한다. 직접 재발급 스크립트를 실행하지 않는다(단일 로테이터 원칙, LaunchAgent가 전담).
4. **날짜/시간은 KST**: 모든 날짜와 시간은 KST(UTC+9) 기준.

## 스킬 목록

| 스킬 | 설명 | 실행 방식 |
|------|------|----------|
| `likey-onboard` | LIKEY 신규 크리에이터 온보딩 가이드 + 현황 분석 | `/likey-onboard` |
| `jp-creator-top-analysis` | JP 크리에이터 매출/메시지/신규팔로워/UTM 상위 분석 + 이상징후 드릴다운 + Slack 보고 | `/jp-creator-top-analysis [날짜]` (기본: 전날 기준). 매일 09:03 KST 자동실행(아래 자동화 참고) |

## 자동화

- `skills/julian/jp-creator-top-analysis/automation/` — 매일 자동실행 구성
  - `com.tpc.jp-creator-analysis.plist` — macOS launchd LaunchAgent (매일 09:03 KST 트리거)
  - `run-daily.sh` — 헤드리스 `claude -p`로 스킬 실행 후 결과를 Slack `#global-japan`에 전송
  - 로그: `~/Library/Logs/jp-creator-analysis.log` / `.err.log`
  - ⚠️ 이 자동화는 이 컴퓨터(Julian 맥)가 켜져 있고 로그인된 동안만 작동함. 세션과 무관하게 launchd에 상주.

## 환경

- **인증 파일**: `~/.claude/.likey-tpc-oauth.json` (LIKEY Admin API, read-only 사용)
- **Slack**: claude.ai Slack 커넥터(Julian 개인 계정 OAuth) 경유
