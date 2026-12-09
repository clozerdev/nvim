-- Leaders
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core config
require("config.options")
require("config.keymaps")
require("config.completion")
require("config.lsp")

-- Plugin manager
require("config.lazy")
