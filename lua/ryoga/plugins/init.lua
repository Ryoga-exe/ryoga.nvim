local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  -- UI
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  { src = gh("nvim-mini/mini.icons") },
  { src = gh("folke/snacks.nvim") },

  -- Editor
  { src = gh("nvim-treesitter/nvim-treesitter") },

  -- LSP
  { src = gh("neovim/nvim-lspconfig") },
  { src = gh("mason-org/mason.nvim") },
  { src = gh("mason-org/mason-lspconfig.nvim") },
})

require("ryoga.plugins.ui")
require("ryoga.plugins.snacks")
require("ryoga.plugins.treesitter")
require("ryoga.plugins.lsp")
