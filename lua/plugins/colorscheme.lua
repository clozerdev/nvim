return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = false,
		priority = 1000,
		opts = {
			flavour = "mocha",
			transparent_background = true,
			show_end_of_buffer = false,
			term_colors = true,
			float = { transparent = false, solid = false },
			dim_inactive = { enabled = false },
			styles = {
				comments = { "italic" },
				conditionals = { "italic" },
				keywords = { "italic" },
				functions = {},
				variables = {},
			},
			auto_integrations = true,
			custom_highlights = function(colors)
				return {
					StatusLine = {
						bg = "NONE",
					},
					StatusLineNC = {
						bg = "NONE",
					},
					TabLine = {
						bg = "NONE",
					},
					TabLineFill = {
						bg = "NONE",
					},
					TabLineSel = {
						fg = colors.mauve,
						bg = "NONE",
						bold = true,
					},
					WinSeparator = {
						fg = colors.surface1,
						bg = "NONE",
					},
					LspSignatureActiveParameter = {
						fg = colors.peach,
						bold = true,
						underline = true,
					},
				}
			end,
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},
}
