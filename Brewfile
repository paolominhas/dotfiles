# Brewfile: everything this Mac installs. Run:  brew bundle --file ~/dotfiles/Brewfile
# Add a line here whenever you install something you want to keep.
# `brew bundle cleanup --file ~/dotfiles/Brewfile` lists anything installed that ISN'T here.

# ── Core ────────────────────────────────────────────────────────────────
brew "git"
brew "gh"                 # GitHub CLI: gh repo create, gh pr, gh auth
brew "stow"               # symlinks dotfiles into place

# ── Editor ──────────────────────────────────────────────────────────────
brew "neovim"
brew "tree-sitter-cli"    # nvim-treesitter needs it to build parsers

# ── C / C++  (clang, lldb and make come from Xcode Command Line Tools) ──
brew "cmake"
brew "ninja"              # fast build backend for CMake

# ── Python  (uv replaces conda, pip, venv and pyenv) ────────────────────
brew "uv"

# ── Web / JavaScript ────────────────────────────────────────────────────
brew "fnm"                # Node version manager; respects .nvmrc / .node-version per project
brew "pnpm"

# ── Data / SQL ──────────────────────────────────────────────────────────
brew "duckdb"             # analytical SQL on CSV/Parquet files; best way to learn SQL
brew "sqlite"
# brew "postgresql@17"    # uncomment when you need a real Postgres server

# ── Shell tools ─────────────────────────────────────────────────────────
brew "fzf"
brew "ripgrep"
brew "fd"
brew "bat"
brew "eza"
brew "zoxide"
brew "starship"
brew "jq"
brew "tlrc"
brew "lazygit"
brew "btop"               # see what's eating CPU / RAM

# ── Apps ────────────────────────────────────────────────────────────────
cask "ghostty"
# cask "raycast"         # installed from raycast.com; updates itself
cask "libreoffice"
cask "font-jetbrains-mono-nerd-font"

# ── App Store purchases (needs you signed in to the App Store first) ────
# brew "mas"
# mas "Logic Pro", id: 634148309
# mas "Final Cut Pro", id: 424389933
cask "selfcontrol"
