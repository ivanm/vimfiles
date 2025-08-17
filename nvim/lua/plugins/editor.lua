return {
  -- Smart Code Commenting (TComment)
  {
    "tomtom/tcomment_vim",
    event = "VeryLazy",
    config = function()
      -- Universal Comment Toggle Mappings
      vim.keymap.set("n", "<C-L>", ":TComment<CR>", { silent = true })
      vim.keymap.set("v", "<C-L>", ":TComment<CR>", { silent = true })
      vim.keymap.set("i", "<C-L>", "<C-O>:TComment<CR>", { silent = true })
    end,
  },

  -- Fuzzy File Finder (FZF)
  {
    "junegunn/fzf",
    build = function()
      vim.fn["fzf#install"]()
    end,
  },
  {
    "junegunn/fzf.vim",
    dependencies = { "junegunn/fzf" },
    config = function()
      -- File and Text Search Keybindings
      vim.keymap.set("n", "<C-P>", ":P<CR>", { silent = true, desc = "Find files with preview" })
      vim.keymap.set("n", "<C-O>", ":Rg<CR>", { silent = true, desc = "Search text in files with context" })
      vim.keymap.set("v", "<C-P>", 'y:Rg <C-r>=fnameescape(@")<CR><CR>', { silent = true, desc = "Search selected text" })
      
      -- FZF Window Layout Configuration
      vim.g.fzf_layout = { window = { width = 0.95, height = 0.9, border = 'rounded' } }
      vim.g.fzf_preview_window = { 'right:60%', 'ctrl-/' }
      
      -- FZF Color Scheme Integration
      vim.cmd([[
        let g:fzf_colors = {
          \ 'fg':      ['fg', 'Normal'],
          \ 'bg':      ['bg', 'Normal'],
          \ 'hl':      ['fg', 'Comment'],
          \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
          \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
          \ 'hl+':     ['fg', 'Statement'],
          \ 'info':    ['fg', 'PreProc'],
          \ 'border':  ['fg', 'Ignore'],
          \ 'prompt':  ['fg', 'Conditional'],
          \ 'pointer': ['fg', 'Exception'],
          \ 'marker':  ['fg', 'Keyword'],
          \ 'spinner': ['fg', 'Label'],
          \ 'header':  ['fg', 'Comment'] }
      ]])
      
      -- Custom FZF Commands with Preview Support
      vim.cmd([[
        " Configure bat for colorized preview
        let $BAT_THEME = 'TwoDark'
        let $BAT_STYLE = 'numbers,changes,header'
        
        command! -bang -nargs=? -complete=dir P
            \ call fzf#vim#files(<q-args>, fzf#vim#with_preview({
            \ 'options': ['--layout=reverse', '--info=inline', '--preview-window=right:60%:wrap'],
            \ 'preview': 'bat --color=always --style=numbers,changes,header --line-range :500 {}'
            \ }), <bang>0)

        command! -bang -nargs=* Rg
          \ call fzf#vim#grep(
          \   'rg -i --column --line-number --no-heading --color=always --smart-case '.shellescape(<q-args>), 1,
          \   fzf#vim#with_preview({
          \   'options': ['--delimiter', ':', '--nth', '4..', '--layout=reverse', '--info=inline', '--preview-window=right:60%:wrap:+{2}-15'],
          \   'preview': 'bat --color=always --theme=TwoDark --style=numbers,changes,header --highlight-line {2} --line-range {2}-15:{2}+15 {1}'
          \   }), <bang>0)

        command! -bang -nargs=* Rga
          \ call fzf#vim#grep(
          \   'rg -i --column --line-number --no-heading --color=always --hidden --no-ignore '.shellescape(<q-args>), 1,
          \   fzf#vim#with_preview({
          \   'options': ['--delimiter', ':', '--nth', '4..', '--layout=reverse', '--info=inline', '--preview-window=right:60%:wrap:+{2}-15'],
          \   'preview': 'bat --color=always --theme=TwoDark --style=numbers,changes,header --highlight-line {2} --line-range {2}-15:{2}+15 {1}'
          \   }), <bang>0)

        command! -bang -nargs=* Ack
          \ call fzf#vim#grep(
          \   'ack --nogroup --column --color '.shellescape(<q-args>), 1,
          \   fzf#vim#with_preview(), <bang>0)
      ]])
    end,
  },

  -- Smart Selection Expansion
  {
    "terryma/vim-expand-region",
    keys = {
      { "v", "<Plug>(expand_region_expand)", mode = "v" },
      { "V", "<Plug>(expand_region_shrink)", mode = "v" },
    },
  },

  -- Enhanced % Matching for HTML/XML Tags
  {
    "tmhedberg/matchit",
    event = "BufReadPost",
  },

  -- Project-specific Editor Configuration
  {
    "editorconfig/editorconfig-vim",
    event = "BufReadPre",
  },

  -- Advanced Find and Replace with Live Preview (Spectre)
  {
    "nvim-pack/nvim-spectre",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("spectre").setup({
        color_devicons = true,
        highlight = {
          ui = "String",
          search = "DiffChange",
          replace = "DiffDelete"
        },
        mapping = {
          -- Streamlined Replace Operation Mappings
          ['run_current_replace'] = {
            map = "r",  -- 'r' to replace current line
            cmd = "<cmd>lua require('spectre.actions').run_current_replace()<CR>",
            desc = "replace current line"
          },
          ['run_replace'] = {
            map = "R",  -- 'R' to replace all
            cmd = "<cmd>lua require('spectre.actions').run_replace()<CR>",
            desc = "replace all"
          },
          -- Default mappings preserved for other operations
        },
      })
      
      -- Search and Replace Keybindings
      vim.keymap.set('n', '<leader>s', '<cmd>lua require("spectre").open_file_search({search_text=""})<CR>', {
        desc = "Search & Replace in current file"
      })
      vim.keymap.set('n', '<leader>ss', '<cmd>lua require("spectre").open_file_search({select_word=true})<CR>', {
        desc = "Search current word in current file"
      })
      vim.keymap.set('n', '<leader>S', '<cmd>lua require("spectre").toggle()<CR>', {
        desc = "Search & Replace in all files"
      })
      
      -- Visual Mode Selection-based Search
      vim.keymap.set('x', '<leader>s', function()
        -- Extract selected text from visual mode
        vim.cmd('normal! "vy')
        local text = vim.fn.getreg('v')
        -- Sanitize text for regex pattern matching
        text = vim.fn.escape(text, [[/]])
        require('spectre').open_file_search({search_text = text})
      end, {
        desc = "Search selected text in current file"
      })
      vim.keymap.set('x', '<leader>S', function()
        -- Extract selected text from visual mode
        vim.cmd('normal! "vy')
        local text = vim.fn.getreg('v')
        -- Sanitize text for regex pattern matching
        text = vim.fn.escape(text, [[/]])
        require('spectre').open({search_text = text})
      end, {
        desc = "Search selected text in all files"
      })
    end,
  },
}