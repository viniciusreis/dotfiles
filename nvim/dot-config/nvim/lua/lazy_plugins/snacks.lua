-- lua/lazy_plugins/snacks.lua
-- Pulled in as a claudecode.nvim dependency anyway, so we may as well use the
-- rest of it. Explorer replaces netrw, notifier makes agent/LSP messages
-- readable, bigfile keeps generated 10k-line files from freezing the editor.
return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile   = { enabled = true }, -- don't choke on huge generated files
    quickfile = { enabled = true },
    indent    = { enabled = true },
    scope     = { enabled = true },
    input     = { enabled = true }, -- prettier vim.ui.input (LSP rename, etc.)
    words     = { enabled = true },
    scratch   = { enabled = true },
    notifier  = { enabled = true, timeout = 3000 },

    -- Picker is required for the explorer. Telescope still owns search;
    -- this is here for the file tree and for ClaudeCodeTreeAdd support.
    picker   = { enabled = true },
    explorer = { enabled = true },

    styles = {
      notification = { wo = { wrap = true } },
    },
  },
  keys = {
    { '<leader>pv', function() Snacks.explorer() end,           desc = 'File Explorer' },
    { '<leader>gl', function() Snacks.lazygit() end,            desc = '[G]it: [L]azygit' },
    { '<leader>gB', function() Snacks.gitbrowse() end,          desc = '[G]it: [B]rowse in web', mode = { 'n', 'v' } },
    { '<leader>.',  function() Snacks.scratch() end,            desc = 'Toggle scratch buffer' },
    { '<leader>bd', function() Snacks.bufdelete() end,          desc = '[B]uffer [D]elete' },
    { '<leader>nd', function() Snacks.notifier.hide() end,      desc = '[N]otifications: [D]ismiss' },
    { '<leader>nl', function() Snacks.notifier.show_history() end, desc = '[N]otifications: [L]og' },
  },
}
