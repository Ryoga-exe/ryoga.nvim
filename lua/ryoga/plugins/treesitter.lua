vim.treesitter.language.register("markdown", "mdx")

require("nvim-ts-autotag").setup({ opts = { enable_rename = false } })

vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if lang and vim.treesitter.language.add(lang) and vim.treesitter.query.get(lang, "highlights") then
      vim.treesitter.start(ev.buf, lang)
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
