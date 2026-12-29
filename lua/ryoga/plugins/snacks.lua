local Snacks = require("snacks")

Snacks.setup({
  bigfile = { enabled = true },
  explorer = { enabled = true },
  input = { enabled = true },
  picker = {
    enabled = true,
    sources = {
      explorer = {
        hidden = true,
        exclude = { ".git", ".DS_Store" },
      },
    },
  },
})

local map = vim.keymap.set

map("n", "<leader>e", function()
  Snacks.explorer()
end, { desc = "Toggle file explorer" })
map("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "Find files" })
map("n", "<leader>fw", function()
  Snacks.picker.grep()
end, { desc = "Find words" })
map("n", "<leader>fb", function()
  Snacks.picker.buffers()
end, { desc = "Find buffers" })
