local languages = {
  astro = {
    treesitter = { "astro", "css", "javascript", "typescript" },
    mason = { "astro-language-server" },
    lsp = { "astro" },
  },
  bash = {
    treesitter = { "bash" },
    mason = { "bash-language-server", "shellcheck", "shfmt" },
    lsp = { "bashls" },
    formatter = "shfmt",
  },
  c = {
    mason = { "clangd" },
    lsp = { "clangd" },
  },
  cmake = {
    treesitter = { "cmake" },
    mason = { "neocmakelsp" },
    lsp = { "neocmake" },
  },
  cpp = {
    treesitter = { "cpp" },
    mason = { "clangd" },
    lsp = { "clangd" },
  },
  css = {
    treesitter = { "css", "scss" },
    mason = { "css-lsp" },
    lsp = { "cssls" },
    formatter = "prettier",
  },
  dockerfile = {
    treesitter = { "dockerfile" },
    mason = { "docker-language-server" },
    lsp = { "docker_language_server" },
  },
  go = {
    treesitter = { "go", "gomod", "gosum", "gowork" },
    mason = { "gopls" },
    lsp = { "gopls" },
  },
  html = {
    treesitter = { "html", "css", "javascript" },
    mason = { "html-lsp" },
    lsp = { "html" },
    formatter = "prettier",
  },
  json = {
    treesitter = { "json" },
    mason = { "json-lsp" },
    lsp = { "jsonls" },
  },
  lua = {
    treesitter = { "luap" },
    mason = { "lua-language-server", "stylua" },
    lsp = { "lua_ls" },
    formatter = "stylua",
  },
  markdown = {
    mason = { "marksman" },
    lsp = { "marksman" },
  },
  mdx = {
    mason = { "mdx-analyzer" },
    lsp = { "mdx_analyzer" },
    formatter = "prettier",
  },
  python = {
    treesitter = { "python" },
    mason = { "basedpyright", "ruff" },
    lsp = { "basedpyright", "ruff" },
    formatter = "ruff_format",
  },
  rust = {
    treesitter = { "rust" },
    mason = { "rust-analyzer" },
    lsp = { "rust_analyzer" },
  },
  sql = {
    treesitter = { "sql" },
    mason = { "sqls" },
    lsp = { "sqls" },
  },
  toml = {
    treesitter = { "toml" },
    mason = { "tombi" },
    lsp = { "tombi" },
  },
  typescript = {
    treesitter = { "javascript", "typescript", "tsx", "jsdoc" },
    mason = { "typescript-language-server" },
    lsp = { "ts_ls" },
    formatter = "prettier",
  },
  typst = {
    treesitter = { "typst" },
    mason = { "tinymist" },
    lsp = { "tinymist" },
  },
  veryl = {
    mason = { "veryl-ls" },
    lsp = { "veryl_ls" },
  },
  yaml = {
    treesitter = { "yaml" },
    mason = { "yaml-language-server" },
    lsp = { "yamlls" },
  },
  zig = {
    treesitter = { "zig" },
    mason = { "zls" },
    lsp = { "zls" },
  },
}

languages.gomod = languages.go
languages.gosum = languages.go
languages.gowork = languages.go
languages.javascript = languages.typescript
languages.javascriptreact = languages.typescript
languages.jsonc = languages.json
languages.scss = languages.css
languages.sh = languages.bash
languages.typescriptreact = languages.typescript

return languages
