-- lua/lazy_plugins/diffview.lua
-- Whole-session review. After an agent run touches nine files, `<leader>gd`
-- shows every change in one navigable view instead of nine buffer switches.
return {
  'sindrets/diffview.nvim',
  cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory', 'DiffviewToggleFiles' },
  keys = {
    { '<leader>gd', '<cmd>DiffviewOpen<cr>',              desc = '[G]it: [D]iff working tree' },
    { '<leader>gD', '<cmd>DiffviewClose<cr>',             desc = '[G]it: close [D]iffview' },
    { '<leader>gh', '<cmd>DiffviewFileHistory %<cr>',     desc = '[G]it: [H]istory of this file' },
    { '<leader>gH', '<cmd>DiffviewFileHistory<cr>',       desc = '[G]it: [H]istory of repo' },
  },
  opts = {
    enhanced_diff_hl = true,
    view = {
      merge_tool = { layout = 'diff3_mixed' },
    },
    keymaps = {
      view = { { 'n', 'q', '<cmd>DiffviewClose<cr>', { desc = 'Close Diffview' } } },
      file_panel = { { 'n', 'q', '<cmd>DiffviewClose<cr>', { desc = 'Close Diffview' } } },
    },
  },
}
