vim.g.mapleader = " "   -- space as leader
vim.g.maplocalleader = " "

local keymap = vim.keymap.set

-- better movement on long lines
keymap("n", "j", "gj")
keymap("n", "k", "gk")

-- move selected line up/down
keymap("v", "J", ":m '>+1<CR>gv=gv")
keymap("v", "K", ":m '<-2<CR>gv=gv")

-- keep selection after tabbing
keymap("v", "<", "<gv")
keymap("v", ">", ">gv")

-- better deleting - don't override clipboard
keymap("x", "<leader>p", '"_dP')    -- don't override clipboard

-- fast save
keymap("n", "<leader>w", ":w<CR>")

-- split window
keymap("n", "<leader>sv", ":vsplit<CR>")
keymap("n", "<leader>sh", ":split<CR>")

-- Windows navigation
keymap("n", "<C-h>", "<C-w>h")
keymap("n", "<C-j>", "<C-w>j")
keymap("n", "<C-k>", "<C-w>k")
keymap("n", "<C-l>", "<C-w>l")

-- Change size of windows
keymap("n", "<C-Up>", ":resize +2<CR>")
keymap("n", "<C-Down>", ":resize -2<CR>")
keymap("n", "<C-Left>", ":vertical resize -2<CR>")
keymap("n", "<C-Right>", ":vertical resize +2<CR>")

-- Telescope
keymap("n", "<leader>ff", ":Telescope find_files<CR>")  -- find files
keymap("n", "<leader>fg", ":Telescope live_grep<CR>")   -- find in files by text
keymap("n", "<leader>fb", ":Telescope buffers<CR>")     -- list open buffers
keymap("n", "<leader>fh", ":Telescope help_tags<CR>")   -- find in help

-- Nvim Tree
keymap("n", "<leader>e", ":NvimTreeToggle<CR>")     -- Toogle tree
keymap("n", "<leader>ef", ":NvimTreeFindFile<CR>")  -- Find file in tree
