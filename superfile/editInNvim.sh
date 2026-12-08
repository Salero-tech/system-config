#!/bin/sh
if [ -n "$NVIM_SOCK" ] && [ -S "$NVIM_SOCK" ]; then
 nvim --server "$NVIM_SOCK" --remote "$@" 2>/dev/null && exit 0
fi
exec nvim "$@"
