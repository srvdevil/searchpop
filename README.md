# SearchPop

[![Release](https://img.shields.io/github/v/release/srvdevil/searchpop?style=flat-square)](https://github.com/srvdevil/searchpop/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg?style=flat-square)](LICENSE)

**Mac-style quick search for Linux.** Press <kbd>Super</kbd>+<kbd>Space</kbd>, start typing, and open apps, files and folders without touching the mouse.

![SearchPop](docs/screenshot.png)

- **Apps, recent files and folders** show up as you type (fuzzy matching, so `lbw` finds LibreOffice Writer).
- **Search every file in your home folder:** type a name and press <kbd>Enter</kbd>.
- **Quick maths:** type `12*7+3`, press <kbd>Enter</kbd> and get `= 87`. Press <kbd>Enter</kbd> again to copy the answer.
- **Web search** for anything else.
- **Fast and light.** Opens in about half a second, uses no memory when closed.
- **Toggle:** press <kbd>Super</kbd>+<kbd>Space</kbd> again (or <kbd>Esc</kbd>) to close.

Made to go with [PastePop](https://github.com/srvdevil/pastepop), the Win+V clipboard history.

## Requirements

- An **X11** session. Wayland is not supported yet.
- `python3` with GObject bindings, `rofi`, `xclip`, `xdg-open`, `notify-send`. `plocate` is recommended for instant file search; without it SearchPop scans your home folder instead. The installer adds them for you on apt, dnf and pacman systems.
- The <kbd>Super</kbd>+<kbd>Space</kbd> shortcut is set up automatically on **Cinnamon** (Linux Mint), **GNOME**, **XFCE** and **MATE**. On other desktops, add a custom shortcut that runs `searchpop`.

> **Heads-up:** IBus and GNOME often use <kbd>Super</kbd>+<kbd>Space</kbd> to switch keyboard layouts. The installer moves that to <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>Space</kbd> and tells you when it does. Uninstalling puts it back.

## Install

### Debian, Ubuntu, Linux Mint (.deb)

Download `searchpop_<version>_all.deb` from the [Releases](../../releases) page, then:

```bash
sudo apt install ./searchpop_1.0.1_all.deb
```

Log out and back in. The shortcut is set up the first time you log in.

### Any distro (per user, from source)

```bash
git clone https://github.com/srvdevil/searchpop.git
cd searchpop
./install.sh
```

## Usage

| Key | Action |
| --- | --- |
| <kbd>Super</kbd>+<kbd>Space</kbd> | Open or close SearchPop |
| Type | Filter apps, recent files and folders |
| <kbd>Enter</kbd> on a result | Open it |
| <kbd>Enter</kbd> on typed text | Search all files, calculate, or search the web |
| <kbd>Esc</kbd> | Close |

The web search uses DuckDuckGo. To use another engine, set `SEARCHPOP_WEB_URL` in your session, for example `SEARCHPOP_WEB_URL="https://www.google.com/search?q="`.

## Uninstall

```bash
./uninstall.sh
```

For the .deb: `searchpop-shortcut remove`, then `sudo apt remove searchpop`.

## How it works

`searchpop` opens [rofi](https://github.com/davatorium/rofi) with a custom script mode, `searchpop-mode`, written in Python. It lists installed apps (from their `.desktop` files), your recently used files and your home folders. Typed text that matches nothing is passed back to the script, which looks it up with `plocate`, evaluates it as safe arithmetic (numbers and operators only, never code), and offers a web search.

## Part of the Linux Pop Suite

Lightweight, privacy-first Linux productivity apps inspired by macOS and Windows:

- **[SharePop](https://github.com/srvdevil/sharepop)** — Quick Share for Linux (Android ↔ Linux file, link & text sharing)
- **[PreviewPop](https://github.com/srvdevil/previewpop)** — macOS Quick Look-style Spacebar file preview for Linux
- **[PastePop](https://github.com/srvdevil/pastepop)** — `Win+V` clipboard history popup for Linux
- **SearchPop** — Mac-style `Super+Space` quick search for Linux
- **[CursorPop](https://github.com/srvdevil/cursorpop)** — macOS-style Shake Mouse Pointer to Locate for Linux (X11)

## License

MIT
