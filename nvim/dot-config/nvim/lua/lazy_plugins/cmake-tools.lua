-- lua/lazy_plugins/cmake-tools.lua
return {
  'Civitasv/cmake-tools.nvim',
  dependencies = { 'nvim-lua/plenary.nvim' },
  ft = { 'c', 'cpp', 'cmake' },
  keys = {
    { '<leader>m', nil, desc = 'C[M]ake' },
    { '<leader>mg', '<cmd>CMakeGenerate<cr>', desc = 'CMake: [G]enerate' },
    { '<leader>mb', '<cmd>CMakeBuild<cr>', desc = 'CMake: [B]uild' },
    { '<leader>mr', '<cmd>CMakeRun<cr>', desc = 'CMake: [R]un' },
    { '<leader>md', '<cmd>CMakeDebug<cr>', desc = 'CMake: [D]ebug' },
    { '<leader>mt', '<cmd>CMakeRunTest<cr>', desc = 'CMake: run [T]ests' },
    { '<leader>ms', '<cmd>CMakeSelectBuildTarget<cr>', desc = 'CMake: [S]elect build target' },
    { '<leader>ml', '<cmd>CMakeSelectLaunchTarget<cr>', desc = 'CMake: select [L]aunch target' },
    { '<leader>mv', '<cmd>CMakeSelectBuildType<cr>', desc = 'CMake: build type ([V]ariant)' },
    { '<leader>mc', '<cmd>CMakeClean<cr>', desc = 'CMake: [C]lean' },
  },
  opts = {
    cmake_command = 'cmake',
    ctest_command = 'ctest',

    -- No CMakePresets.json in these projects, so skip the preset prompt.
    cmake_use_preset = false,

    -- cwd is {workspace}/<project>, so this lands in {workspace}/build/<project>
    -- -- the same path .clangd's CompilationDatabase points at.
    cmake_build_directory = function()
      return '../build/' .. vim.fn.fnamemodify(vim.fn.getcwd(), ':t')
    end,

    cmake_generate_options = { '-DCMAKE_EXPORT_COMPILE_COMMANDS=ON' },
    cmake_build_options = {},

    -- Regenerate whenever CMakeLists.txt is saved. This is what keeps
    -- compile_commands.json fresh, so clangd sees new files and new flags
    -- without you doing anything.
    cmake_regenerate_on_save = true,

    -- Both off on purpose: .clangd already points clangd at the build tree,
    -- so we don't want a stray compile_commands.json symlink in the repo.
    cmake_soft_link_compile_commands = false,
    cmake_compile_commands_from_lsp = false,

    cmake_executor = { name = 'quickfix', opts = { show = 'always' } },
    cmake_runner = { name = 'terminal' },
    cmake_virtual_text_support = true,
    cmake_dap_configuration = {
      name = 'cpp',
      type = 'codelldb',
      request = 'launch',
      stopOnEntry = false,
      runInTerminal = true,
      console = 'integratedTerminal',
    },
  },
}
