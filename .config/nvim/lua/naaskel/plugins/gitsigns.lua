vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

require("gitsigns").setup({
    numhl = true,
    attach_to_untracked = true,
    current_line_blame = true,
    current_line_blame_opts = { virt_text_pos = "right_align" },
    current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",
})
