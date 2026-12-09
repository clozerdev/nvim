local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

-- Gengar adapted from https://emojicombos.com/gengar-ascii-art.
-- Keep the artwork inline; the compact version preserves the original pose.
local gengar = vim.split(
	[=[
⠀⠀⠀⠀⠀⠀⠀⣴⢶⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢠⠏⠈⢿⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣸⠀⠀⠘⣄⠻⣦⡀⢠⡴⢻⣆⣤⣄⣀⡴⠞⠉⣷⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣤⣤⡶⢶⣶
⠀⠀⠀⠀⠀⠀⣏⠀⠀⠀⠸⣄⡊⡿⠟⠀⢸⠏⠀⠋⠁⠀⠀⠀⣟⠗⢻⣆⣠⣤⠴⠿⠛⠋⡏⠁⠀⠀⠸⡟
⠀⠀⠀⠀⠀⢰⣷⠀⠀⠀⠀⢻⠞⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠟⠉⠉⠀⠁⠀⠀⠀⠀⠀⢐⣾⠁
⠀⠀⠀⠀⠀⢸⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠇⠀
⠀⠀⠀⠀⠀⠸⡟⠀⡀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⢾⡟⠀⠀
⠀⠀⠀⠀⠀⠀⣯⣂⡞⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⢿⣿⠃⠀⠀
⠀⠀⠀⠀⠀⠀⢹⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢎⣽⠇⠀⠀⠀
⠀⠀⠀⠀⠀⢀⣼⣡⡴⣦⣶⣾⣶⣄⢦⠀⠀⠀⠀⠀⠀⠀⠀⢀⡄⣀⣠⣄⣀⠀⠀⠀⠀⠀⢸⡟⠒⣷⠆⠀
⠀⠀⠀⢀⣤⣾⠒⠘⠀⢹⠀⠉⠛⠻⢷⡄⠀⠀⠀⠀⠀⠀⣠⣷⣾⣿⡿⠿⠛⠃⠀⠀⠀⠀⢸⣷⣪⡏⠀⠀
⠀⠀⢠⣿⣿⢥⠀⠀⠀⢸⢆⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠿⢶⠶⢶⣆⣸⢻⠾⣤⡄⠀
⠀⠀⢸⣧⠃⠀⠀⠀⠀⣸⠀⢀⢻⣶⣴⠞⠞⠫⠛⠲⠤⢴⣊⣀⣀⣤⠄⠀⣧⠀⠀⠀⠈⠻⢿⣷⣤⣾⡇⠀
⠀⠀⠀⢿⡄⠀⠀⣀⡴⠃⠀⢳⠟⠉⠀⠀⡔⠀⠀⠀⠀⠉⠀⢈⡿⡫⠀⠀⢼⣧⠀⠀⠀⢀⠯⠋⠙⣿⠀⠀
⠀⠀⠀⣠⠿⡇⠈⠁⠀⠀⠀⡎⠀⠀⠀⠈⠀⠀⠀⠀⠀⣠⡿⠋⠤⠈⠀⣠⣞⣹⣷⣒⣲⠙⠀⠀⠀⣽⠄⠀
⠀⠀⣰⣷⣠⣆⠀⠀⠀⠀⠀⢧⠀⠀⠀⠀⠀⠀⠀⢀⣴⠟⠷⠀⣠⡾⠛⠃⠈⠉⠙⠙⣏⠀⠀⢀⣦⣇⣀⠀
⣤⢤⡏⠉⠉⢸⡆⠀⠀⠀⠘⠸⣦⡀⠀⠀⠀⠀⣠⡞⠁⠀⠀⠀⠉⠁⠀⢀⣄⠀⢀⣇⠘⣶⣶⠟⠉⣯⡟⠀
⠈⠷⣄⢀⠰⡀⡇⠀⠀⠀⠀⠀⠈⠻⠶⠤⠴⠾⢋⠜⠀⠀⠀⠀⠀⠀⢀⡟⠉⠛⠁⢸⣸⣼⢋⣩⡴⠋⠀⠀
]=],
	"\n",
	{ trimempty = true }
)

local compact_gengar = vim.split(
	[=[
⠀⠀⠀⡞⡦⡀⠀⣀⠀⢀⣀⠀⠀⠀⠀⠀⢀⣀
⠀⠀⢸⠀⠘⡼⠋⠘⠉⠁⠘⠃⠶⠒⠊⠋⠁⡝
⠀⠀⢸⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣼⠁
⠀⠀⢨⣯⣤⣤⡄⠀⠀⠀⢀⣀⣀⠀⠀⢸⢧⠄
⠀⣼⠏⠀⡁⢠⣉⡠⢀⣀⡉⣉⢩⠒⠲⣼⣻⡄
⠀⡹⠆⠒⠁⠏⠀⠀⠀⢠⠜⢁⡰⣧⣤⠋⢹⠄
⢶⡋⣹⠀⠀⠣⣄⣠⠔⠁⠀⠁⡤⠤⣾⡶⡹⠃
]=],
	"\n",
	{ trimempty = true }
)

-- Keep the menu visible in short windows without slicing Unicode characters.
dashboard.section.header.val = function()
	local width = vim.api.nvim_win_get_width(0)
	local height = vim.api.nvim_win_get_height(0)
	if width < 44 or height < #gengar + 15 then
		return compact_gengar
	end
	return gengar
end

local identity = {
	type = "text",
	val = "0xCLZR",
	opts = { position = "center", hl = "DashboardIdentity" },
}

dashboard.section.buttons.val = {
	dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
	dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
	dashboard.button("g", "  Find text", ":Telescope live_grep<CR>"),
	dashboard.button("q", "  Quit", ":qa<CR>"),
}

-- Give each action its own breathing room.
dashboard.section.buttons.opts.spacing = 1
for _, button in ipairs(dashboard.section.buttons.val) do
	button.opts.width = 36
	button.opts.hl = "DashboardButtons"
	button.opts.hl_shortcut = "DashboardIdentity"
end

dashboard.section.footer.val = "Hello, friend."
dashboard.section.header.opts.hl = "DashboardHeader"
dashboard.section.footer.opts.hl = "DashboardFooter"

-- Alpha centers the entire group again whenever the window is resized.
dashboard.config.layout = {
	{
		type = "group",
		opts = { position = "v_center" },
		val = {
			dashboard.section.header,
			{ type = "padding", val = 1 },
			identity,
			{ type = "padding", val = 1 },
			dashboard.section.buttons,
			{ type = "padding", val = 1 },
			dashboard.section.footer,
		},
	},
}

local function set_highlights()
	local accent = vim.api.nvim_get_hl(0, { name = "TabLineSel", link = false })

	vim.api.nvim_set_hl(0, "DashboardHeader", { fg = accent.fg })
	vim.api.nvim_set_hl(0, "DashboardIdentity", { fg = accent.fg, bold = true })
	vim.api.nvim_set_hl(0, "DashboardButtons", { link = "Normal" })
	vim.api.nvim_set_hl(0, "DashboardFooter", { link = "Comment" })
end

set_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("ClozerDashboard", { clear = true }),
	callback = set_highlights,
})

alpha.setup(dashboard.config)
