local o = vim.o

-- Line numbers
o.number = true
o.relativenumber = true

-- Indentation
o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.smartindent = true

-- Search
o.ignorecase = true
o.smartcase = true
o.hlsearch = true

-- UI
o.termguicolors = true
o.signcolumn = 'yes'
o.cursorline = true
o.wrap = false
o.scrolloff = 8
o.sidescrolloff = 8
o.splitbelow = true
o.splitright = true
o.showmode = false

-- Performance
o.updatetime = 200
o.timeoutlen = 300

-- Persistence
o.undofile = true
o.swapfile = false

-- Clipboard (system)
o.clipboard = 'unnamedplus'
