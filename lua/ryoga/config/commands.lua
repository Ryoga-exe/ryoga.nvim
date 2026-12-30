vim.api.nvim_create_user_command("LangInstall", function(opts)
  require("ryoga.utils.install").languages(opts.fargs)
end, {
  desc = "Install Tree-sitter parsers and Mason tools for languages or the current filetype",
  nargs = "*",
  complete = function(prefix)
    local languages = require("ryoga.languages")
    return vim.tbl_filter(function(name)
      return vim.startswith(name, prefix)
    end, vim.fn.sort(vim.tbl_keys(languages)))
  end,
})
