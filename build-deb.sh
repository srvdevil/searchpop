#!/usr/bin/env bash
# Build build/searchpop_<version>_all.deb (needs dpkg-deb).
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
VERSION="$(bash src/searchpop --version | awk '{print $2}')"
ROOT="build/searchpop_${VERSION}_all"
rm -rf "$ROOT"
install -d "$ROOT/DEBIAN" "$ROOT/usr/bin" "$ROOT/etc/xdg/autostart" \
           "$ROOT/usr/share/applications" "$ROOT/usr/share/doc/searchpop"
install -m 755 src/searchpop src/searchpop-mode src/searchpop-shortcut "$ROOT/usr/bin/"
install -m 644 data/searchpop-setup.desktop "$ROOT/etc/xdg/autostart/searchpop-setup.desktop"
install -m 644 data/searchpop.desktop "$ROOT/usr/share/applications/searchpop.desktop"
install -m 644 LICENSE "$ROOT/usr/share/doc/searchpop/copyright"
install -m 644 README.md "$ROOT/usr/share/doc/searchpop/README.md"
cat > "$ROOT/DEBIAN/control" <<CTRL
Package: searchpop
Version: $VERSION
Section: utils
Priority: optional
Architecture: all
Depends: python3, python3-gi, gir1.2-glib-2.0, rofi, xclip, xdg-utils, libnotify-bin
Recommends: plocate, libgtk-3-bin
Installed-Size: $(du -sk "$ROOT/usr" | cut -f1)
Maintainer: SearchPop contributors <noreply@github.com>
Homepage: https://github.com/srvdevil/searchpop
Description: Mac-style quick search for Linux (Super+Space)
 Press Super+Space to find apps, recent files and folders as you type.
 Press Enter on anything else to search all your files, do quick maths,
 or search the web. Dark, rounded look; opens in about half a second.
CTRL
cat > "$ROOT/DEBIAN/postinst" <<'POST'
#!/bin/sh
set -e
echo "SearchPop installed. Log out and back in (or run 'searchpop-shortcut install'),"
echo "then press Super+Space."
POST
chmod 755 "$ROOT/DEBIAN/postinst"
dpkg-deb --root-owner-group --build "$ROOT" >/dev/null
echo "Built $ROOT.deb"
