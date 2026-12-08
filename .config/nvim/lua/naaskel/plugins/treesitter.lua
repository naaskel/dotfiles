vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
            if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" } })

local ts = require("nvim-treesitter")

vim.treesitter.language.register("yaml", "yaml.docker-compose")

local function start(buf, lang)
    if vim.api.nvim_buf_is_valid(buf) and vim.treesitter.language.add(lang) then
        vim.treesitter.start(buf, lang)
    end
end

vim.api.nvim_create_autocmd("FileType", {
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not lang then return end
        if vim.list_contains(ts.get_available(), lang) and not vim.list_contains(ts.get_installed("parsers"), lang) then
            ts.install(lang):await(function() vim.schedule(function() start(ev.buf, lang) end) end)
        else
            start(ev.buf, lang)
        end
    end,
})
