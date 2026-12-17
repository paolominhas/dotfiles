# Aliases. Rule: only add one after typing the long version 10+ times.

alias v='nvim'
alias vc='nvim ~/dotfiles'                 # edit your config
alias ls='eza --group-directories-first'
alias ll='eza -l --git --group-directories-first'
alias la='eza -la --git --group-directories-first'
alias lt='eza --tree --level=2 --git-ignore'
alias cat='bat --paging=never'
alias lg='lazygit'
alias g='git'
alias gs='git status -sb'

# Housekeeping
alias brewup='brew update && brew upgrade && brew bundle --file ~/dotfiles/Brewfile && brew cleanup'
alias dots='cd ~/dotfiles && git status -sb'
