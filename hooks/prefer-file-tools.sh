#!/usr/bin/env bash
strip_filter='.tool_input.command // empty | gsub($sq + "[^" + $sq + "]*" + $sq; "") | gsub($dq + "[^" + $dq + "]*" + $dq; "") | gsub("[0-9]*>+ */dev/null"; "") | gsub("[0-9]*>&[0-9]+"; "")'
input=$(cat)
command=$(jq -r '.tool_input.command // empty' <<<"$input")
unquoted=$(jq -r --arg sq "'" --arg dq '"' "$strip_filter" <<<"$input")

deny() {
  jq -nc --arg reason "$1" '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $reason}}'
  exit 0
}

newline=$'\n'
start="(^|[${newline};&|(])[[:space:]]*"
in_place='(^|[[:space:]])(sed|perl)[[:space:]]+(-[A-Za-z]+[[:space:]]+)*(-[A-Za-z]*i|--in-place)'
redirect="${start}(cat|echo|printf|sed|awk|perl)[^|;&${newline}]*[>]"
tee="${start}tee[[:space:]]"
script="${start}(python3?|ruby|node)[[:space:]]"
script_write='([.]write[(]|write_text|write_bytes|writeFile|appendFile)'

if [[ $unquoted =~ $in_place ]]; then
  deny "Use the Edit tool to change files, not in-place sed or perl."
fi

if [[ $unquoted =~ $redirect || $unquoted =~ $tee ]]; then
  deny "Use the Write tool to create files and the Edit tool to change them, not a shell redirect or tee."
fi

if [[ $command =~ $script && $command =~ $script_write ]]; then
  deny "Use the Write tool to create files and the Edit tool to change them, not an inline script."
fi

exit 0
