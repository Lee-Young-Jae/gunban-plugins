# adr — Agent 기반 ADR 관리 플러그인

의사결정의 *why*를 `docs/decisions/<name>.md` 규약으로 박제하고 그 준수를 돕는 Claude Code 플러그인. **메커니즘**(스킬·훅·템플릿)은 여기에, **데이터**(결정 파일)는 각 레포에. 규약만이 둘을 잇는 인터페이스라 어느 레포에 설치해도 동일하게 동작한다.

## 담긴 것

- **`/adr:decision` 스킬** — 결정 포착 → 초안·태깅 → supersede → 인덱스 재생성. 사람은 합의만.
- **준수 가드 훅** (PreToolUse on `Edit`|`Write`) — 결정 앵커(`// 결정: … — docs/decisions/….md`)가 지워지는 편집을 감지해 근거 확인을 상기. **소프트·비차단**.
- **포착 프로토콜 훅** (SessionStart) — 5기준 자가점검 + "되돌리기 전 grep" 지시를 세션 컨텍스트에 상주(compact에도 재주입) → 결정 순간에 에이전트가 능동 제안. jq 불필요.
- **템플릿** — `구조`(맥락·대안·결과) / `동작`(한 줄).

## 규약

- **위치**: 루트 `docs/decisions/<name>.md` (flat, 도메인 폴더 없음)
- **앵커**: 코드에 `// 결정: <요지> — docs/decisions/<name>.md`
- **스키마**: frontmatter(`status`·`type:구조|동작`·`scope:web|app|shared`·`tags`·`date`·`supersedes`/`superseded-by`) + 본문
- **불변**: 머지된 결정 본문은 고치지 않는다. 번복 = 새 파일 + 옛 파일 상태 2줄 갱신.

## 설치 (로컬 마켓플레이스)

레포 루트(= `.claude-plugin/marketplace.json` 위치)에서:

```text
/plugin marketplace add ./
/plugin install adr@gunban
```

> `.` 단독은 거부됨 — 반드시 `./` 접두사. 절대경로도 가능.

또는 루트 `.claude/settings.json`의 `extraKnownMarketplaces.gunban.source = {"source":"directory","path":"./"}`를 커밋하면 팀원은 폴더 신뢰 시 자동 로드된다. 세션 중 수정했다면 `/reload-plugins`.

## 의존성

- 준수 가드 훅은 `jq`를 사용한다 (없으면 조용히 통과 — 비차단).
