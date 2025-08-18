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

-- Neovide-specific optimizations
if vim.g.neovide then
  -- -- Performance optimizations
  -- opt.lazyredraw = true       -- Don't redraw while executing macros
  -- opt.synmaxcol = 300         -- Limit syntax highlighting to 300 columns
  -- opt.cursorline = false      -- Disable cursorline for performance
  -- opt.cursorcolumn = false    -- Disable cursorcolumn for performance
  -- opt.relativenumber = false  -- Disable relative numbers for performance
  --
  -- -- Font configuration
  opt.guifont = "Inconsolata:h12"  -- Your preferred Inconsolata font
  -- vim.g.neovide_scale_factor = 0.85  -- Adjust this value to make it bigger or smaller
  --
  -- -- Disable ALL animations and VFX for better performance
  -- vim.g.neovide_cursor_vfx_mode = ""                -- CRITICAL: Disable ALL cursor particles/VFX
  -- vim.g.neovide_cursor_animation_length = 0         -- Disable cursor movement animations
  vim.g.neovide_cursor_trail_size = 1.0             -- Set to 1.0 for immediate cursor jump (no lag)
  -- vim.g.neovide_cursor_antialiasing = false         -- Disable cursor antialiasing
  vim.g.neovide_cursor_animate_in_insert_mode = false  -- No animation in insert mode
  vim.g.neovide_cursor_animate_command_line = false    -- No animation in command line
  vim.g.neovide_scroll_animation_length = 0         -- Disable scroll animations
  vim.g.neovide_position_animation_length = 0       -- Disable window position animations
  --
  -- -- Visual effects (disable for performance)
  -- vim.g.neovide_floating_blur_amount_x = 0
  -- vim.g.neovide_floating_blur_amount_y = 0
  -- vim.g.neovide_floating_shadow = false
  -- vim.g.neovide_opacity = 1.0             -- No transparency
  --
  -- -- Frame rate optimizations
  vim.g.neovide_refresh_rate = 120              -- Match your monitor refresh rate
  vim.g.neovide_refresh_rate_idle = 5          -- Lower refresh when idle
  vim.g.neovide_no_idle = false                -- Allow idle optimizations
  --
  -- -- Additional settings
  -- vim.g.neovide_remember_window_size = true
  -- vim.g.neovide_profiler = false                    -- Disable profiler
  -- vim.g.neovide_confirm_quit = false                -- No quit confirmation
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
vim.g.netrw_mousemaps = 0  -- Disable default mouse mappings to use custom ones
vim.g.netrw_fastbrowse = 0
vim.g.netrw_browse_split = 0
vim.g.netrw_winsize = 25
vim.g.netrw_retmap = 0  -- Disable return mapping to avoid conflicts

-- Syntax Highlighting and Filetype Detection
vim.cmd("filetype plugin indent on")
vim.cmd("syntax on")
