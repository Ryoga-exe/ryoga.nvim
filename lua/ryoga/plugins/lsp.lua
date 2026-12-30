require("ryoga.utils.diagnostics").setup()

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
end

local function on_attach(ev)
  local client = vim.lsp.get_client_by_id(ev.data.client_id)
  if not client then
    return
  end

  setup_keymaps(client, ev.buf)

  if client:supports_method("textDocument/completion", ev.buf) then
    require("ryoga.utils.completion").enable(client.id, ev.buf)
  end
end

vim.api.nvim_create_autocmd("LspAttach", { callback = on_attach })

require("mason").setup({
  -- Keep startup offline. Refresh the registry with :MasonUpdate.
  registry_cache = { refresh = false },
})

local servers = {}
for _, lang in pairs(require("ryoga.languages")) do
  vim.list_extend(servers, lang.lsp or {})
end

require("mason-lspconfig").setup({
  automatic_enable = vim.list.unique(servers),
})
