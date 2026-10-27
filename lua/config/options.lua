-- enable color support
vim.opt.termguicolors = true
-- leader key
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
-- number
vim.opt.relativenumber = true
vim.opt.number = true
-- hilight line/col
vim.opt.cursorline = false
vim.opt.cursorcolumn = false
-- sign columun
vim.o.signcolumn = "yes"
-- showcmd on lualine
vim.o.showcmdloc = "statusline"
-- wrap
vim.o.wrap = false
-- scrolloff
vim.o.scrolloff = 8
vim.o.sidescrolloff = 15
-- fillchar/listchars
vim.opt.fillchars = { eob = " " }

vim.opt.list = true
vim.opt.listchars:append({
    tab = " ",
    trail = "·",
    nbsp = "␣",
})
-- indent
vim.opt.smartindent = true
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
-- clipboard
vim.opt.clipboard = "unnamedplus"
-- split window
vim.opt.splitkeep = "screen"
vim.opt.equalalways = false

-- encoding
vim.opt.encoding = "utf-8"
vim.opt.fileencodings = { "utf-8", "cp932", "euc-jp", "iso-2022-jp", "latin1" }

vim.treesitter.language.register("scheme", "kanata")
