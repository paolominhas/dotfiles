# Runs once per login shell. Puts Homebrew on PATH (Apple Silicon location).
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi


# Added by Antigravity CLI installer
export PATH="/Users/paolo/.local/bin:$PATH"
