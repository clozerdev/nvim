local k = vim.keymap
local severity = vim.diagnostic.severity

local function telescope(picker)
	return function()
		require("telescope.builtin")[picker]()
	end
end

-- Diagnostics
vim.diagnostic.config({
	underline = true,
	virtual_text = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = "if_many",
	},
	signs = {
		text = {
			[severity.ERROR] = "",
			[severity.WARN] = "",
			[severity.INFO] = "",
			[severity.HINT] = "󰌵",
		},
	},
	jump = {
		on_jump = function(diagnostic)
			if diagnostic then
				vim.diagnostic.open_float({
					scope = "cursor",
					focus = false,
				})
			end
		end,
	},
})

-- Inlay hints
vim.lsp.inlay_hint.enable(true)
vim.api.nvim_create_user_command("InlayHintsToggle", function()
	local enabled = not vim.lsp.inlay_hint.is_enabled()
	vim.lsp.inlay_hint.enable(enabled)
end, { desc = "Toggle inlay hints globally" })

-- Global LSP keymaps
k.set("n", "<leader>ih", "<cmd>InlayHintsToggle<cr>", { desc = "Toggle inlay hints" })

-- Buffer-local LSP keymaps
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),

	callback = function(args)
		local function opts(description)
			return {
				buf = args.buf,
				desc = description,
				silent = true,
			}
		end

		-- Navigation
		k.set("n", "gd", telescope("lsp_definitions"), opts("LSP definitions"))
		k.set("n", "gt", telescope("lsp_references"), opts("LSP references"))
		k.set("n", "gi", telescope("lsp_implementations"), opts("LSP implementations"))
		k.set("n", "gy", telescope("lsp_type_definitions"), opts("LSP type definitions"))

		-- Symbols
		k.set("n", "<leader>ls", telescope("lsp_document_symbols"), opts("Document symbols"))
		k.set("n", "<leader>lw", telescope("lsp_dynamic_workspace_symbols"), opts("Workspace symbols"))

		k.set("n", "ga", vim.lsp.buf.code_action, opts("LSP code actions"))
		k.set("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename symbol"))
		k.set("n", "gp", vim.diagnostic.setqflist, opts("Diagnostics in quickfix"))

		-- Hover documentation
		k.set("n", "K", function()
			vim.lsp.buf.hover({ max_width = 85, max_height = 22 })
		end, opts("LSP hover documentation"))

		-- Signature help
		k.set({ "i", "s" }, "<C-s>", function()
			vim.lsp.buf.signature_help({
				border = "rounded",
				max_width = 85,
				max_height = 12,
				anchor_bias = "above",
				focus = false,
				zindex = 110,
			})
		end, opts("LSP signature help"))
	end,
})
