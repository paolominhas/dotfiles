-- Language servers: autocomplete, go-to-definition, errors as you type.
-- Mason installs the servers (:Mason to see them); Neovim's built-in LSP client runs them.
--
--   C / C++      clangd          (needs compile_commands.json: the `new cpp` template makes it)
--   Python       basedpyright    (finds the project's .venv automatically) + ruff (lint/format)
--   Web          ts_ls, astro, tailwindcss, html, cssls, jsonls
--   Lua / shell  lua_ls, bashls
local tools = {
  -- language servers (Mason package names)
  "clangd", "basedpyright", "ruff",
  "typescript-language-server", "astro-language-server", "tailwindcss-language-server",
  "html-lsp", "css-lsp", "json-lsp",
  "lua-language-server", "bash-language-server",
  -- formatters (used by conform.nvim)
  "clang-format", "prettierd", "stylua",
}

return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "mason-org/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      -- Keymaps that only exist when a language server is attached
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user-lsp", { clear = true }),
        callback = function(ev)
          local map = function(keys, fn, desc)
            vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
          end
          local tb = require("telescope.builtin")
          map("gd", tb.lsp_definitions, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gr", tb.lsp_references, "References")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ch", "<cmd>LspClangdSwitchSourceHeader<CR>", "Switch header/source (C/C++)")
          map("<leader>th", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
          end, "Toggle inlay hints")
        end,
      })

      -- Server-specific settings (everything else uses nvim-lspconfig defaults)
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=iwyu",
          "--completion-style=detailed",
          "--function-arg-placeholders=true",
        },
      })
      vim.lsp.config("basedpyright", {
        settings = { basedpyright = { analysis = { typeCheckingMode = "standard" } } },
      })
      vim.lsp.config("lua_ls", {
        settings = { Lua = { diagnostics = { globals = { "vim" } }, workspace = { checkThirdParty = false } } },
      })

      require("mason-tool-installer").setup({ ensure_installed = tools })
      -- Enables every server Mason has installed
      require("mason-lspconfig").setup()
    end,
  },
}
