-- Basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"

-- 🔥 Diagnostics (MUST be global)
vim.diagnostic.config({
  virtual_text = false, -- error-lens handles text
  underline = true,
  signs = true,
  update_in_insert = true, -- show errors while typing
  severity_sort = true,
})

-- Lazy.nvim bootstrap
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
require("config.lazy")
require("config.keymaps")
