#!/bin/zsh
# install.sh: set up this Mac from scratch. Safe to re-run: every step skips what's already done.
#
#   git clone https://github.com/<you>/dotfiles ~/dotfiles && ~/dotfiles/install.sh
#
# Steps:  1 Xcode tools  2 Homebrew  3 Brewfile  4 link configs  5 git identity + SSH key
#         6 folders  7 Node + Python  8 Python envs  9 Downloads sorter  10 macOS settings

set -e
DOTFILES="${0:A:h}"
STOW_PACKAGES=(zsh git ghostty starship nvim bin)

say()  { print -P "\n%F{blue}==>%f %B$*%b"; }
ok()   { print -P "    %F{green}✓%f $*"; }
ask()  { local r; read "r?    $1 [y/N] "; [[ "$r" == [yY]* ]]; }

# ── 1. Xcode Command Line Tools (clang, lldb, make, git) ────────────────
step_xcode() {
  say "1. Xcode Command Line Tools"
  if xcode-select -p >/dev/null 2>&1; then ok "installed"; else
    xcode-select --install
    print "    A dialog has opened. Finish that install, then re-run ./install.sh"; exit 0
  fi
}

# ── 2. Homebrew ─────────────────────────────────────────────────────────
step_brew() {
  say "2. Homebrew"
  if [[ -x /opt/homebrew/bin/brew ]]; then ok "installed"; else
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  eval "$(/opt/homebrew/bin/brew shellenv)"
}

# ── 3. Everything in the Brewfile ───────────────────────────────────────
step_bundle() {
  say "3. Installing Brewfile packages (first run takes a few minutes)"
  brew bundle --file "$DOTFILES/Brewfile"
  ok "Brewfile done"
}

# ── 4. Symlink configs into place with stow ─────────────────────────────
step_link() {
  say "4. Linking config files"
  # Real directories first, so stow links *inside* them rather than replacing them.
  mkdir -p "$HOME/.config" "$HOME/.local/bin"
  local backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
  for pkg in $STOW_PACKAGES; do
    # Move any existing real file out of the way (e.g. the default ~/.zshrc)
    for f in "$DOTFILES/$pkg"/**/*(.DN); do
      local target="$HOME/${f#$DOTFILES/$pkg/}"
      local rel="${target#$HOME/}"
      # Already linked (directly, or through a linked parent folder)? Leave it alone.
      [[ "${target:A}" == "$DOTFILES"/* ]] && continue
      if [[ -e "$target" && ! -L "$target" ]]; then
        mkdir -p "$backup/${rel:h}" && mv "$target" "$backup/$rel"
        print "    backed up ~/$rel -> ~/${backup#$HOME/}/$rel"
      fi
    done
    stow --dir "$DOTFILES" --target "$HOME" --restow "$pkg"
  done
  chmod +x "$DOTFILES"/bin/.local/bin/* "$DOTFILES"/raycast/*.sh "$DOTFILES"/macos/*.sh
  ok "linked: $STOW_PACKAGES"
}

# ── 5. Git identity + SSH key (new key: the old laptop's must be revoked) ─
step_identity() {
  say "5. Git identity and SSH key"
  if [[ ! -f "$HOME/.gitconfig.local" ]]; then
    local name email
    read "name?    Your name for git commits: "
    read "email?    Your email for git commits: "
    printf '[user]\n\tname = %s\n\temail = %s\n' "$name" "$email" > "$HOME/.gitconfig.local"
    ok "wrote ~/.gitconfig.local"
  else ok "~/.gitconfig.local exists"; fi

  if [[ ! -f "$HOME/.ssh/id_ed25519" ]]; then
    if ask "Create a new SSH key for this Mac?"; then
      mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
      ssh-keygen -t ed25519 -C "$(git config user.email)-$(scutil --get ComputerName 2>/dev/null)" -f "$HOME/.ssh/id_ed25519"
      printf 'Host *\n  AddKeysToAgent yes\n  UseKeychain yes\n  IdentityFile ~/.ssh/id_ed25519\n' >> "$HOME/.ssh/config"
      ssh-add --apple-use-keychain "$HOME/.ssh/id_ed25519" 2>/dev/null || true
      ok "key created. Add it to GitHub with: gh auth login (choose SSH), and to each droplet's ~/.ssh/authorized_keys"
    fi
  else ok "SSH key exists"; fi
}

# ── 6. Folder structure ─────────────────────────────────────────────────
step_folders() {
  say "6. Folder structure"
  mkdir -p "$HOME/code"/{web,cpp,quant,ml,physics,dsa,sandbox,forks}
  mkdir -p "$HOME/Documents"/{Admin,Career,University,Music,Papers,Notes}
  mkdir -p "$HOME/Pictures/Screenshots"
  ok "~/code/{web,cpp,quant,ml,physics,dsa,sandbox,forks}"
  ok "~/Documents/{Admin,Career,University,Music,Papers,Notes}"
}

# ── 7. Node LTS + Python ────────────────────────────────────────────────
step_runtimes() {
  say "7. Node and Python"
  eval "$(fnm env --shell zsh)"
  fnm install --lts >/dev/null && fnm default lts-latest && ok "Node $(fnm exec --using=default node --version)"
  uv python install 3.13 >/dev/null && ok "Python 3.13 (managed by uv)"
}

# ── 8. Shared Python envs (replaces conda envs) ─────────────────────────
step_envs() {
  say "8. Python environments"
  "$DOTFILES/bin/.local/bin/mkenvs" --list | sed 's/^/    /'
  if ask "Build all of them now? (several GB because of PyTorch; you can do 'mkenvs data' etc. later)"; then
    DOTFILES="$DOTFILES" "$DOTFILES/bin/.local/bin/mkenvs"
  elif ask "Build just 'data' (small, good for SQL + pandas)?"; then
    DOTFILES="$DOTFILES" "$DOTFILES/bin/.local/bin/mkenvs" data
  fi
}

# ── 9. Automatic Downloads sorting ──────────────────────────────────────
step_sorter() {
  say "9. Downloads sorter"
  local plist="$HOME/Library/LaunchAgents/com.user.sort-downloads.plist"
  if ask "Sort ~/Downloads automatically in the background?"; then
    mkdir -p "$HOME/Library/LaunchAgents"
    sed "s|__HOME__|$HOME|g" "$DOTFILES/macos/com.user.sort-downloads.plist" > "$plist"
    launchctl bootout "gui/$(id -u)/com.user.sort-downloads" 2>/dev/null || true
    launchctl bootstrap "gui/$(id -u)" "$plist"
    ok "running. Log: ~/Library/Logs/sort-downloads.log  (see README if it says 'Operation not permitted')"
  else
    ok "skipped. Run 'sort-downloads' by hand or from Raycast instead"
  fi
}

# ── 10. macOS settings ──────────────────────────────────────────────────
step_macos() {
  say "10. macOS settings (key repeat for Vim, Finder, Dock, screenshots)"
  if ask "Apply them?"; then zsh "$DOTFILES/macos/defaults.sh"; fi
}

# ./install.sh --link   re-links configs only (after adding files to the repo)
if [[ "$1" == "--link" ]]; then step_link; exit 0; fi

step_xcode; step_brew; step_bundle; step_link; step_identity
step_folders; step_runtimes; step_envs; step_sorter; step_macos

say "Done. Open a new Ghostty window, then follow 'Manual steps' in README.md."
print "    First time in Neovim: run nvim, wait for plugins + language servers to install, then :checkhealth"
