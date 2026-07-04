-- lua/config/options.lua
-- ========================
-- General Editor Settings
-- ========================

vim.opt.mouse = "a" -- enable mouse everywhere
vim.opt.mousemodel = "popup" -- right‑click context menu
vim.opt.clipboard = "unnamedplus" -- system clipboard
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes" -- always show gutter
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true -- vertical splits open right
vim.opt.splitbelow = true

-- Indentation
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- Undo & backup
vim.opt.undofile = true
vim.opt.backup = false
vim.opt.swapfile = false
