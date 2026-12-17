# Shell functions.

# workon <env>: activate one of the shared Python envs in ~/.venvs (like `conda activate`)
#   workon         -> list envs
#   workon data    -> activate ~/.venvs/data
#   deactivate     -> leave it
workon() {
  if [[ -z "$1" ]]; then
    echo "Envs in ~/.venvs:"; ls ~/.venvs 2>/dev/null || echo "  (none yet: run mkenvs)"; return
  fi
  if [[ ! -f ~/.venvs/$1/bin/activate ]]; then
    echo "No env '$1'. Run: mkenvs $1"; return 1
  fi
  source ~/.venvs/$1/bin/activate
}

# mkcd: make a directory and cd into it
mkcd() { mkdir -p "$1" && cd "$1"; }

# p: fuzzy-pick any project in ~/code/<area>/<project> and cd into it
p() {
  local dir
  dir=$(fd --type d --max-depth 2 --min-depth 2 . ~/code | fzf --prompt='project> ') && cd "$dir"
}

# pv: same, but open it in nvim
pv() { p && nvim . ; }
