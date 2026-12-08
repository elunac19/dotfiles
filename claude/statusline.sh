#!/usr/bin/env bash
# Claude Code status line, Catppuccin Mocha colors.
# Reads the JSON Claude Code sends on stdin. No network calls, no tokens.

# Colors (R;G;B)
MAUVE='203;166;247' PINK='243;139;168' BLUE='137;180;250' GREEN='166;227;161'
YELLOW='249;226;175' PEACH='250;179;135' RED='243;139;168' TEXT='205;214;244'
GRAY='108;112;134'

paint() { printf '\033[38;2;%sm%s\033[0m' "$1" "$2"; }
SEP=" $(paint "$GRAY" '│') "

IFS=$'\037' read -r model effort dir ctx cost five five_at week week_at used size < <(
  jq -r '[
    .model.display_name, .effort.level, (.workspace.current_dir // .cwd),
    ((.context_window.used_percentage | numbers | floor) // null),
    .cost.total_cost_usd,
    ((.rate_limits.five_hour.used_percentage | numbers | floor) // null),
    .rate_limits.five_hour.resets_at,
    ((.rate_limits.seven_day.used_percentage | numbers | floor) // null),
    .rate_limits.seven_day.resets_at,
    (.context_window | (.current_usage | objects
        | .input_tokens + .cache_creation_input_tokens + .cache_read_input_tokens)
      // .total_input_tokens // null),
    .context_window.context_window_size
  ] | map(. // "" | tostring | gsub("[[:cntrl:]]"; "")) | join("\u001f")'
)

# green below 50, yellow below 75, peach below 90, then red
level() {
  if   (( $1 >= 90 )); then echo "$RED"
  elif (( $1 >= 75 )); then echo "$PEACH"
  elif (( $1 >= 50 )); then echo "$YELLOW"
  else echo "$GREEN"; fi
}

# time left until an epoch timestamp: 3d4h, 2h10m or 12m
left() {
  local s=$(( ${1%.*} - $(date +%s) ))
  (( s < 0 )) && s=0
  if   (( s >= 86400 )); then echo "$(( s / 86400 ))d$(( s % 86400 / 3600 ))h"
  elif (( s >= 3600 ));  then echo "$(( s / 3600 ))h$(( s % 3600 / 60 ))m"
  else echo "$(( s / 60 ))m"; fi
}

# token count: 842, 84k or 1.0M
tokens() {
  if   (( $1 >= 1000000 )); then echo "$(( $1 / 1000000 )).$(( $1 % 1000000 / 100000 ))M"
  elif (( $1 >= 1000 ));    then echo "$(( $1 / 1000 ))k"
  else echo "$1"; fi
}

# limit <label> <percent> <reset epoch>
limit() {
  local filled=$(( $2 / 10 )) bar="" empty="" i
  (( filled > 10 )) && filled=10
  for (( i = 0; i < 10; i++ )); do
    if (( i < filled )); then bar+='█'; else empty+='░'; fi
  done
  paint "$TEXT" "$1 "; paint "$(level "$2")" "$bar"; paint "$GRAY" "$empty"
  paint "$(level "$2")" " $2%"
  [[ $3 ]] && paint "$GRAY" " resets in $(left "$3")"
}

line="$(paint "$MAUVE" "${model:-Claude}")"
[[ $effort ]] && line+=" $(paint "$GRAY" "$effort")"

if [[ $dir ]]; then
  line+="$SEP$(paint "$PINK" "${dir##*/}")"
  if branch=$(git -C "$dir" --no-optional-locks branch --show-current 2>/dev/null) && [[ $branch ]]; then
    line+=" $(paint "$BLUE" "$branch")"
    changes=$(git -C "$dir" --no-optional-locks status --porcelain 2>/dev/null | wc -l)
    (( changes > 0 )) && line+=" $(paint "$YELLOW" "!$(( changes ))")"
  fi
fi

[[ $ctx ]]  && line+="$SEP$(paint "$TEXT" 'context ')$(paint "$(level "$ctx")" "$ctx%")"
[[ $ctx && $used && $size ]] && line+=" $(paint "$GRAY" "$(tokens "$used")/$(tokens "$size") tokens")"
[[ $cost ]] && line+="$SEP$(paint "$GRAY" "\$$(LC_ALL=C printf '%.2f' "$cost")")"
printf '%s' "$line"

limits=""
[[ $five ]] && limits="$(limit '5h  ' "$five" "$five_at")"
[[ $week ]] && limits+="${limits:+$SEP}$(limit 'week' "$week" "$week_at")"
[[ $limits ]] && printf '\n%s' "$limits"
exit 0
