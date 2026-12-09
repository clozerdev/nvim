return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		cmd = "Neotree",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},
		keys = {
			{
				"<leader>nt",
				function()
					require("neo-tree.command").execute({ toggle = true })
				end,
				desc = "Toggle Neo-tree",
			},
			{
				"<leader>nf",
				function()
					require("neo-tree.command").execute({ action = "focus" })
				end,
				desc = "Focus Neo-tree",
			},
			{
				"<leader>nr",
				function()
					require("neo-tree.command").execute({ reveal = true })
				end,
				desc = "Reveal current file",
			},
		},
		opts = {
			close_if_last_window = true,
			enable_git_status = true,
			enable_diagnostics = true,
			popup_border_style = "rounded",
			window = {
				position = "left",
				width = 32,
				mappings = {
					["<C-o>"] = "open",
				},
			},
			filesystem = {
				follow_current_file = { enabled = true },
				use_libuv_file_watcher = true,
				filtered_items = {
					visible = false,
					hide_dotfiles = true,
					hide_gitignored = true,
				},
			},
		},
	},
}
