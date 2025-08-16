-- Neovim Configuration
-- Author: Iván Mayoral

-- Bootstrap lazy.nvim plugin manager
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

-- Configure leader keys for custom mappings
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Initialize core configuration modules
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Initialize plugin manager with configuration
require("lazy").setup("plugins", {
  defaults = {
    lazy = false,
    version = false,
  },
  install = {
    colorscheme = { "quantum" },
  },
  checker = {
    enabled = false,
  },
  rocks = {
    enabled = false,  -- Luarocks integration disabled
  },
  -- UI configuration uses default Nerd Font icons
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "matchparen",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
