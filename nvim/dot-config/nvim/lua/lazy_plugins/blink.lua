-- lua/lazy_plugins/blink.lua
-- Replaces nvim-cmp and its source plugins. LSP, path, snippets, buffer,
-- cmdline and signature help all ship in this one plugin.
return {
  'saghen/blink.cmp',
  version = '1.*', -- tagged release: downloads a prebuilt fuzzy matcher
  dependencies = {
    'rafamadriz/friendly-snippets',
    {
      'L3MON4D3/LuaSnip',
      version = 'v2.*',
      build = (function()
        if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
          return
        end
        return 'make install_jsregexp'
      end)(),
    },
  },
  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = { preset = 'default' },

    appearance = { nerd_font_variant = 'mono' },

    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 200 },
    },

    -- What we removed a whole plugin to avoid, built in here.
    signature = { enabled = true },

    snippets = { preset = 'luasnip' },

    sources = {
      default = { 'lazydev', 'lsp', 'path', 'snippets', 'buffer' },
      providers = {
        lazydev = {
          name = 'LazyDev',
          module = 'lazydev.integrations.blink',
          score_offset = 100,
        },
      },
    },

    fuzzy = { implementation = 'prefer_rust_with_warning' },
  },
  opts_extend = { 'sources.default' },
}
