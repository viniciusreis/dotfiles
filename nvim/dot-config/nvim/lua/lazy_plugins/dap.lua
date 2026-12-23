local _ = vim.apo.nvim_create_autocmd

-- lua/lazy_plugins/dap.lua
return {
  'mfussenegger/nvim-dap',
  dependencies = {
    'nvim-neotest/nvim-nio',
    {
      'jay-babu/mason-nvim-dap.nvim',
      dependencies = { 'mason-org/mason.nvim' },
      opts = {
        ensure_installed = { 'cpptools', 'codelldb' },
        handlers = {}, -- empty table = use the default handler for every adapter
      },
    },
    {
      'rcarriga/nvim-dap-ui',
      opts = {
        icons = { expanded = '▾', collapsed = '▸', current_frame = '▸' },
        controls = {
          enabled = true,
          element = 'repl',
          icons = {
            pause = '⏸',
            play = '▶',
            step_into = '⏎',
            step_over = '⏭',
            step_out = '⏮',
            step_back = 'b',
            run_last = '▶▶',
            terminate = '⏹',
          },
        },
        layouts = {
          { elements = { 'scopes', 'breakpoints', 'stacks', 'watches' }, size = 40, position = 'left' },
          { elements = { 'repl', 'console' }, size = 10, position = 'bottom' },
        },
      },
    },
  },

  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    -- NOTE: no dapui.setup() here. The dependency spec's `opts` already ran it.

    dap.listeners.after.event_initialized['dapui_config'] = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated['dapui_config'] = function()
      dapui.close()
    end
    dap.listeners.before.event_exited['dapui_config'] = function()
      dapui.close()
    end

    -- Breakpoint signs
    vim.fn.sign_define('DapBreakpoint', { text = '●', texthl = 'DiagnosticError' })
    vim.fn.sign_define('DapBreakpointCondition', { text = '◆', texthl = 'DiagnosticWarn' })
    vim.fn.sign_define('DapLogPoint', { text = '◆', texthl = 'DiagnosticInfo' })
    vim.fn.sign_define('DapBreakpointRejected', { text = '○', texthl = 'DiagnosticHint' })
    vim.fn.sign_define('DapStopped', { text = '▶', texthl = 'DiagnosticOk', linehl = 'Visual' })

    -- Prefill the prompt with the out-of-source build dir, not the source tree.
    local function pick_executable()
      local root = vim.fs.root(0, { 'CMakeLists.txt', '.git' }) or vim.fn.getcwd()
      local guess = vim.fs.joinpath(vim.fn.fnamemodify(root, ':h'), 'build', vim.fn.fnamemodify(root, ':t')) .. '/'
      return vim.fn.input('Path to executable: ', guess, 'file')
    end

    -- Both adapters configured, so you can compare them on the same binary.
    -- nvim-dap will ask which one when you hit <leader>dc.
    dap.configurations.cpp = {
      {
        name = 'Launch (codelldb)',
        type = 'codelldb',
        request = 'launch',
        program = pick_executable,
        cwd = '${workspaceFolder}',
        stopOnEntry = false,
        terminal = 'integrated',
      },
      {
        name = 'Launch (cppdbg / gdb)',
        type = 'cppdbg',
        request = 'launch',
        program = pick_executable,
        cwd = '${workspaceFolder}',
        stopAtEntry = false,
        setupCommands = {
          {
            text = '-enable-pretty-printing',
            description = 'enable gdb pretty printing',
            ignoreFailures = false,
          },
        },
      },
    }
    dap.configurations.c = dap.configurations.cpp

    local map = vim.keymap.set

    -- Leader maps
    map('n', '<leader>db', dap.toggle_breakpoint, { desc = '[D]ebug: Toggle [B]reakpoint' })
    map('n', '<leader>dB', function()
      dap.set_breakpoint(vim.fn.input 'Breakpoint condition: ')
    end, { desc = '[D]ebug: Conditional [B]reakpoint' })
    map('n', '<leader>dp', function()
      dap.set_breakpoint(nil, nil, vim.fn.input 'Log point message: ')
    end, { desc = '[D]ebug: Log [P]oint' })
    map('n', '<leader>dc', dap.continue, { desc = '[D]ebug: [C]ontinue' })
    map('n', '<leader>di', dap.step_into, { desc = '[D]ebug: Step [I]nto' })
    map('n', '<leader>do', dap.step_over, { desc = '[D]ebug: Step [O]ver' })
    map('n', '<leader>dO', dap.step_out, { desc = '[D]ebug: Step [O]ut' })
    map('n', '<leader>dr', dap.repl.open, { desc = '[D]ebug: Open [R]EPL' })
    map('n', '<leader>dl', dap.run_last, { desc = '[D]ebug: [L]aunch Last' })
    map('n', '<leader>du', dapui.toggle, { desc = '[D]ebug: Toggle [U]I' })
    map('n', '<leader>dt', dap.terminate, { desc = '[D]ebug: [T]erminate' })
    map({ 'n', 'v' }, '<leader>de', function()
      --@diagnostic disable-next-line: missing-fields
      dapui.eval(nil, { enter = true })
    end, { desc = '[D]ebug: [E]val expression' })

    -- IDE-standard function keys, for muscle memory from other editors.
    map('n', '<F5>', dap.continue, { desc = 'Debug: Continue' })
    map('n', '<S-F5>', dap.terminate, { desc = 'Debug: Terminate' })
    map('n', '<F9>', dap.toggle_breakpoint, { desc = 'Debug: Toggle breakpoint' })
    map('n', '<F10>', dap.step_over, { desc = 'Debug: Step over' })
    map('n', '<F11>', dap.step_into, { desc = 'Debug: Step into' })
    map('n', '<S-F11>', dap.step_out, { desc = 'Debug: Step out' })
  end,
}
