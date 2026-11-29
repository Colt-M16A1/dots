vim.lsp.enable("clangd")
vim.lsp.enable("rust_analyzer")
vim.lsp.enable("gopls")
vim.lsp.enable("pyright")
vim.lsp.enable("qmlls")
vim.lsp.enable("html")

-- gmod
vim.lsp.enable({ "glua_ls", "emmylua_ls" })
vim.lsp.config("emmylua_ls", {
  filetypes = { "lua" },
  root_dir = function(bufnr, on_dir)
    if vim.fs.root(bufnr, ".gluarc.json") then
      return
    end

    local root = vim.fs.root(bufnr, { ".emmyrc.json", ".luarc.json", ".git" })
    on_dir(root or vim.fn.getcwd())
  end,
})
vim.lsp.config("glua_ls", {
  filetypes = { "lua" },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, ".gluarc.json")
    if root then
      on_dir(root)
    end
  end,
  workspace_required = true,
})


vim.lsp.protocol.CompletionItemKind = {
	"   (Text) ",
	" 󰆧  (Method)",
	" 󰊕  (Function)",
	"   (Constructor)",
	" 󰠴  (Field)",
	"[] (Variable)",
	" 󰌗  (Class)",
	" 󰜰  (Interface)",
	" 󰅩  (Module)",
	" 󰖷 (Property)",
	"   (Unit)",
	" 󰎠  (Value)",
	" 󰕘 (Enum)",
	" 󰌋  (Keyword)",
	"   (Snippet)",
	" 󰏘  (Color)",
	" 󰈔  (File)",
	" 󰈝  (Reference)",
	" 󰉋  (Folder)",
	"   (EnumMember)",
	" 󰞂  (Constant)",
	" 󰟦  (Struct)",
	"   (Event)",
	" 󰃬  (Operator)",
	" 󰊄  (TypeParameter)",
}

-- diagnostic symbols
local signs = { Error = "", Warn = "", Hint = "󰌶", Info = "" }
for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

vim.api.nvim_create_user_command("DiagnosticToggle", function()
	local config = vim.diagnostic.config
	local vt = config().virtual_text
	config({
		virtual_text = not vt,
		underline = not vt,
		signs = not vt,
	})
end, { desc = "toggle diagnostic" })

vim.diagnostic.config({
	virtual_text = false,
	signs = true,
	update_in_insert = true,
	underline = true,
	severity_sort = false,
	float = {
		border = "rounded",
		source = "always",
		header = "",
		prefix = "",
	},
})

vim.opt.shortmess = vim.opt.shortmess + { c = true }
vim.api.nvim_set_option("updatetime", 300)

vim.cmd([[set signcolumn=yes
autocmd CursorHold * lua vim.diagnostic.open_float(nil, { focusable = false })
]])
