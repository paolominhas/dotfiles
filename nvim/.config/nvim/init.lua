-- Neovim config entry point. Read the files in this order to understand it:
--   lua/config/options.lua    editor settings
--   lua/config/keymaps.lua    your keybindings (leader = Space)
--   lua/config/autocmds.lua   per-language tweaks
--   lua/config/run.lua        build / run current file (C, C++, Python, JS)
--   lua/config/lazy.lua       plugin manager
--   lua/plugins/*.lua         one file per plugin area
--
-- Press <Space> and wait: which-key shows every binding.  :Lazy = plugins,  :Mason = language servers.

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
