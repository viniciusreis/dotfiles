-- lua/lazy_plugins/undotree.lua
-- The panic button. When an agent run goes sideways, `u` isn't enough -- you
-- need to see the tree and jump to a known-good state. Pairs with the
-- `undofile = true` you already have in options.lua.
return {
  'mbbill/undotree',
  cmd = { 'UndotreeToggle', 'UndotreeShow' },
  keys = {
    { '<leader>u', '<cmd>UndotreeToggle<cr>', desc = 'Toggle [U]ndotree' },
  },
  init = function()
    vim.g.undotree_WindowLayout = 2
    vim.g.undotree_SplitWidth = 34
    vim.g.undotree_SetFocusWhenToggle = 1
    vim.g.undotree_ShortIndicators = 1
  end,
}
