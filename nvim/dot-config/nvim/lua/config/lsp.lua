-- lua/config/lsp.lua
-- Single source of truth for WHICH servers and tools exist.
-- Per-server settings live in after/lsp/<name>.lua
return {
  servers = {
    'clangd',
    'cssls',
    'html',
    'tailwindcss',
    'emmet_ls',
    'bashls',
    'lua_ls',
    'pyright',
    'marksman',
    'rust_analyzer',
  },
  tools = {
    'stylua',
    'clang-format',
    'ruff',
    'shfmt',
    'prettierd',
  },
}
