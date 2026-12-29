local Snacks = require("snacks")
local map = vim.keymap.set

-- Setup
Snacks.setup({
  bigfile = { enabled = true },
  explorer = { enabled = true },
  indent = { animate = { enabled = false } },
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

-- Show guides even when starting with a new file, before BufReadPost.
Snacks.indent.enable()

-- Explorer
map("n", "<leader>e", function()
  Snacks.explorer()
end, { desc = "Toggle file explorer" })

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

-- Buffers
map("n", "<leader>c", Snacks.bufdelete.delete, { desc = "Close buffer" })
map("n", "<leader>C", Snacks.bufdelete.other, { desc = "Close other buffers" })

-- Picker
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

-- Terminal
local function toggle_float()
  -- IDs 1 and 2 are reserved for the horizontal and vertical splits.
  local id = vim.v.count1 + 2
  local current = vim.b.snacks_terminal
  if vim.v.count == 0 and current and current.id > 2 then
    id = current.id
  end
  Snacks.terminal.toggle(nil, { count = id, win = { position = "float", border = "rounded" } })
end

map({ "n", "i", "t" }, "<C-'>", toggle_float, { desc = "Toggle floating terminal" })
map("n", "<leader>tf", toggle_float, { desc = "Floating terminal" })
map("n", "<leader>th", function()
  Snacks.terminal.toggle(nil, { count = 1, win = { position = "bottom", height = 10 } })
end, { desc = "Horizontal terminal" })
map("n", "<leader>tv", function()
  Snacks.terminal.toggle(nil, { count = 2, win = { position = "right", width = 80 } })
end, { desc = "Vertical terminal" })
