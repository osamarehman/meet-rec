#!/bin/bash
# Remove meet-rec. Recordings and settings stay. A running recording is stopped and saved.
systemctl --user stop meet-rec 2>/dev/null
rm -f "$HOME/.local/bin/meet-rec" "$HOME/.local/bin/meet-rec-transcribe"
echo "Removed. Recordings and ~/.config/meet-rec.conf were kept."
