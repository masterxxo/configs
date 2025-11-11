local opt = vim.opt

vim.g.editorconfig = true

opt.number = true
opt.relativenumber = true

-- Tabs and code formatting
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Searching
opt.ignorecase = true	-- ignore case size in search
opt.smartcase = true	-- but distinguish when uppercase
opt.hlsearch = false	-- don't highlight search results pernament

-- UI
opt.termguicolors = true	-- turn on true colors in terminal gui
opt.signcolumn = "yes"		-- show left column for additional icons
opt.wrap = false		-- don't wrap long lines (to test)
opt.scrolloff = 8 		-- leave 8 lines margin when scrolling

-- Files
opt.swapfile = false		-- don't create .swp files
opt.backup = false		-- don't do backups
opt.undofile = true		-- save history to undo file

-- Clipboard
opt.clipboard = "unnamedplus"	-- use system default clipboard

-- Completion
opt.completeopt = "menu,menuone,noselect"
