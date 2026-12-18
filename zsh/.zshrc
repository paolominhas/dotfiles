# ~/.zshrc: interactive shell config. Kept short; aliases/functions live in ~/.config/zsh/.

ulimit -n 8192

export EDITOR=nvim
export VISUAL=nvim
export PATH="$HOME/.local/bin:$PATH"     # your own scripts (new, sort-downloads, mkenvs)

# ── History ─────────────────────────────────────────────────────────────
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE

# ── Completion ──────────────────────────────────────────────────────────
autoload -Uz compinit && compinit -C
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'   # case-insensitive

# ── Vi mode on the command line (practise vim everywhere) ───────────────
bindkey -v
export KEYTIMEOUT=1

# ── Tools (each line is skipped if the tool isn't installed yet) ────────
command -v fnm      >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"
command -v zoxide   >/dev/null && eval "$(zoxide init zsh)"
command -v fzf      >/dev/null && source <(fzf --zsh)
command -v starship >/dev/null && eval "$(starship init zsh)"

export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

for f in ~/.config/zsh/*.zsh(N); do source "$f"; done


# Added by Antigravity CLI installer
export PATH="/Users/paolo/.local/bin:$PATH"
