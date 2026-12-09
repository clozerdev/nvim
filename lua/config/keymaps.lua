local k = vim.keymap

-- Buffer navigation
k.set("n", "<C-n>", "<cmd>bnext<cr>", { desc = "Next buffer", silent = true })
k.set("n", "<C-p>", "<cmd>bprev<cr>", { desc = "Prev buffer", silent = true })

-- Buffer operations
k.set("n", "<leader>bx", "<cmd>bp | bd #<cr>", { desc = "Close buffer", silent = true })
k.set("n", "<leader>bd", "<cmd>%bd<cr>", { desc = "Close all buffers", silent = true })

-- Visual indentation
k.set("v", "<", "<gv", { desc = "Indent left", silent = true })
k.set("v", ">", ">gv", { desc = "Indent right", silent = true })
