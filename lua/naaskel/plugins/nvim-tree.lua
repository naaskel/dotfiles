vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.pack.add({
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-tree/nvim-tree.lua",
})

require("nvim-tree").setup({
    sync_root_with_cwd = true,
    view = { side = "right" },
    filters = {
        git_ignored = false,
        custom = {
            [[\.pyc$]],
            [[^__pycache__$]],
            [[^\.DS_Store$]],
            [[^\.git$]],
            [[^\.venv$]],
        },
    },
})

vim.api.nvim_create_autocmd("QuitPre", {
    callback = function()
        local api = require("nvim-tree.api")
        local wins = vim.tbl_filter(function(w)
            return vim.api.nvim_win_get_config(w).relative == ""
        end, vim.api.nvim_tabpage_list_wins(0))
        if #wins == 2 and api.tree.is_visible() and vim.bo.filetype ~= "NvimTree" then
            api.tree.close()
        end
    end,
})

vim.keymap.set("n", "<leader>ee", "<cmd>NvimTreeFindFile<CR>", { desc = "Reveal current file in tree" })
