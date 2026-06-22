#!/usr/bin/env bash
# 준수 가드 (advisory · 비차단) — F3 소프트 시작.
# 결정 앵커(`// 결정: … — docs/decisions/….md`)가 지워지는 편집을 감지해,
# 되돌리기 전 근거 확인을 상기시킨다. 차단하지 않고 컨텍스트만 주입한다.
# jq 없거나 어떤 오류든 조용히 통과(exit 0) — 워크플로를 절대 막지 않는다.

command -v jq >/dev/null 2>&1 || exit 0
input="$(cat)" || exit 0

file="$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty' 2>/dev/null)" || exit 0
old="$(printf '%s' "$input" | jq -r '.tool_input.old_string // empty' 2>/dev/null)" || exit 0

# 결정 파일 자체 편집은 가드 대상이 아님 (상대·절대경로 모두)
case "$file" in
  docs/decisions/*|*/docs/decisions/*) exit 0 ;;
esac

# Edit가 제거하는 텍스트(old_string)에 결정 앵커가 들어 있으면 → 근거 확인 상기
if [ -n "$old" ] && printf '%s' "$old" | grep -q '결정:'; then
  ref="$(printf '%s' "$old" | grep -oE 'docs/decisions/[A-Za-z0-9._/-]*\.md' | head -n1)"
  msg="⚠ 결정 앵커가 포함된 코드를 수정/삭제하려 합니다."
  if [ -n "$ref" ]; then
    msg="$msg 되돌리기 전 ${ref} 의 근거를 먼저 확인하고, 유효하면 supersede 없이 되돌리지 마세요."
  fi
  jq -cn --arg m "$msg" '{hookSpecificOutput:{hookEventName:"PreToolUse",additionalContext:$m}}' 2>/dev/null || exit 0
fi

exit 0
