local treesitter = require("nvim-treesitter")

-- Parsers
local parsers = {
	"bash",
	"c",
	"cpp",
	"css",
	"html",
	"json",
	"latex",
	"lua",
	"markdown",
	"markdown_inline",
	"meson",
	"python",
	"rust",
	"toml",
	"xml",
	"yaml",
}

-- Install missing parsers
treesitter.install(parsers)

-- Tree-sitter features
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserTreesitter", {
		clear = true,
	}),

	pattern = {
		"sh",
		"c",
		"cpp",
		"css",
		"html",
		"json",
		"tex",
		"lua",
		"markdown",
		"meson",
		"python",
		"rust",
		"toml",
		"xml",
		"yaml",
	},

	callback = function(args)
		local bufnr = args.buf
		local filetype = vim.bo[bufnr].filetype
		local lang = vim.treesitter.language.get_lang(filetype)

		if not lang then
			return
		end

		-- Syntax highlighting
		local ok = pcall(vim.treesitter.start, bufnr, lang)

		if not ok then
			return
		end

		-- Indentation
		if vim.treesitter.query.get(lang, "indents") then
			vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})
