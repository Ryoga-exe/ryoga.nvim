local gs = require("gitsigns")
local picker = require("snacks").picker

gs.setup({
  on_attach = function(bufnr)
    local function map(lhs, rhs, desc, mode)
      vim.keymap.set(mode or "n", lhs, rhs, { buffer = bufnr, desc = desc })
    end

    map("[g", function()
      gs.nav_hunk("prev")
    end, "Previous Git hunk")
    map("]g", function()
      gs.nav_hunk("next")
    end, "Next Git hunk")
    map("<leader>gp", gs.preview_hunk_inline, "Preview Git hunk")
    map("<leader>gl", gs.blame_line, "Git blame for line")
    map("<leader>gd", gs.diffthis, "View Git diff")
    map("<leader>gs", gs.stage_hunk, "Stage or unstage Git hunk")
    map("<leader>gr", gs.reset_hunk, "Reset Git hunk")
    map("<leader>gs", function()
      gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Stage or unstage selected lines", "x")
    map("<leader>gr", function()
      gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Reset selected lines", "x")
  end,
})

vim.keymap.set("n", "<leader>gb", picker.git_branches, { desc = "Git branches" })
vim.keymap.set("n", "<leader>gc", picker.git_log, { desc = "Git commits" })
vim.keymap.set("n", "<leader>gC", picker.git_log_file, { desc = "Git commits for current file" })
vim.keymap.set("n", "<leader>gt", picker.git_status, { desc = "Git status" })
