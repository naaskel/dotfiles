local opt = vim.opt

opt.termguicolors = true

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.wrap = true
opt.linebreak = true
opt.breakindent = true
opt.scrolloff = 8
opt.sidescrolloff = 8

opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4

opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

opt.signcolumn = "yes"
opt.showmatch = true
opt.completeopt = "menuone,noinsert,noselect"
opt.showmode = false
opt.pumheight = 10
opt.pumblend = 10
opt.winblend = 10
opt.winborder = "rounded"
opt.lazyredraw = true
opt.synmaxcol = 300
opt.fillchars = { eob = " " }

opt.writebackup = false
opt.swapfile = false
opt.undofile = true
opt.updatetime = 300
opt.timeout = false
opt.ttimeoutlen = 0
opt.confirm = true
opt.virtualedit = ""

opt.mouse = "a"
opt.clipboard:append("unnamedplus")

opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99

opt.splitright = true
opt.splitbelow = true

opt.wildmode = "longest:full,full"
opt.diffopt:append("linematch:60")
opt.redrawtime = 10000
opt.maxmempattern = 20000
