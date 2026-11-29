vim.pack.add({ { src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("1.*") } })

require("blink.cmp").setup({
    keymap = {
        preset = "default",
        ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
        ["<S-Tab>"] = false,
    },
    completion = {
        list = { selection = { preselect = false } },
        menu = {
            max_height = 6,
            draw = {
                columns = { { "kind_icon" }, { "label", gap = 1 } },
                components = { label = { width = { max = 40 } } },
            },
        },
    },
    cmdline = { enabled = false },
    signature = { enabled = true },
})
