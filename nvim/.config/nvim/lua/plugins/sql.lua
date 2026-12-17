-- SQL inside Neovim with vim-dadbod.
--   <leader>Du  open the database UI (sidebar of connections, tables, saved queries)
--   In a query buffer: write SQL, then <leader>S (dadbod-ui default) to execute it.
-- Add connections in the UI with `A`. Example URLs:
--   duckdb:~/code/quant/prices/prices.duckdb
--   sqlite:~/code/sandbox/learn-sql/chinook.db
--   postgresql://localhost/mydb
return {
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      { "tpope/vim-dadbod", lazy = true },
      { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
    keys = { { "<leader>Du", "<cmd>DBUIToggle<CR>", desc = "Toggle database UI" } },
    init = function()
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"
    end,
  },
}
