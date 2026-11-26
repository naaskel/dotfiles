vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

require("fzf-lua").setup()

vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>", { desc = "Live grep" })
