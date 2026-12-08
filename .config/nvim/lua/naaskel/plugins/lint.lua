vim.pack.add({ "https://github.com/mfussenegger/nvim-lint" })

local lint = require("lint")
lint.linters_by_ft = {
    php = { "phpstan" },
    go = { "golangcilint" },
    dockerfile = { "hadolint" },
    env = { "dotenv_linter" },
}

vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
    callback = function() lint.try_lint() end,
})
