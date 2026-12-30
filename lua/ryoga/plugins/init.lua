local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  -- UI
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  { src = gh("nvim-mini/mini.icons") },
  { src = gh("nvim-mini/mini.statusline") },
  { src = gh("nvim-mini/mini.tabline") },
  { src = gh("folke/snacks.nvim") },

  -- Editor
  { src = gh("nvim-mini/mini.pairs") },
  { src = gh("nvim-treesitter/nvim-treesitter") },
  { src = gh("windwp/nvim-ts-autotag") },
  { src = gh("stevearc/conform.nvim") },
  { src = gh("lewis6991/gitsigns.nvim") },

  -- LSP
  { src = gh("neovim/nvim-lspconfig") },
  { src = gh("mason-org/mason.nvim") },
  { src = gh("mason-org/mason-lspconfig.nvim") },
})

require("ryoga.plugins.ui")
require("ryoga.plugins.snacks")
require("ryoga.plugins.editor")
require("ryoga.plugins.git")
require("ryoga.plugins.treesitter")
require("ryoga.plugins.lsp")
require("ryoga.plugins.formatting")
