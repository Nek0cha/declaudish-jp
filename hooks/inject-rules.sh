#!/usr/bin/env bash
# rules/core.md を hookSpecificOutput.additionalContext として返す。
# 引数: イベント名（SessionStart または SubagentStart）

root=${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}
root=${root//\\//}
ctx=$(cat "$root/rules/core.md") || exit 0

# JSON 文字列としてエスケープする
esc=${ctx//\\/\\\\}
esc=${esc//\"/\\\"}
esc=${esc//$'\t'/\\t}
esc=${esc//$'\r'/}
esc=${esc//$'\n'/\\n}

printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":"%s"}}\n' "$1" "$esc"
