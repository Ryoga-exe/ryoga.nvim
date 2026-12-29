local typescript = {
  treesitter = { "javascript", "typescript", "tsx" },
  mason = { "typescript-language-server" },
}

return {
  astro = {
    treesitter = { "astro", "html", "css", "typescript" },
    mason = { "astro-language-server" },
  },
  c = {
    mason = { "clangd", "clang-format" },
  },
  cpp = {
    treesitter = { "cpp" },
    mason = { "clangd", "clang-format" },
  },
  css = {
    treesitter = { "css" },
    mason = { "css-lsp" },
  },
  go = {
    treesitter = { "go" },
    mason = { "gopls" },
  },
  html = {
    treesitter = { "html" },
    mason = { "html-lsp" },
  },
  javascript = typescript,
  javascriptreact = typescript,
  lua = {
    mason = { "lua-language-server", "stylua" },
  },
  mdx = {
    mason = { "mdx-analyzer" },
  },
  python = {
    treesitter = { "python" },
    mason = { "basedpyright", "ruff" },
  },
  typescript = typescript,
  typescriptreact = typescript,
  typst = {
    treesitter = { "typst" },
    mason = { "tinymist" },
  },
  veryl = {
    mason = { "veryl-ls" },
  },
  zig = {
    treesitter = { "zig" },
    mason = { "zls" },
  },
}
