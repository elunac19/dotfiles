#!/usr/bin/env bash
# Claude Code Notification hook: a desktop notification that names the session.
# Receives JSON on stdin.

IFS=$'\037' read -r message dir session < <(
  jq -r '[.message, .cwd, .session_id]
    | map(. // "" | tostring | gsub("[[:cntrl:]]"; " ")) | join("\u001f")'
)

title="Claude: ${dir##*/}"
# Inside tmux, add session:window so you know where to go
if [[ $TMUX_PANE ]]; then
  title+=" (tmux $(tmux display-message -p -t "$TMUX_PANE" '#S:#I' 2>/dev/null))"
fi
message="${message:-Claude needs you}"

if [[ $(uname -s) == Darwin ]]; then
  osascript -e 'on run argv' \
    -e 'display notification (item 1 of argv) with title (item 2 of argv)' \
    -e 'end run' -- "$message" "$title"
elif command -v notify-send >/dev/null; then
  # Each session replaces its own earlier notification instead of piling up
  session="${session//[^A-Za-z0-9-]/}"
  id_file="${XDG_RUNTIME_DIR:-}/claude-notify-$session"
  if [[ $XDG_RUNTIME_DIR && $session ]]; then
    old=""
    [[ -r $id_file ]] && old=$(<"$id_file")
    notify-send -a "Claude Code" -p ${old:+-r "$old"} -- "$title" "$message" >"$id_file"
  else
    notify-send -a "Claude Code" -- "$title" "$message"
  fi
fi
exit 0
