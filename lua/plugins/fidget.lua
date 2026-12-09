return {
	{
		"j-hui/fidget.nvim",
		event = "VeryLazy",
		opts = {
			progress = {
				display = { done_ttl = 2, progress_ttl = math.huge },
			},
			notification = {
				override_vim_notify = false,
				window = {
					winblend = 0,
					normal_hl = "Comment",
					border = "none",
				},
			},
		},
	},
}
