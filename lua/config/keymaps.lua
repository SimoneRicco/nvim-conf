local keymap = vim.keymap.set
local opts = { noremap = true, silent = true}

-- Press jk fast to exit insert mode
keymap('i', 'jk', '<ESC>', opts)
keymap('i', 'kj', '<ESC>', opts)

-- Open netrw
keymap("n", "<leader>o-", ":Ex<CR>", { noremap = true, silent = true, desc = "Open netrw"})

-- Clear highlights on search when pressing <Esc> in normal mode
keymap('n', '<Esc>', '<cmd>nohlsearch<CR>', opts)

-- Easy save
keymap('n', '<C-s>', ':w<CR>', opts)

-- delete single character without copying into register
keymap('n', 'x', '"_x', opts)

-- Keep last yanked when pasting
keymap('v', 'p', '"_dP', opts)

--Moves text blocks
keymap("v", "J", ":m '>+1<CR>gv=gv", opts)
keymap("v", "K", ":m '<-2<CR>gv=gv", opts)

--Easier indentation
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

--Resize windows with arrows
keymap("n", "<C-Up>", ":resize -2<CR>", opts)
keymap("n", "<C-Down>", ":resize +2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

--Same thing with the terminal (Commented because not tested)
--keymap("t", "<C-Up>", ":resize -2<CR>", opts)
--keymap("t", "<C-Down>", ":resize +2<CR>", opts)
--keymap("t", "<C-Left>", ":vertical resize -2<CR>", opts)
--keymap("t", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Move between buffers ez
keymap('n', 'L', ':bnext<CR>', opts)
keymap('n', 'H', ':bprev<CR>', opts)

-- Other buffer and tabs related
keymap('n', '<C-L>', ':tabnext<CR>', opts)
keymap('n', '<C-H>', ':tabprevious<CR>', opts)

-- Dont copy into clipboard when delete when use D or copy with C
keymap('v', 'D', '"_d', opts)
keymap('v', 'C', '"_c', opts)

-- Exit insert mode from terminal
keymap('t', '<Esc><Esc>', '<C-\\><C-n>', opts)

-- I don't want it to go next word
keymap('n', '*', '*N', opts)
