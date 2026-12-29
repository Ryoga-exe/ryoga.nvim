local group = vim.api.nvim_create_augroup("RyogaConfig", {})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  desc = "Highlight yanked text",
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd({ "WinEnter", "WinLeave" }, {
  group = group,
  desc = "Show the cursor line only in the active window",
  callback = function(ev)
    if vim.bo.buftype == "" then
      vim.wo.cursorline = ev.event == "WinEnter"
    end
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  desc = "Restore the last cursor position",
  callback = function(ev)
    if ev.buf ~= vim.api.nvim_get_current_buf() or vim.bo.buftype ~= "" or vim.bo.filetype == "gitcommit" then
      return
    end

    local pos = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if pos[1] > 0 and pos[1] <= vim.api.nvim_buf_line_count(ev.buf) then
      vim.api.nvim_win_set_cursor(0, pos)
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  desc = "Close utility windows with q",
  pattern = { "help", "qf", "checkhealth" },
  callback = function(ev)
    vim.keymap.set("n", "q", "<Cmd>close<CR>", { buffer = ev.buf, nowait = true, desc = "Close window" })
  end,
})
