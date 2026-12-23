-- lua/lazy_plugins/claudecode.lua
-- The agent. Runs a WebSocket MCP server inside Neovim that the `claude` CLI
-- connects to -- same protocol as the official VS Code extension. Claude sees
-- your buffer and selection live, and proposes edits as native Neovim diffs.
return {
  'coder/claudecode.nvim',
  dependencies = { 'folke/snacks.nvim' },
  config = true,
  cmd = {
    'ClaudeCode',
    'ClaudeCodeFocus',
    'ClaudeCodeSelectModel',
    'ClaudeCodeAdd',
    'ClaudeCodeSend',
    'ClaudeCodeSendText',
    'ClaudeCodeTreeAdd',
    'ClaudeCodeStatus',
    'ClaudeCodeStart',
    'ClaudeCodeStop',
    'ClaudeCodeDiffAccept',
    'ClaudeCodeDiffDeny',
    'ClaudeCodeCloseAllDiffs',
  },
  keys = {
    { '<leader>a',  nil,                              desc = '[A]I / Claude Code' },
    { '<leader>ac', '<cmd>ClaudeCode<cr>',            desc = 'Claude: Toggle' },
    { '<leader>af', '<cmd>ClaudeCodeFocus<cr>',       desc = 'Claude: [F]ocus' },
    { '<leader>ar', '<cmd>ClaudeCode --resume<cr>',   desc = 'Claude: [R]esume session' },
    { '<leader>aC', '<cmd>ClaudeCode --continue<cr>', desc = 'Claude: [C]ontinue last' },
    { '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', desc = 'Claude: Select [M]odel' },
    { '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>',       desc = 'Claude: Add current [B]uffer' },
    { '<leader>aq', '<cmd>ClaudeCodeStatus<cr>',      desc = 'Claude: Status' },

    -- Send context
    { '<leader>as', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = 'Claude: [S]end selection' },
    {
      '<leader>as',
      '<cmd>ClaudeCodeTreeAdd<cr>',
      desc = 'Claude: Add file from explorer',
      ft = { 'snacks_picker_list', 'netrw', 'oil', 'NvimTree', 'neo-tree' },
    },

    -- Diff review -- the keys you will actually wear out
    { '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>',   desc = 'Claude: [A]ccept diff' },
    { '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>',     desc = 'Claude: [D]eny diff' },
    { '<leader>aX', '<cmd>ClaudeCodeCloseAllDiffs<cr>', desc = 'Claude: Close all pending diffs' },
  },
  opts = {
    -- Claude terminal lives on the right, and shrinks while you review a diff
    -- so the diff gets the screen real estate.
    terminal = {
      split_side = 'right',
      split_width_percentage = 0.35,
      diff_split_width_percentage = 0.22,
      provider = 'snacks',
      auto_close = false, -- keep the pane around so scrollback survives
    },

    diff_opts = {
      layout = 'vertical',
      keep_terminal_focus = false,
      auto_resize_terminal = true,
    },

    -- Anchor the agent to the repo root rather than whatever buffer you are in.
    git_repo_cwd = true,

    track_selection = true,
    log_level = 'info',
  },
}
