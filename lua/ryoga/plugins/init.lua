local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  -- UI
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
})

require("ryoga.plugins.ui")
