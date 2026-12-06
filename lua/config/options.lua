vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.number = true
opt.relativenumber = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true

opt.termguicolors = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

opt.wrap = false
opt.swapfile = false
opt.undofile = true
opt.clipboard = "unnamedplus"

opt.splitright = true
opt.splitbelow = true
opt.completeopt = { "menu", "menuone", "noselect" }
opt.updatetime = 250
opt.mouse = "a"

opt.showmode = false
opt.showcmd = true
opt.timeout = true
opt.timeoutlen = 500

-- Hide the normal '... written' save message.
opt.shortmess:append("W")
