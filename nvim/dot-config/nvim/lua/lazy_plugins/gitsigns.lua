-- lua/lazy_plugins/gitsigns.lua
-- Hunk-level review. When Claude touches six things and you only want four,
-- this is how you stage the good ones and reset the rest.
return {
  'lewis6991/gitsigns.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  opts = {
    signs = {
      add          = { text = '+' },
      change       = { text = '~' },
      delete       = { text = '_' },
      topdelete    = { text = '‾' },
      changedelete = { text = '~' },
      untracked    = { text = '┆' },
    },
    current_line_blame = false, -- toggle it with <leader>gb
    current_line_blame_opts = { delay = 300, virt_text_pos = 'eol' },

    on_attach = function(bufnr)
      local gs = require('gitsigns')
      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end

      -- Navigate hunks: ]h / [h walk through what changed.
      map('n', ']h', function()
        if vim.wo.diff then return ']c' end
        vim.schedule(function() gs.nav_hunk('next') end)
        return '<Ignore>'
      end, 'Next git [H]unk')

      map('n', '[h', function()
        if vim.wo.diff then return '[c' end
        vim.schedule(function() gs.nav_hunk('prev') end)
        return '<Ignore>'
      end, 'Previous git [H]unk')

      map('n', '<leader>gs', gs.stage_hunk,       '[G]it: [S]tage hunk')
      map('n', '<leader>gr', gs.reset_hunk,       '[G]it: [R]eset hunk')
      map('v', '<leader>gs', function() gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, '[G]it: [S]tage selection')
      map('v', '<leader>gr', function() gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, '[G]it: [R]eset selection')
      map('n', '<leader>gS', gs.stage_buffer,     '[G]it: [S]tage buffer')
      map('n', '<leader>gR', gs.reset_buffer,     '[G]it: [R]eset buffer')
      map('n', '<leader>gp', gs.preview_hunk,     '[G]it: [P]review hunk')
      map('n', '<leader>gb', gs.toggle_current_line_blame, '[G]it: toggle line [B]lame')
      map('n', '<leader>gu', gs.undo_stage_hunk,  '[G]it: [U]ndo stage hunk')

      -- ih = "in hunk" text object: dih, vih, yih
      map({ 'o', 'x' }, 'ih', gs.select_hunk, 'Select git hunk')
    end,
  },
}
