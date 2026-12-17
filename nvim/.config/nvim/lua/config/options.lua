local o = vim.opt

-- Line numbers: relative numbers make jumps like 12j / 5k easy to read off
o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"          -- stop text jumping when diagnostics appear
o.scrolloff = 8

-- Indentation (per-language overrides in autocmds.lua; .editorconfig files win automatically)
o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.smartindent = true
o.breakindent = true

-- Search
o.ignorecase = true
o.smartcase = true            -- case-sensitive as soon as you type a capital
o.inccommand = "split"        -- live preview of :%s/foo/bar

-- Behaviour
o.mouse = "a"
o.undofile = true             -- undo history survives closing the file
o.updatetime = 250
o.timeoutlen = 400
o.splitright = true
o.splitbelow = true
o.confirm = true              -- ask instead of failing when quitting with unsaved changes
o.termguicolors = true
o.wrap = false
o.list = true
o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
o.showmode = false            -- statusline shows the mode

-- Share the system clipboard (deferred so startup stays fast)
vim.schedule(function() o.clipboard = "unnamedplus" end)

-- Diagnostics: show errors inline, worst first
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = "rounded", source = true },
})
