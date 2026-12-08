#!/bin/sh
# Session picker for prefix+C s (runs inside a display-popup, see keybindsConf.conf).
# Lists session name + folder the session was started in.

T=$(printf '\t')

# "<name>\t<padded name + folder>", fzf shows field 2 and returns field 1
tmux list-sessions -F "#{session_name}$T#{session_path}" |
  awk -F "$T" -v home="$HOME" '{
    path = $2
    if (index(path, home) == 1) path = "~" substr(path, length(home) + 1)
    printf "%s\t%-20s %s\n", $1, $1, path
  }' |
  fzf --reverse --prompt='session> ' \
      --delimiter="$T" --with-nth=2 |
  cut -f1 |
  xargs -r tmux switch-client -t
