#!/usr/bin/env bash
# SearchPop installer (per user, no root needed except to install missing packages).
# Usage: ./install.sh            install for the current user
#        ./install.sh --no-deps  skip the package check
set -euo pipefail

cd "$(dirname "$(readlink -f "$0")")"
BIN="${XDG_BIN_HOME:-$HOME/.local/bin}"

if [ "${XDG_SESSION_TYPE:-x11}" = "wayland" ]; then
  echo "Warning: you are on Wayland. SearchPop currently works on X11 sessions only." >&2
fi

if [ "${1:-}" != "--no-deps" ]; then
  missing=()
  for c in python3 rofi xclip xdg-open notify-send; do
    command -v "$c" >/dev/null 2>&1 || missing+=("$c")
  done
  python3 -c 'import gi; gi.require_version("Gio","2.0"); from gi.repository import Gio' \
    >/dev/null 2>&1 || missing+=("python3-gi")
  command -v plocate >/dev/null 2>&1 || command -v locate >/dev/null 2>&1 || missing+=("plocate")
  if [ ${#missing[@]} -gt 0 ]; then
    echo "Missing: ${missing[*]}"
    if command -v apt-get >/dev/null; then
      echo "Installing with apt (your password may be asked)..."
      sudo apt-get install -y python3 python3-gi gir1.2-glib-2.0 rofi xclip xdg-utils libnotify-bin plocate libgtk-3-bin
    elif command -v dnf >/dev/null; then
      sudo dnf install -y python3 python3-gobject rofi xclip xdg-utils libnotify plocate gtk3
    elif command -v pacman >/dev/null; then
      sudo pacman -S --needed python python-gobject rofi xclip xdg-utils libnotify plocate gtk3
    else
      echo "Please install these packages yourself, then run this script again." >&2
      exit 1
    fi
  fi
fi

mkdir -p "$BIN"
install -m 755 src/searchpop src/searchpop-mode src/searchpop-shortcut "$BIN/"
PATH="$BIN:$PATH" "$BIN/searchpop-shortcut" install
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/searchpop"
touch "${XDG_CONFIG_HOME:-$HOME/.config}/searchpop/shortcut-done"

echo
echo "SearchPop is installed. Press Super+Space (the Windows key + Space) to search."
