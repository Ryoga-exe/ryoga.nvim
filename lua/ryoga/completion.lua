local M = {}

function M.enable(client_id, bufnr)
  vim.lsp.completion.enable(true, client_id, bufnr, { autotrigger = true })
  vim.keymap.set("i", "<C-Space>", vim.lsp.completion.get, { buffer = bufnr, desc = "Trigger completion" })

  local opts = { buffer = bufnr, expr = true }

  vim.keymap.set("i", "<Tab>", function()
    if vim.fn.pumvisible() == 1 then
      return "<C-n>"
    elseif vim.snippet.active({ direction = 1 }) then
      return "<Cmd>lua vim.snippet.jump(1)<CR>"
    elseif vim.fn.getline("."):sub(1, vim.fn.col(".") - 1):match("%S$") then
      return "<Cmd>lua vim.lsp.completion.get()<CR>"
    end
    return "<Tab>"
  end, opts)

  vim.keymap.set("i", "<S-Tab>", function()
    if vim.fn.pumvisible() == 1 then
      return "<C-p>"
    elseif vim.snippet.active({ direction = -1 }) then
      return "<Cmd>lua vim.snippet.jump(-1)<CR>"
    end
    return "<S-Tab>"
  end, opts)

  vim.keymap.set("i", "<CR>", function()
    if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ "selected" }).selected >= 0 then
      return vim.keycode("<C-y>")
    end
    return require("mini.pairs").cr()
  end, { buffer = bufnr, expr = true, replace_keycodes = false })
end

return M
