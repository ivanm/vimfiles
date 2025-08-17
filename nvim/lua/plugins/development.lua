return {
  -- Asynchronous Linting Engine (ALE) - Code quality and formatting
  {
    "dense-analysis/ale",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      vim.g.ale_linters = {
        javascript = { "eslint", "flow-language-server" },
        json = { "" },
        typescript = { "eslint" },
        typescriptreact = { "eslint" },
        vue = { "eslint" },
        solidity = { "solc", "solhint" },
        php = { "php", "phpcs" },
        python = { "pylint", "flake8", "mypy" },
        lua = { "luacheck" },
      }
      
      vim.g.ale_fixers = {
        javascript = { "eslint", "prettier" },
        json = { "prettier" },
        typescript = { "eslint", "prettier" },
        typescriptreact = { "eslint", "prettier" },
        vue = { "eslint", "prettier" },
        solidity = { "prettier" },
        php = { "phpcbf", "php_cs_fixer" },
        python = { "black", "autopep8", "yapf", "ruff" },
        lua = { "stylua" },
        ['*'] = { "remove_trailing_lines", "trim_whitespace" },
      }
      
      vim.g.ale_javascript_prettier_use_local_config = 1
      vim.g.ale_solidity_solc_executable = "soljs"
      vim.g.ale_php_phpcs_standard = "PSR2"
      
      -- Python formatter configuration
      vim.g.ale_python_black_options = "--line-length 88"
      vim.g.ale_python_autopep8_options = "--max-line-length 88"
      
      -- Lua formatter configuration
      vim.g.ale_lua_stylua_executable = "stylua"
      vim.g.ale_lua_stylua_options = ""
      
      -- Enable fixers on save (optional)
      vim.g.ale_fix_on_save = 0  -- Set to 1 to auto-format on save
      
      -- Diagnostic Sign Configuration (Cross-platform Unicode symbols)
      vim.g.ale_sign_error = '✗'
      vim.g.ale_sign_warning = '⚠'
      vim.g.ale_sign_info = 'ℹ'
      vim.g.ale_sign_style_error = '✗'
      vim.g.ale_sign_style_warning = '⚠'
      
      -- Code Formatting Shortcut
      vim.keymap.set("n", "<leader>f", "<cmd>ALEFix<cr>", { silent = true, desc = "Format code with ALE" })
      
      -- Show which linters/fixers are available
      vim.keymap.set("n", "<leader>ai", "<cmd>ALEInfo<cr>", { silent = true, desc = "Show ALE info" })
    end,
  },


  -- Comprehensive Language Pack (Polyglot)
  {
    "sheerun/vim-polyglot",
    lazy = true,
    event = { "BufReadPost", "BufNewFile" },
    priority = 100,
    init = function()
      -- Selective Package Disabling for Compatibility
      vim.g.polyglot_disabled = { "autoindent" }
    end,
  },

  -- JavaScript/TypeScript Ecosystem Support
  {
    "pangloss/vim-javascript",
    ft = { "javascript", "javascriptreact" },
  },
  {
    "mxw/vim-jsx",
    ft = { "javascript", "javascriptreact" },
  },
  {
    "leafgarland/typescript-vim",
    ft = { "typescript" },
  },
  {
    "peitalin/vim-jsx-typescript",
    ft = { "typescriptreact" },
  },

  -- Vue.js Framework Support
  {
    "posva/vim-vue",
    ft = { "vue" },
  },

  -- Solidity Smart Contract Development
  {
    "tomlion/vim-solidity",
    ft = { "solidity" },
  },
  {
    "sohkai/syntastic-local-solhint",
    ft = { "solidity" },
  },

  -- PHP Development Support
  {
    "shawncplus/phpcomplete.vim",
    ft = { "php" },
  },

  -- Twig Template Engine Support
  {
    "beyondwords/vim-twig",
    ft = { "twig" },
  },

  -- Web Development Indentation Rules
  {
    "lukaszb/vim-web-indent",
    ft = { "html", "javascript", "css" },
    config = function()
      vim.g.html_indent_inctags = "head,body"
      vim.g.html_indent_script1 = "inc"
      vim.g.html_indent_style1 = "inc"
    end,
  },
}