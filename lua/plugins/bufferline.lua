local function get_fg(group)
	local hl = vim.api.nvim_get_hl(0, { name = group, link = false })

	if hl.fg then
		return string.format("#%06x", hl.fg)
	end

	return "NONE"
end

return {
	{
		"akinsho/bufferline.nvim",
		version = "*",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				mode = "buffers",
				themable = false,
				indicator = {
					style = "icon",
					icon = "▎",
				},
				separator_style = "thin",
				show_buffer_icons = true,
				show_buffer_close_icons = false,
				show_close_icon = false,
				show_tab_indicators = false,
				always_show_bufferline = false,
				enforce_regular_tabs = false,
				modified_icon = "●",
				offsets = {
					{
						filetype = "neo-tree",
						text = "EXPLORER",
						text_align = "center",
						highlight = "Normal",
						separator = true,
					},
				},
			},
			highlights = function(defaults)
				local highlights = {}

				for name in pairs(defaults.highlights) do
					highlights[name] = {
						bg = "NONE",
					}
				end

				local accent = get_fg("TabLineSel")
				local foreground = get_fg("Normal")
				local separator = get_fg("WinSeparator")

				highlights.buffer_selected = {
					fg = accent,
					bg = "NONE",
					bold = true,
					italic = false,
				}

				highlights.buffer_visible = {
					fg = foreground,
					bg = "NONE",
				}

				highlights.background = {
					fg = foreground,
					bg = "NONE",
				}

				highlights.indicator_selected = {
					fg = accent,
					bg = "NONE",
				}

				highlights.separator = {
					fg = separator,
					bg = "NONE",
				}

				highlights.separator_visible = {
					fg = separator,
					bg = "NONE",
				}

				highlights.separator_selected = {
					fg = separator,
					bg = "NONE",
				}

				return highlights
			end,
		},
	},
}
