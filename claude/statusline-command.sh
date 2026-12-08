#!/usr/bin/env bash
# Status line: model | context | 5h limit | 7d limit | pwd | git branch | lines changed
# Uses Nerd Font glyphs and only the 16 ANSI colors, so it follows the terminal theme.
input=$(cat)
IFS=$'\t' read -r cwd p5 r5 p7 r7 model ctx la lr < <(echo "$input" | jq -r '[
  (.workspace.current_dir // .cwd // ""),
  (.rate_limits.five_hour.used_percentage // "-"),
  (.rate_limits.five_hour.resets_at // "-"),
  (.rate_limits.seven_day.used_percentage // "-"),
  (.rate_limits.seven_day.resets_at // "-"),
  (.model.display_name // "-"),
  (.context_window.used_percentage // "-"),
  (.cost.total_lines_added // 0),
  (.cost.total_lines_removed // 0)] | @tsv')
now=$(date +%s)

# Colors (ANSI palette -> taken from the terminal theme)
R=$'\033[0m'; B=$'\033[1m'; D=$'\033[90m'
GREEN=$'\033[32m'; YELLOW=$'\033[33m'; RED=$'\033[31m'
BLUE=$'\033[34m'; MAGENTA=$'\033[35m'; CYAN=$'\033[36m'
FG=$'\033[1;39m'   # bold default foreground

# Nerd Font glyphs (UTF-8 bytes, locale independent)
I_CLOCK=$'\xef\x80\x97'     # nf-fa-clock
I_CAL=$'\xef\x81\xb3'       # nf-fa-calendar
I_FOLDER=$'\xef\x81\xbc'    # nf-fa-folder_open
I_BRANCH=$'\xee\x9c\xa5'    # nf-dev-git_branch
I_HOURGLASS=$'\xef\x89\x92' # nf-fa-hourglass_half
I_ROBOT=$'\xf3\xb0\x9a\xa9' # nf-md-robot
I_CPU=$'\xef\x92\xbc'       # nf-oct-cpu
I_DIFF=$'\xef\x93\x92'      # nf-oct-diff

# segment ICON_COLOR ICON LABEL PCT RESETS_AT
seg() {
  local ic=$1 icon=$2 label=$3 pct=$4 reset=$5
  [ "$pct" = "-" ] && return
  local n=${pct%.*}; [ -z "$n" ] && n=0
  local c=$GREEN
  [ "$n" -ge 50 ] && c=$YELLOW
  [ "$n" -ge 80 ] && c=$RED
  local filled=$(( (n * 8 + 50) / 100 )); [ $filled -gt 8 ] && filled=8
  local bar="" i
  for ((i=0;i<8;i++)); do [ $i -lt $filled ] && bar+="▰" || bar+="▱"; done
  local left=""
  if [ "$reset" != "-" ]; then
    local s=$(( ${reset%.*} - now )) t; [ $s -lt 0 ] && s=0
    if [ $s -ge 86400 ]; then t="$((s/86400))d$((s%86400/3600))h"
    elif [ $s -ge 3600 ]; then t="$((s/3600))h$((s%3600/60))m"
    else t="$((s/60))m"; fi
    left=" ${D}${I_HOURGLASS}${R} ${FG}${t}${R}"
  fi
  printf '%s%s %s%s %s%s%s %s%s%%%s%s' "$ic" "$icon" "$label" "$R" "$c" "$bar" "$R" "$B$c" "$n" "$R" "$left"
}

parts=()
[ "$model" != "-" ] && parts+=("${B}${I_ROBOT} ${model}${R}")
s=$(seg "$FG" "$I_CPU" "ctx" "$ctx" "-"); [ -n "$s" ] && parts+=("$s")
s=$(seg "$CYAN" "$I_CLOCK" "5h" "$p5" "$r5"); [ -n "$s" ] && parts+=("$s")
s=$(seg "$MAGENTA" "$I_CAL" "7d" "$p7" "$r7"); [ -n "$s" ] && parts+=("$s")
home="$HOME"
p="$cwd"
case "$p" in "$home"*) p="~${p#"$home"}";; esac
# prompt_pwd style: abbreviate intermediate dirs to one char
pp=$(echo "$p" | awk -F/ '{o="";for(i=1;i<=NF;i++){s=$i;if(i<NF&&i>1&&length(s)>1)s=substr(s,1,(substr(s,1,1)=="."?2:1));o=o (i>1?"/":"") s}print o}')
branch=$(git -C "$cwd" --no-optional-locks symbolic-ref --short HEAD 2>/dev/null)
parts+=("${BLUE}${I_FOLDER} ${B}${pp}${R}")
[ -n "$branch" ] && parts+=("${YELLOW}${I_BRANCH} ${branch}${R}")
[ "$la" != 0 ] || [ "$lr" != 0 ] && parts+=("${D}${I_DIFF}${R} ${GREEN}+${la}${R} ${RED}−${lr}${R}")
sep=" ${D}│${R} "
out=""
for x in "${parts[@]}"; do out+="${out:+$sep}$x"; done
printf '%s\n' "$out"
