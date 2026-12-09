local opt = vim.opt

-- Appearance
opt.background = "dark"
opt.termguicolors = true
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.cursorlineopt = "number"
opt.signcolumn = "yes:1"
opt.statuscolumn = " %s%=%l "
opt.conceallevel = 0
opt.list = false
opt.wrap = false
opt.scrolloff = 10

-- Cursor
opt.guicursor:append("a:blinkwait500-blinkon500-blinkoff500")

-- Statusline and command line
opt.showmode = false
opt.laststatus = 3
opt.showtabline = 1
opt.cmdheight = 0

-- Characters
opt.fillchars = {
	eob = " ",
	vert = "│",
	horiz = "─",
	horizup = "┴",
	horizdown = "┬",
	vertleft = "┤",
	vertright = "├",
	verthoriz = "┼",
}

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.smartindent = true

-- Searching
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- Folding
opt.foldmethod = "indent"
opt.foldlevel = 99

-- Splitting
opt.splitbelow = true
opt.splitright = true

-- Backup and persistence
opt.undofile = true
opt.swapfile = false
opt.writebackup = false

-- Word recognition
opt.iskeyword:append("-")

-- Floating windows
opt.winborder = "rounded"

-- Diff
opt.diffopt:append("inline:word")
