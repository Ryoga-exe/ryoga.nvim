local gs = require("gitsigns")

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
