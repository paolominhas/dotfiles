#!/bin/zsh

# Raycast Script Command. In Raycast: Settings → Extensions → Script Commands → Add Directory
# → choose ~/dotfiles/raycast. Then type "Sort Downloads" (or give it a hotkey).

# @raycast.schemaVersion 1
# @raycast.title Sort Downloads
# @raycast.mode compact
# @raycast.icon 📂
# @raycast.packageName Files

"$HOME/.local/bin/sort-downloads" | tail -1
