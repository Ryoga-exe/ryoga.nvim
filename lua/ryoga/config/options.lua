-- UI
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.signcolumn = "yes"
vim.o.title = true
vim.o.laststatus = 3
vim.o.cmdheight = 0
vim.o.winborder = "rounded"
vim.o.scrolloff = 5
vim.o.sidescrolloff = 8
vim.opt.fillchars:append("eob: ")
vim.opt.shortmess:append("sIc")

-- Indentation
vim.o.tabstop = 2
vim.o.shiftwidth = 0
vim.o.expandtab = true
vim.o.smartindent = true
vim.o.copyindent = true
vim.o.preserveindent = true
vim.o.shiftround = true

-- Wrapping
vim.o.wrap = false
vim.o.linebreak = true
vim.o.breakindent = true
vim.o.showbreak = "↪"

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Editing
vim.opt.backspace:append("nostop")
vim.o.clipboard = "unnamedplus"
vim.o.mouse = "a"
vim.o.confirm = true
vim.o.virtualedit = "block"
vim.opt.iskeyword:append("-")
vim.opt.formatoptions:append("r")

-- Files
vim.o.swapfile = false
vim.o.writebackup = false
vim.o.undofile = true

-- Windows and tabs
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.tabclose = "uselast"

-- Completion
vim.opt.completeopt:append("menuone,noselect")
vim.o.infercase = true
vim.o.pumheight = 10
vim.o.pumborder = "rounded"

-- Timing
vim.o.timeoutlen = 500
vim.o.updatetime = 300

-- Diff
vim.opt.diffopt:append("algorithm:histogram")
