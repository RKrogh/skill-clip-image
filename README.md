# clip-image

Grab images from your OS clipboard into Claude Code (or any terminal workflow).

Cross-platform: WSL, macOS, Linux (X11 and Wayland).

## Install

```bash
git clone https://github.com/robertkrogh/clip-image.git
cd clip-image
./install.sh
```

This symlinks `clip-image` into `~/.local/bin/` and the `/paste-image` skill into `~/.claude/commands/`.

## Usage

### In Claude Code

Type `/paste-image` to grab whatever image is on your clipboard into the conversation.

### Standalone

```bash
clip-image                    # saves to /tmp/clipboard-image.png
clip-image ~/screenshot.png   # saves to custom path
```

## Platform details

| Platform | Method | Dependencies |
|----------|--------|-------------|
| WSL | `powershell.exe` + System.Windows.Forms | None (built-in) |
| macOS | `pngpaste` or `osascript` fallback | None (pngpaste optional via brew) |
| Linux X11 | `xclip` | `sudo apt install xclip` |
| Linux Wayland | `wl-paste` | `sudo apt install wl-clipboard` |

## Uninstall

```bash
./uninstall.sh
```
