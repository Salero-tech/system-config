#!/usr/bin/env bash

# ===== CONFIG (edit this) =====
ADD_ITEMS=(
  ".envrc"
  ".direnv"
)
# ==============================

file=".gitignore"

git rev-parse --is-inside-work-tree >/dev/null 2>&1 || {
  echo "Error: not inside a git repo"
  exit 1
}

[ -f "$file" ] || {
  echo "Error: .gitignore not found"
  exit 1
}

for entry in "${ADD_ITEMS[@]}"; do
  if ! grep -qxF "$entry" "$file"; then
    echo "$entry" >> "$file"
    echo "added: $entry"
  else
    echo "exists: $entry"
  fi
done
