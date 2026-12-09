local function transparent_theme()
	local name = vim.g.colors_name or "auto"
	local ok, theme = pcall(require, "lualine.themes." .. name)
	if not ok then
		theme = require("lualine.themes.auto")
	end

	theme = vim.deepcopy(theme)
	for _, mode in pairs(theme) do
		for section, colors in pairs(mode) do
			if section ~= "a" then
				colors.bg = "NONE"
			end
		end
	end

	if theme.inactive and theme.inactive.a then
		theme.inactive.a.bg = "NONE"
	end

	return theme
end

return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			options = {
				theme = transparent_theme,
				globalstatus = true,
				icons_enabled = true,
				component_separators = {
					left = "",
					right = "",
				},
				section_separators = {
					left = "",
					right = "",
				},
				disabled_filetypes = {
					statusline = { "alpha" },
				},
			},
			sections = {
				lualine_a = { { "mode", separator = { right = "" } } },
				lualine_b = {
					"branch",
					"diff",
					"diagnostics",
				},
				lualine_c = {
					"filename",
				},
				lualine_x = {
					"encoding",
					"fileformat",
					"filetype",
				},
				lualine_y = {
					"progress",
				},
				lualine_z = {
					{
						"location",
						separator = { left = "" },
					},
				},
			},
		},
	},
}
