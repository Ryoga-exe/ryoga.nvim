local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.title = true
opt.laststatus = 3
opt.cmdheight = 0
opt.winborder = "rounded"
opt.scrolloff = 5
opt.sidescrolloff = 8
opt.fillchars:append({ eob = " " })
opt.shortmess:append("sIc")

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 0
opt.expandtab = true
opt.smartindent = true
opt.copyindent = true
opt.preserveindent = true
opt.shiftround = true

-- Wrapping
opt.wrap = false
opt.linebreak = true
opt.breakindent = true
opt.showbreak = "↪"

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Editing
opt.backspace:append("nostop")
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.confirm = true
opt.virtualedit = "block"
opt.iskeyword:append("-")
opt.formatoptions:append("r")

-- Files
opt.swapfile = false
opt.writebackup = false
opt.undofile = true

-- Windows and tabs
opt.splitright = true
opt.splitbelow = true
opt.tabclose = "uselast"

-- Completion
opt.completeopt:append({ "menuone", "noselect" })
opt.infercase = true
opt.pumheight = 10
opt.wildignore:append("*/node_modules/*")

-- Timing
opt.timeoutlen = 500
opt.updatetime = 300

-- Diff
opt.diffopt:append("algorithm:histogram")
