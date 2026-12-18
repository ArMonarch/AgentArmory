#!/usr/bin/env bash
# PreToolUse hook for the Bash tool: deny shell commands that write files, so the
# Write and Edit tools are used instead. Pure bash, no jq, works on bash 3.2.
LC_ALL=C
input=$(cat)

# Pull the raw JSON string of .tool_input.command out of the hook input. Quotes
# inside JSON strings are always escaped, so these keys cannot match inside a value.
tool_input_key='"tool_input"[[:space:]]*:(.*)$'
command_key='"command"[[:space:]]*:[[:space:]]*"(.*)$'
[[ $input =~ $tool_input_key ]] || exit 0
[[ ${BASH_REMATCH[1]} =~ $command_key ]] || exit 0
rest=${BASH_REMATCH[1]}

# Decode the JSON string, one run of plain characters at a time, up to its closing quote.
command=
while :; do
  chunk=${rest%%[\\\"]*}
  command+=$chunk
  rest=${rest:${#chunk}}
  [[ ${rest:0:1} == \\ ]] || break
  escape=${rest:1:1}
  rest=${rest:2}
  case $escape in
    n) command+=$'\n' ;;
    t) command+=$'\t' ;;
    r) command+=$'\r' ;;
    b) command+=$'\b' ;;
    f) command+=$'\f' ;;
    u)
      hex=${rest:0:4}
      rest=${rest:4}
      char='?'
      if [[ $hex == 00[0-7][0-9a-fA-F] && $hex != 0000 ]]; then
        printf -v char "\\x${hex:2}"
      fi
      command+=$char
      ;;
    *) command+=$escape ;;
  esac
done

# Remove every span between a pair of the given quote character. Result in $stripped.
strip_quoted() {
  local text=$1 quote=$2 after
  stripped=
  while [[ $text == *"$quote"*"$quote"* ]]; do
    stripped+=${text%%"$quote"*}
    after=${text#*"$quote"}
    text=${after#*"$quote"}
  done
  stripped+=$text
}

# Remove every match of a regex whose first and last groups capture the text around the match.
strip_matches() {
  local text=$1 regex=$2
  while [[ $text =~ $regex ]]; do
    text=${BASH_REMATCH[1]}${BASH_REMATCH[2]}
  done
  stripped=$text
}

# Quoted text and harmless redirects (to /dev/null, or between descriptors) are not file writes.
strip_quoted "$command" "'"
strip_quoted "$stripped" '"'
strip_matches "$stripped" '^(.*[^0-9>])?[0-9]*>+ */dev/null(.*)$'
strip_matches "$stripped" '^(.*[^0-9])?[0-9]*>&[0-9]+(.*)$'
unquoted=$stripped

deny() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"%s"}}\n' "$1"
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
