-- Leader en Espacio (antes de cargar plugins)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Configuración base (opciones, atajos, autocmds)
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Bootstrap automático de lazy.nvim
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

-- Cargar plugins modulares desde lua/plugins/
require("lazy").setup("plugins", {
  ui = { border = "rounded" },
  change_detection = { notify = false },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
