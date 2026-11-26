vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/b0o/SchemaStore.nvim",
})

require("mason").setup()
require("mason-lspconfig").setup()

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, { buffer = ev.buf, desc = "Rename symbol" })
        vim.keymap.set("n", "<leader>ca", "<cmd>FzfLua lsp_code_actions<CR>", { buffer = ev.buf, desc = "Code actions" })
    end,
})
