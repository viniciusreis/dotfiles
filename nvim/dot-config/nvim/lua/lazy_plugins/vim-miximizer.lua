-- lua/lazy_plugins/vim-miximizer.lua
return {
  'szw/vim-maximizer',
  init = function()
    vim.g.maximizer_set_default_key_mappings = 0
  end,
}
