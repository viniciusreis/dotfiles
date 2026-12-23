-- after/lsp/clangd.lua
return {
  cmd = {
    'clangd',
    '--background-index',
    '--clang-tidy',
    '--completion-style=detailed',
    '--function-arg-placeholders',
    '--header-insertion=iwyu',
  },
  root_markers = {
    '.clangd',
    'compile_commands.json',
    'compile_flags.txt',
    'CMakeLists.txt',
    '.git',
  },
  init_options = { clangdFileStatus = true },
}
