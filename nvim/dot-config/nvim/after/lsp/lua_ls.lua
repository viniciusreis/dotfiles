-- after/lsp/lua_ls.lua
return {
  settings = {
    Lua = {
      diagnostics = { globals = { 'vim', 'Snacks' } },
      completion = { callSnippet = 'Replace' },
      telemetry = { enable = false },
      workspace = { checkThirdParty = false },
    },
  },
}
