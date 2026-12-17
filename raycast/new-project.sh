#!/bin/zsh

# Raycast Script Command: open Ghostty in ~/code ready to type `new ...`

# @raycast.schemaVersion 1
# @raycast.title Open Code Folder in Ghostty
# @raycast.mode silent
# @raycast.icon 💻
# @raycast.packageName Files

open -a Ghostty "$HOME/code"
