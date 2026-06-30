local map = vim.keymap.set

-- Clear search highlight
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Save
map('n', '<C-s>', '<cmd>w<CR>')

-- Window navigation
map('n', '<C-h>', '<C-w>h')
map('n', '<C-j>', '<C-w>j')
map('n', '<C-k>', '<C-w>k')
map('n', '<C-l>', '<C-w>l')

-- Window resize
map('n', '<C-Up>', '<cmd>resize +2<CR>')
map('n', '<C-Down>', '<cmd>resize -2<CR>')
map('n', '<C-Left>', '<cmd>vertical resize -2<CR>')
map('n', '<C-Right>', '<cmd>vertical resize +2<CR>')

-- Buffer navigation
map('n', '<S-Right>', '<cmd>bnext<CR>',     { desc = 'Next buffer' })
map('n', '<S-Left>',  '<cmd>bprevious<CR>', { desc = 'Prev buffer' })
map('n', '<leader>bd', '<cmd>bdelete<CR>',  { desc = 'Delete buffer' })
map('n', '<leader>qq', '<cmd>qa<CR>',       { desc = 'Quit all' })

-- Indentation stays selected
map('v', '<', '<gv')
map('v', '>', '>gv')

-- Move lines up/down
map('n', '<A-j>', '<cmd>m .+1<CR>==')
map('n', '<A-k>', '<cmd>m .-2<CR>==')
map('v', '<A-j>', ":m '>+1<CR>gv=gv")
map('v', '<A-k>', ":m '<-2<CR>gv=gv")

-- Better paste (don't yank replaced text in visual)
map('v', 'p', '"_dP')

-- Quickfix
map('n', ']q', '<cmd>cnext<CR>')
map('n', '[q', '<cmd>cprev<CR>')

-- Lazy
map('n', '<leader>l', '<cmd>Lazy<CR>', { desc = 'Lazy' })
