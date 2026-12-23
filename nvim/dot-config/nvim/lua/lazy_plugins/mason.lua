-- lua/plugins/mason.lua
return {
  'mason-org/mason.nvim',
  dependencies = {
    'mason-org/mason-lspconfig.nvim',
    'WhoIsSethDaniel/mason-tool-installer.nvim',
  },
  config = function()
    local lsp = require 'config.lsp'
    require('mason').setup()
    require('mason-tool-installer').setup { ensure_installed = lsp.tools }
    require('mason-lspconfig').setup {
      ensure_installed = lsp.servers,
      automatic_enable = false, --lspconfig.lua calls vim.lsp.enable explicitly
    }
  end,
}
