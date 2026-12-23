-- lua/lazy_plugins/conform.lua
-- Format on save. Agent output arrives in whatever style the model felt like;
-- this normalises it so your diffs show logic changes, not whitespace noise.
return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>cf',
      function() require('conform').format({ async = true, lsp_format = 'fallback' }) end,
      mode = { 'n', 'v' },
      desc = '[C]ode: [F]ormat buffer',
    },
  },
  opts = {
    notify_on_error = false,

    formatters_by_ft = {
      lua        = { 'stylua' },
      c          = { 'clang-format' },
      cpp        = { 'clang-format' },
      python     = { 'ruff_format', 'ruff_organize_imports' },
      rust       = { 'rustfmt' },
      sh         = { 'shfmt' },
      bash       = { 'shfmt' },
      terraform  = { 'terraform_fmt' },
      javascript = { 'prettierd', 'prettier', stop_after_first = true },
      typescript = { 'prettierd', 'prettier', stop_after_first = true },
      javascriptreact = { 'prettierd', 'prettier', stop_after_first = true },
      typescriptreact = { 'prettierd', 'prettier', stop_after_first = true },
      css        = { 'prettierd', 'prettier', stop_after_first = true },
      html       = { 'prettierd', 'prettier', stop_after_first = true },
      json       = { 'prettierd', 'prettier', stop_after_first = true },
      yaml       = { 'prettierd', 'prettier', stop_after_first = true },
      markdown   = { 'prettierd', 'prettier', stop_after_first = true },
    },

    format_on_save = function(bufnr)
      -- Never reformat a Claude diff proposal buffer -- those use buftype
      -- 'acwrite', and `:w` on them means "accept", not "save a file".
      if vim.bo[bufnr].buftype == 'acwrite' then return end

      local bufname = vim.api.nvim_buf_get_name(bufnr)
      if bufname:match('%(proposed%)') or bufname:match('%(NEW FILE') then return end

      -- Escape hatch: `:FormatOff` (see command below) or a big vendored tree.
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then return end

      return { timeout_ms = 1000, lsp_format = 'fallback' }
    end,
  },
  init = function()
    -- Toggle autoformat when you need the agent's raw output untouched.
    vim.api.nvim_create_user_command('FormatOff', function(args)
      if args.bang then
        vim.b.disable_autoformat = true
      else
        vim.g.disable_autoformat = true
      end
    end, { desc = 'Disable format-on-save (! for this buffer only)', bang = true })

    vim.api.nvim_create_user_command('FormatOn', function()
      vim.b.disable_autoformat = false
      vim.g.disable_autoformat = false
    end, { desc = 'Re-enable format-on-save' })
  end,
}
