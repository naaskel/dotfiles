vim.pack.add({ "https://github.com/folke/which-key.nvim" })

local wk = require("which-key")
wk.setup({ delay = 100 })
wk.add({
    { "<leader>c", group = "Code" },
    { "<leader>e", group = "Explorer" },
    { "<leader>f", group = "Find" },
    { "<leader>s", group = "Split" },
    { "s", group = "Surround", mode = { "n", "x" } },
    { "\\", group = "Toggle option" },
})
