# dotfiles

My whole Mac setup in one repo. If this laptop dies, a new one is back to normal in about 30 minutes:

```sh
xcode-select --install                      # once, wait for it to finish
git clone https://github.com/<you>/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` is safe to re-run. After adding new config files to the repo, re-link with `./install.sh --link`.

---

## What's in here

| Path | What it does |
|---|---|
| `Brewfile` | Every CLI tool and app. `brew bundle` installs them all |
| `install.sh` | Sets up a new Mac in 10 steps |
| `zsh/` | `.zshrc`, aliases, functions (`workon`, `p`, `pv`, `mkcd`) |
| `nvim/` | Neovim config (C/C++, Python, web, SQL) |
| `ghostty/`, `starship/`, `git/` | Terminal, prompt and git config |
| `bin/` | My commands: `new`, `mkenvs`, `sort-downloads` |
| `python-envs/` | Definitions of the shared Python envs (replace conda) |
| `templates/` | Starter C and C++ projects used by `new` |
| `macos/` | macOS settings script + the Downloads-sorting background agent |
| `raycast/` | Raycast script commands |

Everything in `zsh/ git/ ghostty/ starship/ nvim/ bin/` is symlinked into `~` by GNU Stow, so editing `~/.zshrc` *is* editing the repo. Commit changes like any project: `dots` jumps here.

---

## Setup day: fixed order

**Block 1: install (≈45 min, mostly waiting)**
1. Run the three commands at the top. Answer the prompts (git name/email, SSH key, envs, sorter, macOS settings).
2. Log out and back in (key repeat and Finder settings need it).
3. `gh auth login` → GitHub.com → SSH → pick `~/.ssh/id_ed25519.pub`.
4. Add the new public key (`cat ~/.ssh/id_ed25519.pub`) to each droplet's `~/.ssh/authorized_keys`, and **delete the old laptop's key** from the droplets and from GitHub → Settings → SSH keys.
5. Create a private GitHub repo called `dotfiles` and push this folder to it.

**Block 2: manual settings (≈20 min)**
- **Caps Lock → Escape** (the biggest single Vim upgrade): System Settings → Keyboard → Keyboard Shortcuts → Modifier Keys → Caps Lock → Escape.
- **Raycast:** open it, set hotkey to Cmd+Space (first remove Spotlight's: Keyboard → Keyboard Shortcuts → Spotlight → untick). Then in Raycast settings:
  - Clipboard History → hotkey Cmd+Shift+V
  - Window Management → Left Half Ctrl+Opt+←, Right Half Ctrl+Opt+→, Maximise Ctrl+Opt+Return
  - Extensions → Script Commands → Add Directory → `~/dotfiles/raycast`
- **Spotlight:** System Settings → Spotlight → Search Privacy → add `~/code`.
- **Security:** check FileVault and Find My Mac are on.
- **Focus:** create a "Work" Focus scheduled to your work blocks, with only work apps allowed to notify.
- **Ghostty:** the first Ctrl+` press asks for Accessibility permission (for the drop-down terminal).

**Block 3: first Neovim launch (≈10 min)**
Run `nvim`. Plugins, language servers and parsers install themselves; wait for it to finish, quit, reopen, then run `:checkhealth`. Then `:Tutor` (or `vimtutor` in the shell).

---

## How the laptop is organised

```
~/code/                every project, always a git repo
  web/                 Astro sites, client work
  cpp/                 C / C++ projects
  quant/               quant research, backtests
  ml/                  machine learning
  physics/             physics analysis
  dsa/                 single-file algorithm practice (LeetCode style)
  sandbox/             throwaway experiments: delete freely
  forks/               other people's repos
~/Documents/           iCloud-synced documents (not code)
  Admin/  Career/  University/  Music/  Papers/  Notes/
~/Downloads/           auto-sorted (see below): treat as an inbox, not storage
~/Pictures/Screenshots/
```

Rules that keep it clean:
1. Nothing lives on the Desktop.
2. Code only in `~/code`, always under git, always pushed at the end of a session.
3. Anything worth keeping from Downloads gets moved into `Documents/` within the week; the sorter archives the rest after 60 days.

Moving around: `p` fuzzy-picks a project and `cd`s there, `pv` does the same and opens Neovim, `z <part of name>` jumps to any folder you've visited.

---

## Starting projects: `new`

```sh
new cpp orderbook            # ~/code/cpp/orderbook: CMake + Ninja, C++20, warnings, sanitizers, Catch2 tests, clangd ready
new c   allocator            # ~/code/cpp/allocator: same for C17
new py  momentum quant       # ~/code/quant/momentum: uv project with pytest + ipykernel
new py  mnist ml             # ~/code/ml/mnist
new astro portfolio          # ~/code/web/portfolio: runs Astro's own setup wizard
```

Each one opens in Neovim straight away.

---

## Python: projects vs shared envs (no conda)

Two kinds of environment, both handled by **uv**:

**1. Per-project (use this for anything real).** Each project has its own `.venv` and a `pyproject.toml` listing its packages, so it's reproducible:
```sh
uv add pandas duckdb        # add packages
uv run main.py              # run inside the project env (Neovim's <leader>r does this)
uv run jupyter lab          # notebooks with the project's packages
```

**2. Shared envs (like your old conda envs, for quick analysis and notebooks):**
```sh
mkenvs --list               # data, ml, quant, daml, hep
mkenvs data                 # build one (or `mkenvs` for all)
workon data                 # activate   ·   deactivate to leave
```
Each shared env is also a Jupyter kernel ("Python (data)" etc.). uv stores each package once and links it into every env, so five envs with numpy cost about the same disk as one. Edit the `.txt` files in `python-envs/` to change them, then `mkenvs <name>` to rebuild.

`daml` is a reconstruction of the Edinburgh DAML course env (the original list is lost): scientific Python + scikit-learn + PyTorch + iminuit. Add anything you find missing.
`hep` is particle physics without ROOT: `uproot` reads `.root` files directly, with awkward, hist, mplhep and iminuit.

---

## C / C++ in Neovim

- clangd gives completion, go-to-definition, errors and clang-tidy checks as you type. It understands a project through `compile_commands.json`, which `new cpp` creates and links for you. For a CMake project made another way: `cmake -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON && ln -s build/compile_commands.json .`
- `<leader>m` builds; errors go to the quickfix list (`]q`/`[q` to jump, `:copen` to see all).
- `<leader>r` builds and runs in a terminal split.
- `<leader>ch` switches between header and source.
- `<leader>cf` formats (it also formats on save, using `.clang-format`).
- `<leader>th` toggles inlay hints (parameter names, deduced types).
- Single files (e.g. in `~/code/dsa`) need no CMake: `<leader>r` compiles with `clang++ -std=c++20` and AddressSanitizer + UBSan, then runs it.
- Debugging: `lldb ./build/app` in a Ghostty split (Cmd+D).
- Tests: `ctest --test-dir build` (or run `./build/tests` for Catch2's detailed output).

## SQL

- **Start with DuckDB.** It queries CSV/Parquet files directly: `duckdb` then `SELECT * FROM 'prices.csv' LIMIT 5;`
- In notebooks (`workon data`), the `jupysql` package gives `%sql` / `%%sql` cells against DuckDB.
- In Neovim, `<leader>Du` opens the database UI. Add a connection with `A`, e.g. `duckdb:~/code/sandbox/learn.duckdb`, write a query, and execute with `<leader>S`. Table and column names autocomplete.
- Postgres is in the Brewfile (commented out) for when you need a real server.

## Web (Astro)

- `fnm` switches Node version automatically per project (`.nvmrc` / `.node-version`). `fnm install 22` for a specific version.
- `pnpm` for packages. Language servers for TypeScript, Astro, Tailwind, HTML, CSS and JSON are installed automatically.
- Secrets go in `.env` (git-ignored globally); commit a `.env.example` instead.

---

## Downloads auto-sorting

`sort-downloads` files everything in `~/Downloads` into `Papers/` (arXiv-style names like `2401.12345.pdf`), `PDFs/`, `Images/`, `Documents/`, `Data/`, `Archives/`, `Installers/`, `Code/`, `Audio/`, `Video/` and `Other/`. Files untouched for 60 days move to `_Archive/YYYY-MM/`. It never deletes or overwrites anything (name clashes become `file-1.pdf`), and skips downloads still in progress.

- Runs automatically if you said yes in `install.sh`: on every change to Downloads, plus every 10 minutes.
- Manual: `sort-downloads`, `sort-downloads --dry-run`, or "Sort Downloads" in Raycast.
- Log: `~/Library/Logs/sort-downloads.log`

**If nothing moves automatically:** macOS protects the Downloads folder, and background agents can be blocked from it. Check `~/Library/Logs/sort-downloads.err`. If it says `Operation not permitted`, you have two options:
1. **(Safer)** Turn the agent off (`launchctl bootout gui/$(id -u)/com.user.sort-downloads`) and give Raycast's "Sort Downloads" a hotkey instead.
2. System Settings → Privacy & Security → Full Disk Access → `+` → Cmd+Shift+G → `/bin/zsh`. This works, but it gives every zsh script run in the background full disk access, so only do it if you're comfortable with that.

To change the categories, edit `category_for()` in `bin/.local/bin/sort-downloads`.

---

## Neovim cheat sheet (leader = Space; press Space and wait for the full list)

| Keys | Action |
|---|---|
| `<leader>sf` / `<leader>sg` | find file / grep the project |
| `<leader><leader>` | open buffers |
| `<leader>/` | fuzzy search this file |
| `-` | file explorer (edit it like text, `:w` to apply renames/moves/deletes) |
| `gd` / `gr` / `K` | definition / references / docs |
| `<leader>cr` / `<leader>ca` | rename symbol / code action |
| `<leader>d` / `]d` `[d` | show diagnostic / next/previous |
| `<leader>m` / `<leader>r` | build / run |
| `<leader>cf` | format |
| `]h` `[h` / `<leader>gs` `<leader>gp` | next/prev git change / stage / preview |
| `<leader>Du` | database UI |
| `Ctrl-h/j/k/l` | move between splits |
| `sa` `sd` `sr` | add / delete / replace surrounding quotes or brackets |
| Completion | `Ctrl-Space` open, `Ctrl-n`/`Ctrl-p` move, `Ctrl-y` accept |

Outside Neovim: `lg` lazygit, `btop` system monitor, `Ctrl-R` fuzzy history, `Ctrl-T` fuzzy file path.

---

## Maintenance (Sunday, 10 minutes)

1. `brewup`: update everything.
2. In Neovim: `:Lazy update` then `:MasonUpdate`.
3. `brew bundle cleanup --file ~/dotfiles/Brewfile` lists anything installed that isn't in the Brewfile: add it or remove it.
4. `dots` → commit and push any config changes.
5. Clear out `~/code/sandbox` and file anything worth keeping from `~/Downloads`.
