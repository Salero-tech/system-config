#!/bin/sh
# Lookup of all key bindings (prefix+?, runs inside a display-popup, see popups.conf).
# Everything is read live from `tmux list-keys`, nothing is hardcoded:
#   - prefix table      -> "prefix <key>"
#   - root table        -> "<key>"            (no prefix needed)
#   - copy mode table   -> "copy <key>"       (vi or emacs, from mode-keys)
#   - other tables      -> "<key that switches into the table> <key>", e.g. "prefix C r"
# Description = the binding's note (-N) if it has one, else its command.
# Mouse/wheel events are skipped. Enter or Esc closes.

T=$(printf '\t')
copy_table="copy-mode$([ "$(tmux show -gv mode-keys)" = vi ] && echo -vi)"

tmux list-keys -F "#{key_table}$T#{key_string}$T#{key_note}$T#{key_command}" |
  awk -F "$T" -v copy="$copy_table" '
    $2 ~ /^(Mouse|Wheel|SecondClick|DoubleClick|TripleClick)/ { next }
    {
      n++; tbl[n] = $1; key[n] = $2
      desc[n] = ($3 != "") ? $3 : $4
      # remember which key enters a custom table: "switch-client -T <table>"
      if (($1 == "prefix" || $1 == "root") && match($4, /^switch-client -T [^ ;]+$/)) {
        t = substr($4, 18)
        if (t != "root" && t != "prefix") enter[t] = ($1 == "prefix" ? "prefix " : "") $2
      }
    }
    END {
      # order: prefix, custom tables, root, copy mode
      for (pass = 1; pass <= 4; pass++)
        for (i = 1; i <= n; i++) {
          t = tbl[i]
          if      (pass == 1 && t == "prefix")   label = "prefix " key[i]
          else if (pass == 2 && t in enter)      label = enter[t] " " key[i]
          else if (pass == 3 && t == "root")     label = key[i]
          else if (pass == 4 && t == copy)       label = "copy " key[i]
          else continue
          printf "%-18s %s\n", label, desc[i]
        }
    }' |
  fzf --reverse --prompt='keys> ' --header='Enter/Esc: close' >/dev/null
