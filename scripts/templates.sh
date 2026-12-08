#!/usr/bin/env bash


dir="$HOME/configuration/templates/"

template=$(ls "$dir" | fzf)

[ -z "$template" ] && exit 0

# remove prefix before first _
if [[ "$template" == *"_"* ]]; then
  new_name="${template#*_}"
else
  new_name="$template"
fi

source="$dir/$template"
target="./$new_name"

# overwrite prompt
if [ -e "$target" ]; then
  read -p "File exists. Overwrite? (y/N): " ans
  case "$ans" in
    y|Y) ;;
    *) echo "Cancelled"; exit 0 ;;
  esac
fi

cp -aL "$source" "$target"
