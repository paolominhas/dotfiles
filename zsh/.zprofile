# Runs once per login shell. Puts Homebrew on PATH (Apple Silicon location).
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
