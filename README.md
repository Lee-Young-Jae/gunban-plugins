# gunban — Claude Code 플러그인 마켓플레이스

Gunban 팀의 Claude Code 플러그인 모음. Agent 기반 개발 워크플로를 패키징해 **어느 레포에든 install 한 줄로** 도입한다.

## 플러그인

| 플러그인 | 설명 |
|---|---|
| **adr** | Agent 기반 ADR 관리 — 결정 박제 스킬(`/adr:decision`) + 포착(SessionStart)·준수(PreToolUse) 훅. `docs/decisions/<name>.md` 단일 네임스페이스 규약. → [상세](./plugins/adr/README.md) |

## 설치

어느 레포에서든:

```text
/plugin marketplace add Lee-Young-Jae/gunban-plugins
/plugin install adr@gunban
/reload-plugins
```

또는 레포 `.claude/settings.json`에 커밋하면 팀원은 폴더 신뢰 시 자동 설치:

```json
{
  "extraKnownMarketplaces": {
    "gunban": { "source": { "source": "github", "repo": "Lee-Young-Jae/gunban-plugins" } }
  },
  "enabledPlugins": { "adr@gunban": true }
}
```

## 개선·배포

플러그인을 고치고 이 레포에 **push** → 사용 레포에서 `/plugin`(Marketplaces 탭)으로 `gunban`을 **업데이트** → `/reload-plugins`로 반영. 포착(SessionStart) 변경은 새 세션/`/clear`에서 재주입된다. 버전을 고정하려면 `plugins/adr/.claude-plugin/plugin.json`의 `version`을 bump.

## 의존성

- 준수 가드 훅은 `jq` 사용(없으면 조용히 통과 — 비차단). 포착 훅은 의존성 없음.
