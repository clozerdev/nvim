return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo", "FormatToggle" },
		keys = {
			{
				"<leader>fm",
				function()
					require("conform").format({ async = true })
				end,
				mode = { "n", "v" },
				desc = "Format code",
			},
		},
		opts = {
			notify_on_error = true,
			default_format_opts = { lsp_format = "fallback" },

			format_on_save = function(bufnr)
				if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
					return
				end

				return {
					timeout_ms = 1000,
				}
			end,

			formatters_by_ft = {
				c = { "clang_format" },
				cpp = { "clang_format" },
				lua = { "stylua" },
				rust = { "rustfmt" },
				python = { "black" },
				sh = { "shfmt" },
				javascript = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
				typescript = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
				javascriptreact = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
				typescriptreact = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
				html = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
				css = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
				markdown = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
				json = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
				yaml = {
					"prettierd",
					"prettier",
					stop_after_first = true,
				},
			},
		},
		config = function(_, opts)
			require("conform").setup(opts)

			vim.api.nvim_create_user_command("FormatToggle", function(args)
				local scope = args.bang and vim.b or vim.g
				scope.disable_autoformat = not scope.disable_autoformat
			end, { bang = true, desc = "Toggle autoformat" })
		end,
	},
}
