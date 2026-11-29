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

local hover_timer = vim.uv.new_timer()
vim.api.nvim_create_autocmd("CursorMoved", {
    group = vim.api.nvim_create_augroup("naaskel_auto_hover", {}),
    callback = function()
        hover_timer:start(2000, 0, vim.schedule_wrap(function()
            if vim.api.nvim_get_mode().mode == "n" and #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/hover" }) > 0 then
                vim.lsp.buf.hover({ silent = true, focus = false })
            end
        end))
    end,
})
