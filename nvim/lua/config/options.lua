local opt = vim.opt
local g = vim.g

-- Editor General Configuration
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.ruler = true
opt.wrap = false
opt.ignorecase = true
opt.number = true
opt.showcmd = true
opt.mouse = "a"
opt.switchbuf = "usetab"
opt.laststatus = 2
opt.completeopt = { "menu", "preview", "noinsert" }
opt.foldenable = false
opt.listchars = { tab = ">-", space = "·" }
opt.list = true
opt.wildmenu = true
opt.hlsearch = true
opt.incsearch = true
opt.showmatch = true
opt.smartindent = true
opt.backspace = { "indent", "eol", "start" }
opt.backup = false
opt.writebackup = false
opt.swapfile = true
opt.directory = vim.fn.expand("~/.swap-files")
opt.hidden = true
opt.timeout = true
opt.timeoutlen = 400
opt.ttimeoutlen = 0
opt.updatetime = 300
opt.signcolumn = "yes"

-- Performance optimizations for Neovide
if vim.g.neovide then
  opt.lazyredraw = true       -- Don't redraw while executing macros
  opt.synmaxcol = 300         -- Limit syntax highlighting to 300 columns
  opt.cursorline = false      -- Disable cursorline for performance
  opt.cursorcolumn = false    -- Disable cursorcolumn for performance
  opt.relativenumber = false  -- Disable relative numbers for performance
  
  -- Font configuration for Neovide (moved here to ensure it loads)
  opt.guifont = "Inconsolata:h9"  -- Your preferred Inconsolata font
  vim.g.neovide_scale_factor = 0.85  -- Adjust this value to make it bigger or smaller
end

-- Audio Feedback Configuration
opt.errorbells = false
opt.visualbell = false
vim.cmd([[set t_vb=]])

-- Indentation Configuration
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.softtabstop = 2

-- Display and Theme Configuration
opt.background = "dark"
opt.termguicolors = true

-- Clipboard and History Configuration
opt.clipboard = "unnamed"
opt.history = 500

-- Terminal Cursor Shape Configuration (Vim compatibility)
if not vim.fn.has('nvim') then
  vim.cmd([[
    let &t_SI = "\<esc>[5 q"
    let &t_EI = "\<esc>[2 q"
    let &t_SR = "\<esc>[3 q"
  ]])
end

-- Swap File Directory Initialization
local swap_dir = vim.fn.expand("~/.swap-files")
if vim.fn.isdirectory(swap_dir) == 0 then
  vim.fn.mkdir(swap_dir, "p")
end

-- Built-in File Explorer Configuration (Netrw)
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_mousemaps = 1
vim.g.netrw_fastbrowse = 0
vim.g.netrw_browse_split = 0
vim.g.netrw_winsize = 25

-- Syntax Highlighting and Filetype Detection
vim.cmd("filetype plugin indent on")
vim.cmd("syntax on")