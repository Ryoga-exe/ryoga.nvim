local M = {}

local severity = vim.diagnostic.severity
local icons = {
  [severity.ERROR] = "",
  [severity.WARN] = "",
  [severity.INFO] = "",
  [severity.HINT] = "",
}

function M.setup()
  vim.diagnostic.config({
    severity_sort = true,
    virtual_text = { current_line = true, source = "if_many" },
    signs = { text = icons },
    float = {
      source = true,
      header = "",
      prefix = function(diagnostic)
        local level = diagnostic.severity
        return icons[level] .. " ", "DiagnosticFloating" .. severity[level]
      end,
    },
  })

  vim.keymap.set("n", "<leader>ld", vim.diagnostic.open_float, { desc = "Show line diagnostics" })
  vim.keymap.set("n", "<leader>ly", M.copy, { desc = "Copy line diagnostics" })
end

function M.copy()
  local diagnostics = vim.diagnostic.get(0, { lnum = vim.fn.line(".") - 1 })
  if #diagnostics == 0 then
    vim.notify("No diagnostics on this line")
    return
  end

  local messages = vim.tbl_map(function(d)
    return d.message
  end, diagnostics)
  vim.fn.setreg(vim.fn.has("clipboard") == 1 and "+" or '"', table.concat(messages, "\n"))
  vim.notify("Copied line diagnostics")
end

return M
