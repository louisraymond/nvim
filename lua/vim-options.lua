-- Leader keys must be set before any mapping so <leader> expands to Space,
-- not the default backslash.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Snappier multi-key waits: drop from the 1000ms default so bare leader actions
-- (and the keys that double as both an action and a prefix, e.g. <leader>g /
-- <leader>o) fire without a long pause. Pairs with which-key's 300ms popup delay.
vim.o.timeoutlen = 400

vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

vim.opt.swapfile = false

-- Navigate vim panes better
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>', { desc = 'Go to window above' })
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>', { desc = 'Go to window below' })
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>', { desc = 'Go to window left' })
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>', { desc = 'Go to window right' })

vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>', { desc = 'Clear search highlight' })
vim.wo.number = true
