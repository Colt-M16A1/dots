return {
	cmd = {
		"glua_ls",
		"--gmod-annotations-path",
		vim.fn.expand("~/.local/share/gluals-annotations")
	},
	filetypes = { "lua" },
	root_markers = { ".gluarc.json" }
}
