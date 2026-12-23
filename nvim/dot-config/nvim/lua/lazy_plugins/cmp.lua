-- lua/lazy_plugins/cmp.lua
-- Copilot sources removed. LSP + snippets + path + emmet remain.
return {
  'hrsh7th/nvim-cmp',
  event = 'InsertEnter',
  dependencies = {
    'dcampos/cmp-emmet-vim',
    'hrsh7th/cmp-nvim-lsp',
    'hrsh7th/cmp-path',
    'saadparwaiz1/cmp_luasnip',
    'rafamadriz/friendly-snippets',
    {
      'L3MON4D3/LuaSnip',
      build = (function()
        if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
          return
        end
        return 'make install_jsregexp'
      end)(),
    },
  },
  config = function()
    local cmp = require 'cmp'
    local luasnip = require 'luasnip'
    luasnip.config.setup {}
    require('luasnip.loaders.from_vscode').lazy_load()
    cmp.setup {
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      completion = { completeopt = 'menu,menuone,noinsert' },

      mapping = cmp.mapping.preset.insert {
        ['<C-n>'] = cmp.mapping.select_next_item(),
        ['<C-p>'] = cmp.mapping.select_prev_item(),
        ['<C-b>'] = cmp.mapping.scroll_docs(-4),
        ['<C-f>'] = cmp.mapping.scroll_docs(4),
        ['<C-y>'] = cmp.mapping.confirm { select = true },
        ['<C-Space>'] = cmp.mapping.complete {},

        ['<C-l>'] = cmp.mapping(function()
          if luasnip.expand_or_locally_jumpable() then
            luasnip.expand_or_jump()
          end
        end, { 'i', 's' }),

        ['<C-h>'] = cmp.mapping(function()
          if luasnip.locally_jumpable(-1) then
            luasnip.jump(-1)
          end
        end, { 'i', 's' }),
      },

      sources = {
        { name = 'lazydev', group_index = 0 },
        { name = 'nvim_lsp', group_index = 2 },
        { name = 'luasnip', group_index = 2 },
        { name = 'path', group_index = 2 },
        { name = 'emmet_vim', group_index = 2 },
      },

      formatting = {
        format = function(entry, vim_item)
          local menu_icon = {
            lazydev = '[Dev]',
            nvim_lsp = '[LSP]',
            emmet_vim = '[Emmet]',
            luasnip = '[Snip]',
            path = '[Path]',
          }
          vim_item.menu = menu_icon[entry.source.name]
          return vim_item
        end,
      },
    }

    vim.keymap.set({ 'i', 's' }, '<Tab>', function()
      if luasnip.locally_jumpable(1) then
        luasnip.jump(1)
      else
        return '<Tab>'
      end
    end, { silent = true, expr = true, desc = 'Snippet: next placeholder' })

    vim.keymap.set({ 'i', 's' }, '<S-Tab>', function()
      if luasnip.locally_jumpable(-1) then
        luasnip.jump(-1)
      else
        return '<S-Tab>'
      end
    end, { silent = true, expr = true, desc = 'Snippet: previous placeholder' })
  end,
}
