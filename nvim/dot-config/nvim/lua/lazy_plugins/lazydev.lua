-- lua/lazy_plugins/lazydev.lua
-- Gives lua_ls the Neovim API and plugin types while editing this config,
-- loaded on demand rather than eagerly.
return {
  'folke/lazydev.nvim',
  ft = 'lua',
  opts = {
    library = {
      -- luv types, pulled in only when a file mentions vim.uv
      { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
    },
  },
}
