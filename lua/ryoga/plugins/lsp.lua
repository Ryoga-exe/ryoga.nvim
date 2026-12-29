vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/completion", ev.buf) then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})

require("mason").setup({
  -- Keep startup offline. Refresh the registry with :MasonUpdate.
  registry_cache = { refresh = false },
})
require("mason-lspconfig").setup()
