local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

local function footer()
	local total_plugins = #vim.pack.get(nil, { info = false })
	local datetime = os.date(" %d-%m-%Y   %H:%M:%S")
	local version = vim.version()
	local nvim_version_info = "   v" .. version.major .. "." .. version.minor .. "." .. version.patch

	return datetime .. "   " .. total_plugins .. " plugins" .. nvim_version_info
end

local logo = {
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡀⢀⣀⣀⣀⣀⣀⢀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⡄⠀⠀⠀⠀⠀⣠⣤⣴⣿⣿⣿⣿⣿⣿⡿⠿⠿⠿⣭⣿⣦⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⡿⠃⠀⠀⢀⣴⣾⡿⠛⠉⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠛⢻⣿⣷⣦⣄⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠋⢀⣤⣴⡿⠋⠁⢀⡀⢀⣀⠀⠀⢀⠴⣶⣶⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⠀",
	"⠀⠀⠀⠀⢀⣀⣀⣤⣤⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠿⠛⠛⠛⠛⠛⠛⠻⠿⠿⣿⣿⣷⣆⠀⠀⠀",
	"⠀⠚⠒⠚⠛⠛⠛⠛⠛⠛⣿⣿⠛⠛⠿⠿⣿⡿⠿⠿⠿⠯⠭⡤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⠿⠿⢿⣷⣀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⡇⠀⠀⠀⠀⢻⡏⠀⠀⠀⠀⢠⣶⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣷⣗⡄",
	"⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⠂⠀⠀⠀⠀⢸⣿⠀⠀⠀⠀⠈⠉⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⣿⣇",
	"⠀⠀⠀⣤⣤⣤⣴⣿⣿⣿⣿⣤⣤⣤⣤⣤⣤⣥⣤⣤⣤⣤⣤⣴⣶⣶⣶⣶⣾⣶⣾⣿⣶⣶⣶⣶⣶⣼⣿⣶⣶⣶⣶⣾⣿⡏",
	"⠀⠚⠛⠛⠛⠛⠛⠛⣿⢿⣿⡛⠛⠛⠛⠻⠿⠿⠿⠿⠿⠿⠟⣿⡿⠿⠿⠟⠛⠋⠉⠉⠈⠉⠙⠛⣿⡿⠿⠿⠿⣿⠿⠿⢿⡗",
	"⠀⠀⠀⠀⠀⠀⠀⠀⣿⢿⣿⡅⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⡇⠀⠀⠀⠀⠀⠀⠀⢠⣷⡀⠀⣿⡇⠀⠀⠀⣿⡇⠀⢸⣷",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠉⢸⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠁⠀⠀⠀⠀⠀⠀⠀⢘⣿⡅⠀⠸⠃⠀⠀⠀⣿⣿⣷⣿⡟",
	"⠲⠾⠿⠿⠶⣷⣶⣶⣶⣶⣿⣿⣧⣶⣶⣶⣶⣶⣶⣶⣶⣶⣀⣀⣠⣀⣀⣀⣀⣀⣀⣀⣀⣘⣧⣤⣤⣤⣤⣶⣶⣿⣿⣿⣯⡅",
	"⠀⠀⠀⠀⠀⠘⠛⠛⠛⠛⣿⣿⣿⣟⠿⠿⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⢿⣿⡿⢿⠿⢿⣷⣿⢋⣸⣄",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣿⣿⣷⣦⠀⠈⠈⠉⠙⠛⠛⠛⠛⠉⠉⠉⠉⠉⠉⠉⠉⠁⠀⠀⢻⡧⠀⣠⣿⠟⠁⠘⣿⠿",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⣶⣤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣣⣾⡿⠋⠀⠀⠀⢿⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢺⣿⣿⡇⠉⠉⠛⠿⣿⣶⣤⣄⣀⣀⠀⠀⠀⠀⠀⠀⢀⣀⣠⣴⣶⣿⡿⠛⠀⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣽⣿⡉⠁⠀⠀⠀⠀⠀⠈⠉⠙⠛⠻⠿⢿⣿⣿⢿⡿⠿⠛⠟⢻⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢼⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣟⣿⠀⠀⠀⠀⠀⠸⡟⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠀⠸⠇⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠀⠀⠀⠀⠀⠀⠀⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⡇⠀⠀⠀⠀⠀⠀⠀⠀",
	"⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠁⠀⠀⠀⠀⠀⠀⠀⠀"
}

dashboard.section.header.val = logo
vim.api.nvim_set_hl(0, "alphalogo", { fg = "#d0010f", bold = true })
dashboard.section.header.opts.hl = "alphalogo"

dashboard.section.buttons.val = {
	dashboard.button("e", "󱀲  File Explorer", "<cmd>NvimTreeToggle<CR>"),
	dashboard.button("f", "  Find File", "<cmd>Telescope find_files<CR>"),
	dashboard.button("g", "  Find Word", "<cmd>Telescope live_grep<CR>"),
	dashboard.button("u", "  Update plugins", "<cmd>lua vim.pack.update()<CR>"),
	dashboard.button("q", "󰅚  Quit", ":qa<cr>")
}

dashboard.section.footer.val = footer()
dashboard.section.footer.opts.hl = "Constant"

alpha.setup(dashboard.opts)

vim.cmd([[ autocmd FileType alpha setlocal nofoldenable ]])
