-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

-- Enable true color
vim.opt.termguicolors = true

-- Load plugins
require("lazy").setup({
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
  }
})

-- FORCE apply colorscheme properly
vim.schedule(function()
  vim.cmd("colorscheme catppuccin-mocha")
end)
