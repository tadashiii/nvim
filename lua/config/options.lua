--start of file
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.cmd("colorscheme torte")
--Not sure if I need this. Points to venv
vim.g.python3_host_prog = vim.fn.expand("~/.venvs/nvim/bin/python")

--UI Stuff
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 600
vim.opt.wrap = false
vim.opt.background = "dark"
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.winblend = 30
