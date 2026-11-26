vim.pack.add({ "https://github.com/tanvirtin/monokai.nvim" })

local monokai = require("monokai")
local palette = vim.tbl_extend("force", monokai.pro, {
    white = "#d9d9d9",
    base1 = "#1a1a1a",
    base2 = "#0c0c0c",
    base3 = "#1a1a1a",
    base4 = "#343434",
    base5 = "#625e4c",
    base6 = "#625e4c",
    grey = "#625e4c",
    pink = "#f4005f",
    red = "#f4005f",
    green = "#98e024",
    yellow = "#e0d561",
    orange = "#fd971f",
    purple = "#9d65ff",
    aqua = "#58d1eb",
})
monokai.setup({
    palette = palette,
    custom_hlgroups = {
        CursorLineNr = { fg = palette.orange, bg = "NONE" },
        Added = { fg = palette.green },
        Changed = { fg = palette.orange },
        Removed = { fg = palette.red },
        DiagnosticError = { fg = palette.red },
        DiagnosticWarn = { fg = palette.yellow },
        DiagnosticInfo = { fg = palette.white },
        DiagnosticHint = { fg = palette.aqua },
        DiagnosticOk = { fg = palette.green },
    },
})

require("mini.colors").get_colorscheme()
    :add_transparency({ statuscolumn = true, statusline = true })
    :apply()

vim.cmd.doautocmd("ColorScheme")
