vim.treesitter.language.register("markdown", "mdx")

require("nvim-ts-autotag").setup({ opts = { enable_rename = false } })

vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if not lang or not vim.treesitter.language.add(lang) then
      return
    end

    if vim.treesitter.query.get(lang, "highlights") then
      vim.treesitter.start(ev.buf, lang)
    end

    if vim.treesitter.query.get(lang, "indents") then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      local undo = vim.b[ev.buf].undo_indent
      vim.b[ev.buf].undo_indent = (undo and undo .. " | " or "") .. "setlocal indentexpr<"
    end
  end,
})

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      vim.cmd.TSUpdate()
    end
  end,
})
