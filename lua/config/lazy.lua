-- Lazy.vim configuration, auto installation

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

-- Setup lazy.vim
require("lazy").setup({
  -- Load plugins from plugins directory
  { import = "plugins" },
}, {
  -- Lazy.vim options
  checker = {
    enable = true,    -- enable autoupdate
    notify = false,   -- disable notifications
  },
  change_detection = {
    notify = false,   -- don't notify on config change
  },
})
