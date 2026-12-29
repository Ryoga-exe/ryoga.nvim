require("catppuccin").setup({
  integrations = {
    snacks = { enabled = true, indent_scope_color = "surface1" },
  },
})

vim.cmd.colorscheme("catppuccin-mocha")

require("mini.icons").setup()
require("mini.statusline").setup()
require("mini.tabline").setup()
