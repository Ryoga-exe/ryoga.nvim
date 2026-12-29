local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  -- UI
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  { src = gh("nvim-mini/mini.icons") },
  { src = gh("folke/snacks.nvim") },
})

require("ryoga.plugins.ui")
require("ryoga.plugins.snacks")
