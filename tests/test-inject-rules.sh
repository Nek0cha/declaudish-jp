#!/usr/bin/env bash
# inject-rules.sh のテスト。実行: bash tests/test-inject-rules.sh
cd "$(dirname "$0")/.." || exit 1
export CLAUDE_PLUGIN_ROOT=$PWD
fail=0
ng() { echo "NG: $1"; fail=1; }

for event in SessionStart SubagentStart; do
  out=$(bash hooks/inject-rules.sh "$event")
  [ "$(printf '%s' "$out" | jq -r '.hookSpecificOutput.hookEventName')" = "$event" ] || ng "$event: hookEventName"
  ctx=$(printf '%s' "$out" | jq -r '.hookSpecificOutput.additionalContext' | tr -d '\r')
  [ "$ctx" = "$(cat rules/core.md)" ] || ng "$event: ルールの内容が一致しない"
done

[ "$fail" = 0 ] && echo OK
exit "$fail"
