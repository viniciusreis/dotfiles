local lazypath = vim.fn.stdpath("data").. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system {
    'git',
    'clone',
    '--filter=blob:none',
    '--branch=stable',
    'https://github.com/folke/lazy.nvim.git',
    lazypath
  }

  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = 'lazy_plugins',
  checker = {
    enabled = true, -- Automatically check for plugin updates
  },
  performance = {
    rtp = {
      -- Greatly improve startup time
      reset = true,
      disabled_plugins = {
        -- "netrwPlugin",
        -- "tutor",
        -- "matchit",
        -- "matchparen",
        -- "tohtml",
        -- "gzip",
        -- "tarPlugin",
        -- "zipPlugin",
      },
    },
  },
})
