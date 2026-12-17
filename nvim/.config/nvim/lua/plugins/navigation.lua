return {
  -- Fuzzy finder for files, text, help, symbols, diagnostics
  {
    "nvim-telescope/telescope.nvim",
    event = "VimEnter",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = { file_ignore_patterns = { "node_modules/", "%.git/", "build/", "%.venv/" } },
      })
      pcall(telescope.load_extension, "fzf")

      local b = require("telescope.builtin")
      local map = vim.keymap.set
      map("n", "<leader>sf", b.find_files, { desc = "Search files" })
      map("n", "<leader>sg", b.live_grep, { desc = "Search by grep (ripgrep)" })
      map("n", "<leader>sw", b.grep_string, { desc = "Search word under cursor" })
      map("n", "<leader>sh", b.help_tags, { desc = "Search help" })
      map("n", "<leader>sk", b.keymaps, { desc = "Search keymaps" })
      map("n", "<leader>sd", b.diagnostics, { desc = "Search diagnostics" })
      map("n", "<leader>ss", b.lsp_document_symbols, { desc = "Search symbols in file" })
      map("n", "<leader>sr", b.resume, { desc = "Resume last search" })
      map("n", "<leader>s.", b.oldfiles, { desc = "Recent files" })
      map("n", "<leader><leader>", b.buffers, { desc = "Open buffers" })
      map("n", "<leader>/", b.current_buffer_fuzzy_find, { desc = "Fuzzy search this file" })
      map("n", "<leader>sn", function()
        b.find_files({ cwd = vim.fn.stdpath("config") })
      end, { desc = "Search Neovim config" })
    end,
  },

  -- File explorer as an editable buffer: rename/move/delete files by editing text, then :w
  {
    "stevearc/oil.nvim",
    lazy = false,
    opts = { view_options = { show_hidden = true } },
    keys = { { "-", "<cmd>Oil<CR>", desc = "Open parent directory" } },
  },

  -- Git: signs in the gutter, stage/reset hunks, blame
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local map = function(l, r, d) vim.keymap.set("n", l, r, { buffer = buf, desc = d }) end
        map("]h", function() gs.nav_hunk("next") end, "Next git hunk")
        map("[h", function() gs.nav_hunk("prev") end, "Previous git hunk")
        map("<leader>gs", gs.stage_hunk, "Stage hunk")
        map("<leader>gr", gs.reset_hunk, "Reset hunk")
        map("<leader>gp", gs.preview_hunk, "Preview hunk")
        map("<leader>gb", gs.blame_line, "Blame line")
      end,
    },
  },
}
