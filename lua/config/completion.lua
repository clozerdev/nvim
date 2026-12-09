local opt = vim.opt
local k = vim.keymap

local lsp_icons = {
	Text = "",
	Method = "󰆧",
	Function = "󰊕",
	Constructor = "",
	Field = "󰇽",
	Variable = "󰂡",
	Class = "󰠱",
	Interface = "",
	Module = "",
	Property = "󰜢",
	Unit = "",
	Value = "󰎠",
	Enum = "",
	Keyword = "󰌋",
	Snippet = "",
	Color = "󰏘",
	File = "󰈙",
	Reference = "",
	Folder = "󰉋",
	EnumMember = "",
	Constant = "󰏿",
	Struct = "",
	Event = "",
	Operator = "󰆕",
	TypeParameter = "󰅲",
}

-- Automatic completion
opt.autocomplete = true
opt.autocompletedelay = 100

-- Completion sources
opt.complete = { "o" }

-- Completion behavior
opt.completeopt = {
	"menu",
	"menuone",
	"noselect",
	"popup",
	"fuzzy",
}

-- Popup menu
opt.pumborder = "rounded"
opt.pumheight = 10
opt.pummaxwidth = 55
opt.completeitemalign = "kind,abbr,menu"

-- LSP completion
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserCompletion", { clear = true }),

	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then
			return
		end

		if client:supports_method("textDocument/completion", args.buf) then
			vim.lsp.completion.enable(true, client.id, args.buf, {
				autotrigger = false,
				convert = function(item)
					local kind = vim.lsp.protocol.CompletionItemKind[item.kind] or "Text"

					return {
						kind = (lsp_icons[kind] or "?") .. " ",
						abbr = item.label,
						menu = "[" .. kind .. "]",
					}
				end,
			})
		end
	end,
})

-- Confirm completion
k.set("i", "<C-o>", function()
	if vim.fn.pumvisible() == 1 then
		if vim.fn.complete_info({ "selected" }).selected == -1 then
			return "<C-n><C-y>"
		end

		return "<C-y>"
	end

	return "<C-o>"
end, { expr = true, desc = "Confirm completion" })
