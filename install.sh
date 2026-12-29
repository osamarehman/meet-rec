#!/bin/bash
# Install meet-rec for the current user. No root needed.
set -e
cd "$(dirname "$0")"
for c in ffmpeg ffprobe pactl systemd-run curl python3; do
  command -v "$c" >/dev/null || { echo "Missing command: $c" >&2; exit 1; }
done
install -D -m 755 meet-rec "$HOME/.local/bin/meet-rec"
install -D -m 755 meet-rec-transcribe "$HOME/.local/bin/meet-rec-transcribe"
CONF="${XDG_CONFIG_HOME:-$HOME/.config}/meet-rec.conf"
[ -e "$CONF" ] || install -D -m 600 meet-rec.conf.example "$CONF"
echo "Installed. Settings: $CONF"
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) echo "Add ~/.local/bin to your PATH." ;; esac
