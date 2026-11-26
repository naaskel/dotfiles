vim.pack.add({ { src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("1.*") } })

require("blink.cmp").setup({
    keymap = { preset = "default", ["<Tab>"] = false, ["<S-Tab>"] = false },
    completion = { list = { selection = { preselect = false } } },
    cmdline = { enabled = false },
    signature = { enabled = true },
})
