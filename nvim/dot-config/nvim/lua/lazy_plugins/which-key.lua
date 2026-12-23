-- lua/lazy_plugins/which-key.lua
-- With this many prefixes you will not remember them all. This turns the
-- config into something discoverable instead of something you memorise.
return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    preset = 'modern',
    delay = 400,
    spec = {
      { '<leader>a', group = 'AI / Claude Code' },
      { '<leader>c', group = 'Code' },
      { '<leader>d', group = 'Debug (DAP)' },
      { '<leader>g', group = 'Git' },
      { '<leader>n', group = 'Notifications / nohl' },
      { '<leader>q', group = 'Session' },
      { '<leader>s', group = 'Search / Splits' },
      { '<leader>t', group = 'Tabs' },
      { '<leader>w', group = 'Workspace' },
      { '<leader>x', group = 'Diagnostics (Trouble)' },
      { '[', group = 'Previous' },
      { ']', group = 'Next' },
    },
  },
  keys = {
    {
      '<leader>?',
      function() require('which-key').show({ global = false }) end,
      desc = 'Buffer local keymaps',
    },
  },
}
