-- lua/lazy_plugins/lspconfig.lua
return {
  'neovim/nvim-lspconfig',
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = {
    'mason-org/mason.nvim',
    'mason-org/mason-lspconfig.nvim',
    'hrsh7th/cmp-nvim-lsp',
  },
  config = function()
    local lsp = require 'config.lsp'

    vim.lsp.config('*', {
      capabilities = require('cmp_nvim_lsp').default_capabilities(),
    })

    vim.lsp.enable(lsp.servers)

    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('UserLspAttach', { clear = true }),
      callback = function(args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        local bufnr = args.buf
        local builtin = require 'telescope.builtin'

        local function map(keys, fn, desc)
          vim.keymap.set('n', keys, fn, { buffer = bufnr, desc = 'LSP: ' .. desc })
        end

        map('gd', builtin.lsp_definitions, '[G]oto [D]efinition')
        map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
        map('grr', builtin.lsp_references, '[G]oto [R]eferences')
        map('gI', builtin.lsp_implementations, '[G]oto [I]mplementation')
        map('<leader>D', builtin.lsp_type_definitions, 'Type [D]efinition')
        map('<leader>ds', builtin.lsp_document_symbols, '[D]ocument [S]ymbols')
        map('<leader>ws', builtin.lsp_workspace_symbols, '[W]orkspace [S]ymbols')
        map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
        map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')

        -- Call hierarchy -- "who calls this?" / "what does this call?"
        map('<leader>ci', vim.lsp.buf.incoming_calls, 'Incoming calls')
        map('<leader>co', vim.lsp.buf.outgoing_calls, 'Outgoing calls')

        -- Type hierarchy
        map('<leader>ct', function()
          vim.lsp.buf.typehierarchy 'subtypes'
        end, 'Subtypes')
        map('<leader>cT', function()
          vim.lsp.buf.typehierarchy 'supertypes'
        end, 'Supertypes')

        -- Inlay hints: .clangd already advertises them, Neovim has to display them.
        if client:supports_method 'textDocument/inlayHint' then
          vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
          map('<leader>ch', function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = bufnr }, { bufnr = bufnr })
          end, 'Toggle inlay [H]ints')
        end

        if client.name == 'clangd' then
          map('<F4>', function()
            client:request('textDocument/switchSourceHeader', { uri = vim.uri_from_bufnr(bufnr) }, function(err, result)
              if err or not result or result == '' then
                vim.notify('No matching source/header', vim.log.levels.INFO)
                return
              end
              vim.cmd.edit(vim.uri_to_fname(result))
            end, bufnr)
          end, 'Switch source/header')
        end

        if client:supports_method 'textDocument/documentHighlight' then
          local hl = vim.api.nvim_create_augroup('UserLspHighlight', { clear = false })
          vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
            buffer = bufnr,
            group = hl,
            callback = vim.lsp.buf.document_highlight,
          })
          vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
            buffer = bufnr,
            group = hl,
            callback = vim.lsp.buf.clear_references,
          })
        end
      end,
    })
  end,
}
