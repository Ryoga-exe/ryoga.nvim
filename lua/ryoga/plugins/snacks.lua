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
        layout = { hidden = { "input" }, auto_hide = { "input" } },
        win = { list = { keys = { O = "explorer_open" } } },
      },
    },
  },
})

vim.api.nvim_create_autocmd("QuitPre", {
  desc = "Close Explorer when quitting the last editor window",
  callback = function()
    local explorer = Snacks.picker.get({ source = "explorer" })[1]
    if not explorer then
      return
    end

    local current = vim.api.nvim_get_current_win()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      if win ~= current and win ~= explorer.layout.root.win and vim.api.nvim_win_get_config(win).relative == "" then
        return
      end
    end

    explorer:close()
    explorer.layout:close()
  end,
})

local map = vim.keymap.set

map("n", "<leader>c", Snacks.bufdelete.delete, { desc = "Close buffer" })
map("n", "<leader>C", Snacks.bufdelete.other, { desc = "Close other buffers" })

map("n", "<leader>e", function()
  Snacks.explorer()
end, { desc = "Toggle file explorer" })
map("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "Find files" })
map("n", "<leader>fF", function()
  Snacks.picker.files({ hidden = true, ignored = true })
end, { desc = "Find all files" })
map("n", "<leader>fw", function()
  Snacks.picker.grep()
end, { desc = "Find words" })
map("n", "<leader>fW", function()
  Snacks.picker.grep({ hidden = true, ignored = true })
end, { desc = "Find words in all files" })
map("n", "<leader>fb", function()
  Snacks.picker.buffers()
end, { desc = "Find buffers" })
map("n", "<leader>lD", function()
  Snacks.picker.diagnostics()
end, { desc = "Search diagnostics" })
