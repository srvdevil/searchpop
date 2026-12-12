#!/usr/bin/env bash
# Remove SearchPop for the current user.
set -u
BIN="${XDG_BIN_HOME:-$HOME/.local/bin}"
if [ -x "$BIN/searchpop-shortcut" ]; then "$BIN/searchpop-shortcut" remove
elif command -v searchpop-shortcut >/dev/null; then searchpop-shortcut remove; fi
rm -f "$BIN/searchpop" "$BIN/searchpop-mode" "$BIN/searchpop-shortcut"
rm -rf "${XDG_CONFIG_HOME:-$HOME/.config}/searchpop"
echo "SearchPop removed."
