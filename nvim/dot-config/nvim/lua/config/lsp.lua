-- lua/config/lsp.lua
-- Single source of truth for WHICH servers and tools exist.
-- Per-server settings live in after/lsp/<name>.lua
return {
  servers = {
    'clangd',
    'cssls',
    'html',
    'tailwindcss',
    'emmet_ls',
    'bashls',
    'lua_ls',
    'pyright',
    'dockerls',
    'docker_compose_language_service',
    'graphql',
    'marksman',
    'terraformls',
    'rust_analyzer',
    'arduino_language_server',
  },
  tools = {
    'stylua',
    'clang-format',
    'ruff',
    'shfmt',
    'prettierd',
    'cpptools',
  },
}

-- local home = os.getenv 'HOME'
-- -- This table holds any extra tools (formatters, linters)
-- local extra_tools = {
--   lua = { 'stylua' }, -- Formatter for Lua
--   cpp = { 'cpptools', 'clang-format' }, -- Tools for C/C++
--   python = { 'ruff' },
--   shell = { 'shfmt' },
--   web = { 'prettierd' },
-- }
--
-- -- This table holds the names of all LSP servers you want to install
-- local servers = {
--   -- C/C++
--   clangd = {
--     cmd = {
--       'apptainer',
--       'exec',
--       '--bind',
--       home .. '/workspace/sibr-simbr-calc:/mnt/simbr',
--       home .. '/workspace/sibr-simbr-calc/singularity/simbr20calc-linux-env.sif',
--       'clangd',
--       '--compile-commands-dir=/mnt/simbr/build',
--       '--query-driver=/usr/bin/g++',
--       '--path-mappings=' .. home .. '/workspace/sibr-simbr-calc=/mnt/simbr',
--     },
--   },
--
--   -- Web Dev
--   cssls = {},
--   html = {},
--   tailwindcss = {},
--   emmet_ls = {
--     filetypes = { 'html', 'css', 'javascript', 'javascriptreact', 'typescriptreact' },
--   },
--
--   -- Scripting &
--   bashls = {},
--   lua_ls = {
--     settings = {
--       Lua = {
--         diagnostics = { globals = { 'vim', 'Snacks' } },
--         completion = { callSnippet = 'Replace' },
--         telemetry = { enable = false },
--         workspace = {
--           library = vim.api.nvim_get_runtime_file('', true),
--           checkThirdParty = false,
--         },
--       },
--     },
--   },
--
--   pyright = {},
--
--   -- Other
--   dockerls = {},
--   docker_compose_language_service = {},
--   graphql = {},
--   marksman = {},
--   terraformls = {},
--   rust_analyzer = {},
--   arduino_language_server = {},
-- }
--
-- -- Return all the lists to be used by other files
-- return {
--   servers = servers,
--   extra_tools = extra_tools,
