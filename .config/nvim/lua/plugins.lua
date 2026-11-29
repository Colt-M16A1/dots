local gh = function (x) return "https://github.com/" .. x end

vim.pack.add({
	gh("neovim/nvim-lspconfig"),
	gh("nvim-treesitter/nvim-treesitter"),
	gh("nvim-tree/nvim-tree.lua"),
	gh("nvim-telescope/telescope.nvim"),
	gh("nvim-lua/plenary.nvim"),  -- dep: telescope
	gh("linrongbin16/lsp-progress.nvim"),
	gh("nvim-tree/nvim-web-devicons"),
	gh("windwp/nvim-autopairs"),
	gh("lewis6991/gitsigns.nvim"),
	gh("nvim-lualine/lualine.nvim"),
	gh("rcarriga/nvim-notify"),
	gh("terrortylor/nvim-comment"),
	gh("folke/trouble.nvim"),
	gh("akinsho/toggleterm.nvim"),
	gh("hrsh7th/nvim-cmp"),
	gh("hrsh7th/cmp-nvim-lsp"),
	gh("hrsh7th/cmp-nvim-lua"),
	gh("hrsh7th/cmp-nvim-lsp-signature-help"),
	gh("hrsh7th/cmp-vsnip"),
	gh("hrsh7th/cmp-path"),
	gh("hrsh7th/cmp-buffer"),
	gh("hrsh7th/vim-vsnip"),
	gh("vague-theme/vague.nvim"), -- theme
	gh("romgrk/barbar.nvim"),
	gh("goolord/alpha-nvim"), -- dashboard
	gh("saghen/blink.indent"), -- indent
	gh("nvim-mini/mini.cursorword"),
	gh("hedyhli/outline.nvim"),
})

require("nvim-autopairs").setup()
require("nvim-tree").setup()
require("trouble").setup()
require("toggleterm").setup()
require("mini.cursorword").setup()
require("outline").setup()
require('lualine').setup({
	options = { theme = 'auto' }
})

local ts = require("nvim-treesitter")
ts.setup()
ts.install({ "lua", "python", "markdown", "vimdoc", "c", "rust", "go" })
