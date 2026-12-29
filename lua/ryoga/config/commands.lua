local languages = require("ryoga.languages")

local function install_parsers(parsers)
  if #parsers == 0 then
    return
  end

  if vim.fn.executable("tree-sitter") == 0 then
    vim.notify("Skipping parsers: tree-sitter CLI not found", vim.log.levels.WARN)
    return
  end

  vim.cmd.TSInstall(parsers)
end

local function install_tools(tools)
  local registry = require("mason-registry")
  local missing = vim.tbl_filter(function(tool)
    return not registry.is_installed(tool)
  end, tools)

  if #missing == 0 then
    return
  end

  -- Mason otherwise forwards successful archive extraction logs to Neovim's error stream.
  table.insert(missing, 1, "--quiet")
  if #registry.get_all_package_names() > 0 then
    vim.cmd.MasonInstall(missing)
    return
  end

  registry.update(vim.schedule_wrap(function(success)
    if success then
      vim.cmd.MasonInstall(missing)
    else
      vim.notify("Mason registry update failed. See :MasonLog", vim.log.levels.ERROR)
    end
  end))
end

local function install_languages(opts)
  local names = opts.fargs
  if #names == 0 then
    names = { vim.bo.filetype }
  end

  local parsers, tools = {}, {}
  for _, name in ipairs(names) do
    local lang = languages[name]
    if not lang then
      local msg = name == "" and "No filetype detected" or "Unknown language: " .. name
      vim.notify(msg .. ". Use :LangInstall <Tab> to list languages.", vim.log.levels.WARN)
      return
    end

    vim.list_extend(parsers, lang.treesitter or {})
    vim.list_extend(tools, lang.mason)
  end

  install_parsers(vim.list.unique(parsers))
  install_tools(vim.list.unique(tools))
end

vim.api.nvim_create_user_command("LangInstall", install_languages, {
  desc = "Install Tree-sitter parsers and Mason tools for languages or the current filetype",
  nargs = "*",
  complete = function(prefix)
    return vim.tbl_filter(function(name)
      return vim.startswith(name, prefix)
    end, vim.fn.sort(vim.tbl_keys(languages)))
  end,
})
