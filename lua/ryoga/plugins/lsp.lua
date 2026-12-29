-- Diagnostics
local severity = vim.diagnostic.severity
local icons = {
  [severity.ERROR] = "",
  [severity.WARN] = "",
  [severity.INFO] = "",
  [severity.HINT] = "",
}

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
vim.keymap.set("n", "<leader>ly", function()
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
end, { desc = "Copy line diagnostics" })

-- Completion
local function setup_completion(bufnr)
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

-- LSP
vim.lsp.codelens.enable(true)

local function setup_keymaps(client, bufnr)
  local function map(method, lhs, action, desc, mode)
    if client:supports_method("textDocument/" .. method, bufnr) then
      vim.keymap.set(mode or "n", lhs, action, { buffer = bufnr, desc = desc })
    end
  end

  map("definition", "gd", vim.lsp.buf.definition, "Go to definition")
  map("declaration", "gD", vim.lsp.buf.declaration, "Go to declaration")
  map("typeDefinition", "gy", vim.lsp.buf.type_definition, "Go to type definition")
  map("signatureHelp", "gK", vim.lsp.buf.signature_help, "Signature help")
  map("codeAction", "<leader>la", vim.lsp.buf.code_action, "Code action", { "n", "x" })
  map("rename", "<leader>lr", vim.lsp.buf.rename, "Rename symbol")
  map("references", "<leader>lR", vim.lsp.buf.references, "Find references")
  map("codeLens", "<leader>lL", vim.lsp.codelens.run, "Run CodeLens")

  local filter = { bufnr = bufnr }
  map("codeLens", "<leader>uL", function()
    vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled(filter), filter)
  end, "Toggle CodeLens")
  map("inlayHint", "<leader>uh", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
  end, "Toggle inlay hints")

  map("completion", "<C-Space>", vim.lsp.completion.get, "Trigger completion", "i")
end

local function on_attach(ev)
  local client = vim.lsp.get_client_by_id(ev.data.client_id)
  if not client then
    return
  end

  setup_keymaps(client, ev.buf)

  if client:supports_method("textDocument/completion", ev.buf) then
    setup_completion(ev.buf)
    vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
  end
end

vim.api.nvim_create_autocmd("LspAttach", { callback = on_attach })

require("mason").setup({
  -- Keep startup offline. Refresh the registry with :MasonUpdate.
  registry_cache = { refresh = false },
})
require("mason-lspconfig").setup()
