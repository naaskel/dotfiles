vim.g.mapleader = " "
vim.g.maplocalleader = " "

local set = vim.keymap.set

set({"n", "v"}, "<Down>", function()
    return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, desc = "Down (wrap-aware)" })
set({"n", "v"}, "j", function()
    return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, desc = "Down (wrap-aware)" })
set({"n", "v"}, "<Up>", function()
    return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, desc = "Up (wrap-aware)" })
set({"n", "v"}, "k", function()
    return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, desc = "Up (wrap-aware)" })
set("i", "<Down>", "<C-o>gj", { silent = true, desc = "Down (wrap-aware)" })
set("i", "<Up>", "<C-o>gk", { silent = true, desc = "Up (wrap-aware)" })

set("n", "<leader>sr", ":vsplit<CR>", { desc = "Split Right" }) 
set("n", "<leader>sd", ":split<CR>", { desc = "Split Down" }) 

set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })
set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

set("v", "<", "<gv", { desc = "Indent left and reselect" })
set("v", ">", ">gv", { desc = "Indent right and reselect" })
set("n", "<", "<<", { desc = "Indent line left" })
set("n", ">", ">>", { desc = "Indent line right" })

set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
