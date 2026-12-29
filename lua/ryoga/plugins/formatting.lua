local conform = require("conform")
local formatters = {}

for ft, lang in pairs(require("ryoga.languages")) do
  if lang.formatter then
    formatters[ft] = { lang.formatter }
  end
end

conform.setup({
  formatters_by_ft = formatters,
  default_format_opts = { lsp_format = "fallback" },
  notify_no_formatters = false,
  format_on_save = function(bufnr)
    if not vim.b[bufnr].disable_autoformat then
      return { bufnr = bufnr, timeout_ms = 1000 }
    end
  end,
})

vim.keymap.set({ "n", "x" }, "<leader>lf", function()
  if vim.fn.mode() == vim.keycode("<C-v>") then
    vim.notify("Select text or whole lines to format", vim.log.levels.WARN)
    return
  end
  if not conform.format() then
    vim.notify("No formatter available. See :ConformInfo", vim.log.levels.WARN)
  end
end, { desc = "Format buffer or selection" })

vim.keymap.set("n", "<leader>uf", function()
  vim.b.disable_autoformat = not vim.b.disable_autoformat
  vim.notify(vim.b.disable_autoformat and "Format on save disabled" or "Format on save enabled")
end, { desc = "Toggle format on save for this buffer" })
