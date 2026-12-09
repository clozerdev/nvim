local function picker(name, opts)
	return function()
		require("telescope.builtin")[name](opts or {})
	end
end

return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			"nvim-telescope/telescope-ui-select.nvim",
		},
		keys = {
			{
				"<leader>fh",
				picker("help_tags"),
				desc = "Help tags",
			},
			{
				"<leader>ff",
				picker("find_files"),
				desc = "Find files",
			},
			{
				"<leader>fg",
				picker("live_grep"),
				desc = "Live grep",
			},
			{
				"<leader>fb",
				picker("buffers"),
				desc = "Find buffers",
			},
			{
				"<leader>fr",
				picker("current_buffer_fuzzy_find"),
				desc = "Find in current buffer",
			},
			{
				"<leader>fo",
				picker("oldfiles"),
				desc = "Recent files",
			},
			{
				"<leader>fs",
				picker("git_status"),
				desc = "Git status",
			},
			{
				"<leader>fc",
				picker("git_commits"),
				desc = "Git commits",
			},
			{
				"<leader>fd",
				picker("diagnostics"),
				desc = "Find diagnostics",
			},
			{
				"<leader>cs",
				picker("colorscheme"),
				desc = "Select colorscheme",
			},
		},
		opts = {
			defaults = {
				layout_strategy = "horizontal",
				sorting_strategy = "ascending",
				border = true,
				borderchars = {
					"─",
					"│",
					"─",
					"│",
					"╭",
					"╮",
					"╯",
					"╰",
				},
				layout_config = {
					width = 0.70,
					height = 0.45,
					prompt_position = "top",
					horizontal = {
						preview_width = 0.50,
						preview_cutoff = 110,
					},
				},
			},
			pickers = {
				find_files = { previewer = true },
				oldfiles = { previewer = true },
				buffers = {
					previewer = true,
					layout_config = {
						width = 0.60,
						height = 0.35,
					},
				},
				live_grep = {
					previewer = true,
					layout_config = {
						width = 0.85,
						height = 0.65,
						preview_width = 0.55,
					},
				},
				help_tags = {
					previewer = true,
					layout_config = {
						width = 0.85,
						height = 0.65,
						preview_width = 0.60,
					},
				},
				current_buffer_fuzzy_find = {
					theme = "dropdown",
					layout_config = {
						width = 0.60,
						height = 0.35,
					},
				},
				colorscheme = {
					theme = "dropdown",
					enable_preview = false,
					layout_config = {
						width = 0.35,
						height = 0.40,
					},
				},
			},
			extensions = {
				fzf = {
					fuzzy = false,
					override_generic_sorter = true,
					override_file_sorter = true,
					case_mode = "smart_case",
				},
			},
		},
		config = function(_, opts)
			local telescope = require("telescope")

			opts.extensions["ui-select"] = require("telescope.themes").get_dropdown({
				layout_config = { width = 0.50, height = 0.35 },
			})

			telescope.setup(opts)

			telescope.load_extension("fzf")
			telescope.load_extension("ui-select")
		end,
	},
}
