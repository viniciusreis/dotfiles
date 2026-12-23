-- lua/lazy_plugins/treesitter-context.lua
-- Sticky header showing which function/class/namespace you're inside. You
-- spend a lot of vibe-coding time reading code you didn't write and scrolling
-- through long generated functions; this keeps you oriented.
return {
  'nvim-treesitter/nvim-treesitter-context',
  event = { 'BufReadPost', 'BufNewFile' },
  opts = {
    max_lines = 4,
    multiline_threshold = 2,
    trim_scope = 'outer',
    separator = '─',
  },
  keys = {
    {
      '[c',
      function() require('treesitter-context').go_to_context(vim.v.count1) end,
      desc = 'Jump to [C]ontext (enclosing scope)',
    },
  },
}
