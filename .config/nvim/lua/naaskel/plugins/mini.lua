vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" })

require("mini.extra").setup()
local gen_ai_spec = require("mini.extra").gen_ai_spec
require("mini.ai").setup({
    custom_textobjects = {
        B = gen_ai_spec.buffer(),
        D = gen_ai_spec.diagnostic(),
        I = gen_ai_spec.indent(),
        L = gen_ai_spec.line(),
        N = gen_ai_spec.number(),
    },
})
require("mini.align").setup()
require("mini.keymap").setup()
require("mini.operators").setup()
require("mini.pairs").setup()
require("mini.splitjoin").setup()
require("mini.surround").setup()

local map_multistep = require("mini.keymap").map_multistep
map_multistep("i", "<Tab>", { "blink_next", "vimsnippet_next" })
map_multistep("i", "<S-Tab>", { "blink_prev", "vimsnippet_prev" })
map_multistep("i", "<CR>", { "blink_accept", "minipairs_cr" })
map_multistep("i", "<BS>", { "minipairs_bs" })

require("mini.basics").setup()
require("mini.cmdline").setup({ autocomplete = { enable = false }, autocorrect = { enable = false } })
require("mini.git").setup()
require("mini.input").setup()
require("mini.misc").setup_auto_root()
require("mini.misc").setup_restore_cursor()
require("mini.visits").setup()

require("mini.animate").setup()
require("mini.cursorword").setup()
local hipatterns = require("mini.hipatterns")
hipatterns.setup({
    highlighters = {
        fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
        hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
        todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
        note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },
        hex_color = hipatterns.gen_highlighter.hex_color(),
    },
})
require("mini.indentscope").setup()
require("mini.notify").setup()
require("mini.statuscolumn").setup()
require("mini.tabline").setup()
require("mini.trailspace").setup()

vim.api.nvim_create_autocmd("BufWritePre", {
    desc = "Remove trailing whitespace on save",
    callback = function() require("mini.trailspace").trim() end,
})
