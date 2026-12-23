-- lua/lazy_plugins/persistence.lua
-- Agent sessions span days. Reopen the project and get your windows, buffers
-- and layout back instead of rebuilding them every morning.
return {
  'folke/persistence.nvim',
  event = 'BufReadPre',
  opts = {},
  keys = {
    { '<leader>qs', function() require('persistence').load() end,                desc = 'Restore [S]ession for cwd' },
    { '<leader>ql', function() require('persistence').load({ last = true }) end, desc = 'Restore [L]ast session' },
    { '<leader>qd', function() require('persistence').stop() end,                desc = '[D]on\'t save this session' },
  },
}
