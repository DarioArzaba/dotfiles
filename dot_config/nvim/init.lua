-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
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

-- Set leader keys (leader and localleader) before lazy
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Disable netrw and dir file explorers in favor of nvim-tree plugin
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_nvim_dir_plugin = 1

-- Disable providers that no plugin uses
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0

-- Remove windows new line char on paste (No longer needed on Linux)
-- vim.g.clipboard = {
--   name = "win32yank",
--   copy  = { ["+"] = "win32yank.exe -i --crlf", ["*"] = "win32yank.exe -i --crlf" },
--   paste = { ["+"] = "win32yank.exe -o --lf",   ["*"] = "win32yank.exe -o --lf" },
--   cache_enabled = 0,
-- }

-- Load plugins (disable luarocks)
require("lazy").setup("plugins", {
  rocks = { enabled = false },
  performance = {
    rtp = {
      paths = { "/usr/lib/x86_64-linux-gnu/nvim" },
    },
  },
})

-- Basic settings
require("settings")
require("keymaps")

-- Apply colorscheme last so it always wins over plugin defaults
vim.cmd("colorscheme site-dar")
