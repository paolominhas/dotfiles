-- Your own keybindings. Plugin bindings live with their plugin in lua/plugins/.
-- Built-in Neovim LSP defaults you get for free (learn these):
--   K hover docs | grn rename | gra code action | grr references | gri implementation
--   gO document symbols | [d ]d prev/next diagnostic | [q ]q prev/next quickfix item
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Write file" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics to location list" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic under cursor" })

-- Move between splits with Ctrl+hjkl
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Keep the cursor centred when jumping half-pages and through search results
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Move selected lines up/down in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Leave the built-in terminal with Esc Esc
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Build / run (see lua/config/run.lua)
map("n", "<leader>m", function() require("config.run").build() end, { desc = "Make: build project / file" })
map("n", "<leader>r", function() require("config.run").run() end, { desc = "Run current project / file" })
