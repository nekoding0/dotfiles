vim.cmd("let g:netrw_liststyle = 3")

local opt = vim.opt

opt.relativenumber = true
opt.number = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.termguicolors = true
opt.signcolumn = "yes"

-- Timing
opt.timeout = true
opt.timeoutlen = 300

-- indentasi
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
vim.cmd([[
autocmd FileType * setlocal tabstop=2 shiftwidth=2 softtabstop=2 expandtab
]])
