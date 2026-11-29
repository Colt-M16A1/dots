vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.showmode = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.splitright = true
vim.opt.ci = true
vim.opt.guicursor:append('i:blinkwait700-blinkon400-blinkoff250')
vim.opt.laststatus = 3
vim.opt.fillchars:append({ eob = " " })
vim.opt.number = true
vim.opt.undofile = true

-- ufo like folding
vim.o.foldenable = true
vim.o.foldlevel = 99
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.opt.foldcolumn = "0"
vim.opt.fillchars:append({fold = " "})

-- theme
vim.cmd.colorscheme('vague')
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_option("clipboard", "unnamedplus")
