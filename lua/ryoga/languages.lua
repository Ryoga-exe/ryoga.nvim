local languages = {
  astro = {
    treesitter = { "astro", "css", "javascript", "typescript" },
    mason = { "astro-language-server" },
  },
  bash = {
    treesitter = { "bash" },
    mason = { "bash-language-server", "shellcheck", "shfmt" },
    formatter = "shfmt",
  },
  c = {
    mason = { "clangd" },
  },
  cmake = {
    treesitter = { "cmake" },
    mason = { "neocmakelsp" },
  },
  cpp = {
    treesitter = { "cpp" },
    mason = { "clangd" },
  },
  css = {
    treesitter = { "css", "scss" },
    mason = { "css-lsp" },
    formatter = "prettier",
  },
  dockerfile = {
    treesitter = { "dockerfile" },
    mason = { "docker-language-server" },
  },
  go = {
    treesitter = { "go", "gomod", "gosum", "gowork" },
    mason = { "gopls" },
  },
  html = {
    treesitter = { "html", "css", "javascript" },
    mason = { "html-lsp" },
    formatter = "prettier",
  },
  json = {
    treesitter = { "json" },
    mason = { "json-lsp" },
  },
  lua = {
    treesitter = { "luap" },
    mason = { "lua-language-server", "stylua" },
    formatter = "stylua",
  },
  markdown = {
    mason = { "marksman" },
  },
  mdx = {
    mason = { "mdx-analyzer" },
    formatter = "prettier",
  },
  python = {
    treesitter = { "python" },
    mason = { "basedpyright", "ruff" },
    formatter = "ruff_format",
  },
  rust = {
    treesitter = { "rust" },
    mason = { "rust-analyzer" },
  },
  sql = {
    treesitter = { "sql" },
    mason = { "sqls" },
  },
  toml = {
    treesitter = { "toml" },
    mason = { "tombi" },
  },
  typescript = {
    treesitter = { "javascript", "typescript", "tsx", "jsdoc" },
    mason = { "typescript-language-server" },
    formatter = "prettier",
  },
  typst = {
    treesitter = { "typst" },
    mason = { "tinymist" },
  },
  veryl = {
    mason = { "veryl-ls" },
  },
  yaml = {
    treesitter = { "yaml" },
    mason = { "yaml-language-server" },
  },
  zig = {
    treesitter = { "zig" },
    mason = { "zls" },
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
