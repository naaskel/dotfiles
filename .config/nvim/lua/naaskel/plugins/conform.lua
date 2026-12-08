vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local function local_bin(dirname, name)
    local root = vim.fs.root(dirname, "node_modules")
    local bin = root and vim.fs.joinpath(root, "node_modules/.bin", name)
    return bin and vim.uv.fs_stat(bin) and bin or nil
end

local web = { "vp_fmt", "biome", "prettier", stop_after_first = true }

require("conform").setup({
    formatters_by_ft = {
        php = { "php_cs_fixer", "pint", stop_after_first = true },
        blade = { "blade-formatter" },
        python = { "ruff_format" },
        go = { "goimports" },
        javascript = web,
        javascriptreact = web,
        typescript = web,
        typescriptreact = web,
        astro = web,
        json = web,
        jsonc = web,
        yaml = web,
        css = web,
    },
    formatters = {
        php_cs_fixer = {
            condition = function(_, ctx)
                return vim.fs.root(ctx.dirname, { ".php-cs-fixer.php", ".php-cs-fixer.dist.php" }) ~= nil
            end,
        },
        pint = {
            condition = function(_, ctx)
                return vim.fs.root(ctx.dirname, { "artisan", "pint.json" }) ~= nil
            end,
        },
        vp_fmt = {
            command = function(_, ctx) return local_bin(ctx.dirname, "vp") or "vp" end,
            args = { "fmt", "--stdin-filepath", "$FILENAME" },
            cwd = function(_, ctx) return vim.fs.root(ctx.dirname, "node_modules") end,
            condition = function(_, ctx) return local_bin(ctx.dirname, "vp") ~= nil end,
        },
        ["blade-formatter"] = {
            condition = function(_, ctx)
                return vim.fs.root(ctx.dirname, { ".bladeformatterrc", ".bladeformatterrc.json" }) ~= nil
                    or local_bin(ctx.dirname, "blade-formatter") ~= nil
            end,
        },
        biome = {
            condition = function(_, ctx)
                return vim.fs.root(ctx.dirname, { "biome.json", "biome.jsonc" }) ~= nil
            end,
        },
        prettier = {
            condition = function(_, ctx) return local_bin(ctx.dirname, "prettier") ~= nil end,
        },
    },
    format_on_save = { timeout_ms = 1000 },
})
