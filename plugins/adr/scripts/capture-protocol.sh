#!/bin/sh
# 포착 프로토콜 주입 (SessionStart) — ADR 캡처 기준을 세션 컨텍스트에 상주시킨다.
# 정적 JSON literal이라 jq 불필요. hooks.json에서 매처를 비워 두면 startup/resume/clear/compact
# 모두에서 재주입되어, 컨텍스트 압축(compact)으로 지시가 날아가도 되살아난다.
# 어떤 경우든 컨텍스트만 더할 뿐 세션을 막지 않는다.
cat <<'EOF'
{
  "hookSpecificOutput": {
    "hookEventName": "SessionStart",
    "additionalContext": "[ADR 포착 프로토콜] 이 레포는 docs/decisions/<name>.md 규약의 Agent 기반 ADR 관리를 사용한다. 구현·논의 중 아래 5기준을 자가점검하고, 하나라도 해당하면 멈추고 `/adr:decision` 으로 결정 기록을 사용자에게 먼저 제안하라(초안은 에이전트가, 합의는 사람이; 전부 아니면 기록하지 않는다 — 코드가 곧 기록): (1) 숨은 이유: 코드만 보고 왜 이렇게 했는지 알 수 없다 (2) 대안 존재: 다르게 짤 수도 있었다 (3) 번복: 기존 동작/결정을 바꾼다 (4) 파급: 다른 도메인·공용 계약·상대 작업에 영향 (5) 되돌림 유혹: 나중에 누가 버그인 줄 알고 지울 만하다. 또한 기존 동작/구조를 수정·삭제하기 전에는 docs/decisions/ 를 grep해 근거를 먼저 확인하라."
  }
}
EOF
exit 0
