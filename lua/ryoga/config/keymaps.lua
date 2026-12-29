local map = vim.keymap.set

-- Buffers
map("n", "H", "[b", { remap = true, desc = "Previous buffer" })
map("n", "L", "]b", { remap = true, desc = "Next buffer" })
map("n", "<leader>w", "<Cmd>write<CR>", { desc = "Save file" })

-- Windows
map("n", "<leader>q", "<Cmd>quit<CR>", { desc = "Quit window" })
map("n", "<leader>uw", function()
  vim.wo.wrap = not vim.wo.wrap
  vim.notify(vim.wo.wrap and "Wrap enabled" or "Wrap disabled")
end, { desc = "Toggle line wrap" })
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Editing
map("n", "<leader>/", "gcc", { remap = true, desc = "Toggle line comment" })
map("x", "<leader>/", "gc", { remap = true, desc = "Toggle selection comment" })
map("n", "<Esc>", "<Cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Terminal
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
