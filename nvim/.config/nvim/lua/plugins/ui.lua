return {
  -- Colourscheme (matches Ghostty's Catppuccin theme)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({ flavour = "mocha" })
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- Shows pending keybindings: press <Space> and wait
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>s", group = "search" },
        { "<leader>g", group = "git" },
        { "<leader>c", group = "code" },
        { "<leader>D", group = "database" },
        { "<leader>t", group = "toggle" },
      },
    },
  },

  -- mini.nvim: small modules that replace several plugins each
  {
    "echasnovski/mini.nvim",
    config = function()
      require("mini.icons").setup()
      MiniIcons.mock_nvim_web_devicons()
      require("mini.statusline").setup()
      require("mini.ai").setup({ n_lines = 500 })   -- better text objects: va) yinq ci'
      require("mini.surround").setup()               -- sa (add) sd (delete) sr (replace) surroundings
      require("mini.pairs").setup()                  -- auto-close brackets and quotes
    end,
  },
}
