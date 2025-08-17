local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Black Hole Register Operations (Preserve clipboard during deletions)
map("n", "dd", '"_dd', opts)
map("n", "d", '"_d', opts)
map("v", "<Del>", '"_d', opts)
map("n", "<Del>", '"_x', opts)
map("v", "x", '"_x', opts)
map("n", "x", '"_x', opts)
map("v", "<BS>", '"_d', opts)

-- System Clipboard Integration
map("n", "<C-C>", '"+Y', opts)
map("v", "<C-C>", '"+y', opts)
map("n", "<C-X>", '"+dd', opts)
map("v", "<C-X>", '"+d', opts)
map("n", "<C-V>", '"+P', opts)
map("i", "<C-V>", '<Left><C-O>"+p', opts)

-- Line Duplication
map("n", "<C-D>", '"aY"aP', opts)
map("v", "<C-D>", '"ay"aP', opts)

-- Code Commenting (Configured via Comment.nvim plugin)

-- Indentation Operations
map("n", "<Tab>", "i<Tab><ESC><Right>", opts)
map("n", "<S-Tab>", "<<<Left>", opts)
map("v", "<Tab>", ">gv", opts)
map("v", "<S-Tab>", "<gv", opts)

-- Tab Management
map("n", "<C-T>", ":tabe .<CR>gg", opts)
map("n", "<C-K>", ":tabprev<CR>", opts)
map("n", "<C-J>", ":tabnext<CR>", opts)
map("n", "<C-S-Tab>", ":tabprev<CR>", opts)
map("n", "<C-Tab>", ":tabnext<CR>", opts)
map("n", "<C-Q>", ":q!<CR>", opts)

-- Window Navigation
map("n", "<C-Right>", "<C-W><Right>", opts)
map("n", "<C-Left>", "<C-W><Left>", opts)
map("n", "<C-Up>", "<C-W><Up>", opts)
map("n", "<C-Down>", "<C-W><Down>", opts)

-- Terminal Escape Sequence Mappings
map("", "<Esc>[1;5C", "<C-Right>", opts)
map("", "<Esc>[1;5D", "<C-Left>", opts)
map("", "<Esc>[1;5A", "<C-Up>", opts)
map("", "<Esc>[1;5B", "<C-Down>", opts)

-- Command Mode Quick Access
map("n", ";", ":", { noremap = true })

-- Leader Key Mappings
map("n", "<leader>a", "ggVG", opts) -- Select entire buffer

-- Window Split Operations (Opens file explorer)
map("n", "<leader><Right>", ":rightbelow vnew .<CR>gg", opts)
map("n", "<leader><Left>", ":leftabove vnew .<CR>gg", opts)
map("n", "<leader><Up>", ":leftabove new .<CR>gg", opts)
map("n", "<leader><Down>", ":rightbelow new .<CR>gg", opts)
map("n", "<leader><leader><Right>", ":rightbelow vnew %:p:h<CR>gg", opts)
map("n", "<leader><leader><Left>", ":leftabove vnew %:p:h<CR>gg", opts)
map("n", "<leader><leader><Up>", ":leftabove new %:p:h<CR>gg", opts)
map("n", "<leader><leader><Down>", ":rightbelow new %:p:h<CR>gg", opts)

-- File Explorer Operations
map("n", "<leader>e", ":e .<CR>gg", opts)
map("n", "<leader><leader>e", ":e %:p:h<CR>gg", opts)
map("n", "<leader>t", ":tabe .<CR>gg", opts)
map("n", "<leader><leader>t", ":tabe %:p:h<CR>gg", opts)

-- Quick Exit
map("n", "<leader>q", ":q!<CR>", opts)

-- Leader-based Tab Navigation
map("n", "<leader>k", ":tabprev<CR>", opts)
map("n", "<leader>j", ":tabnext<CR>", opts)

-- Window Focus Switching
map("n", "<leader><CR>", "<C-W><C-W>", opts)

-- Code Formatting (Configured via ALE plugin)

-- LSP Navigation (Configured in lua/plugins/telescope.lua)
-- <leader>. - Go to definition
-- <leader>, - Find references

-- Fuzzy Finding (Configured via Telescope plugin)