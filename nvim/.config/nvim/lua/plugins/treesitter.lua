-- Syntax highlighting and indentation from real parsers (nvim-treesitter `main` branch).
-- Needs the tree-sitter CLI and a C compiler (both installed by the Brewfile / Xcode CLT).
local languages = {
  "c", "cpp", "cmake", "make",
  "python", "sql",
  "javascript", "typescript", "tsx", "astro", "html", "css",
  "json", "yaml", "toml", "bash",
  "lua", "vim", "vimdoc", "query",
  "markdown", "markdown_inline", "latex",
  "gitcommit", "diff",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install(languages)

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user-treesitter", { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if lang and pcall(vim.treesitter.start, args.buf, lang) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
