-- Schedule the setting after `UiEnter` because it can increase startup-time.
vim.schedule(function()
    vim.opt.clipboard = 'unnamedplus'
end)

-- Numbers on the left
vim.opt.number = true
vim.opt.relativenumber = true

-- Don't show the mode, since it's already in the status line
vim.o.showmode = false

-- Corrected indentation of the left number column
vim.opt.signcolumn = "yes"

-- Ignore whether the character is uppercase or lowercase
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Highlights the line where the cursor is positioned
vim.opt.cursorline = true

-- Replaces tab with spaces
vim.opt.expandtab = true
-- Spaces corresponding to the tab character
vim.opt.tabstop = 4
-- Number of spaces used when performing automatic indentation
vim.opt.shiftwidth = 4
-- Spaces that get deleted when you press Backspace
vim.opt.softtabstop = 4
-- Do smart autoindenting when starting a new line
vim.opt.smartindent = true

-- Decides the direction of the new windows
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Invisible spaces are displayed
vim.opt.list = true
-- Change the appearance of invisible characters
vim.opt.listchars = { tab = "▸ ", trail = "·" }

-- Rows to keep for horizontal and vertical scrolling respectively
vim.opt.scrolloff = 4
vim.opt.sidescrolloff = 8

-- Asks for confirmation before closing with unsaved changes
vim.opt.confirm = true

-- Allows undo even after closing the file
vim.opt.undofile = true

-- No wrap lines
vim.opt.wrap = false

-- Don't save blank buffers to sessions (like neo-tree, trouble etc.)
vim.opt.sessionoptions:remove('blank')

-- Better colors
vim.opt.termguicolors = true

-- Enable mouse for all
vim.opt.mouse = "a"
