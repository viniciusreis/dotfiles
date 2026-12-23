-- lua/config/autocmds.lua
-- Autocommands that make Neovim safe to use alongside an AI agent that edits
-- files on disk behind your back.

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- ---------------------------------------------------------------------------
-- Agent-safe buffer reloading  (THE important one)
-- ---------------------------------------------------------------------------
-- Claude Code writes directly to disk. Neovim only notices when something
-- triggers a `checktime`. Without this, your buffer stays stale and the next
-- `:w` silently overwrites everything the agent just did.
vim.opt.autoread = true

local reload = augroup('AgentAutoReload', { clear = true })

autocmd({ 'FocusGained', 'BufEnter', 'CursorHold', 'CursorHoldI', 'TermClose', 'TermLeave' }, {
  group = reload,
  desc = 'Reload buffers changed on disk (e.g. by Claude Code)',
  callback = function()
    -- checktime errors out in cmdline mode / the cmdwin, so guard it.
    if vim.fn.mode() ~= 'c' and vim.fn.getcmdwintype() == '' then
      vim.cmd.checktime()
    end
  end,
})

autocmd('FileChangedShellPost', {
  group = reload,
  desc = 'Tell me when a buffer got reloaded underneath me',
  callback = function()
    vim.notify('Buffer reloaded from disk', vim.log.levels.WARN, { title = 'File changed' })
  end,
})

-- ---------------------------------------------------------------------------
-- Quality of life
-- ---------------------------------------------------------------------------
autocmd('TextYankPost', {
  group = augroup('HighlightYank', { clear = true }),
  desc = 'Briefly highlight yanked text',
  callback = function()
    vim.hl.on_yank({ higroup = 'IncSearch', timeout = 150 })
  end,
})

autocmd('BufReadPost', {
  group = augroup('RestoreCursor', { clear = true }),
  desc = 'Reopen files at the last cursor position',
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

autocmd('BufWritePre', {
  group = augroup('MkdirOnSave', { clear = true }),
  desc = 'Create missing parent directories on save',
  callback = function(args)
    if args.match:match('^%w%w+://') then return end
    vim.fn.mkdir(vim.fn.fnamemodify(vim.uv.fs_realpath(args.match) or args.match, ':p:h'), 'p')
  end,
})

-- Terminal buffers: no line numbers, straight into insert mode.
autocmd('TermOpen', {
  group = augroup('TerminalSettings', { clear = true }),
  desc = 'Sane defaults for terminal buffers',
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = 'no'
  end,
})
