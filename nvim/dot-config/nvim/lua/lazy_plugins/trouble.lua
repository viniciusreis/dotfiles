-- lua/lazy_plugins/trouble.lua
-- "Did that refactor break anything?" in one keystroke. A persistent,
-- navigable diagnostics list beats hunting for red squiggles by hand.
return {
  'folke/trouble.nvim',
  cmd = 'Trouble',
  opts = {
    focus = true,
    auto_close = true,
  },
  keys = {
    { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>',                        desc = 'Diagnostics (workspace)' },
    { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>',           desc = 'Diagnostics (buffer)' },
    { '<leader>xs', '<cmd>Trouble symbols toggle focus=false<cr>',                desc = '[S]ymbols outline' },
    { '<leader>xr', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', desc = 'LSP [R]eferences / definitions' },
    { '<leader>xl', '<cmd>Trouble loclist toggle<cr>',                            desc = '[L]ocation list' },
    { '<leader>xq', '<cmd>Trouble qflist toggle<cr>',                             desc = '[Q]uickfix list' },
    { '<leader>xt', '<cmd>Trouble todo toggle<cr>',                               desc = '[T]ODOs' },
  },
}
