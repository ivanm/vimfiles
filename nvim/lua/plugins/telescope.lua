return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- Native FZF sorter for performance
      "nvim-tree/nvim-web-devicons", -- File type icons
    },
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")
      local builtin = require("telescope.builtin")
      
      telescope.setup({
        defaults = {
          -- User Interface Enhancements
          prompt_prefix = " 🔍 ",
          selection_caret = " ➤ ",
          entry_prefix = "   ",
          
          -- Consistent FZF-like layout for all pickers
          layout_strategy = "horizontal",
          layout_config = {
            horizontal = {
              preview_width = 0.6,
              results_width = 0.4,
            },
            vertical = {
              mirror = false,
            },
            width = 0.95,
            height = 0.9,
            preview_cutoff = 120,
          },
          
          -- Border Style Configuration - Rounded like FZF
          borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
          winblend = 0,
          
          -- Navigation Keybindings
          mappings = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<Esc>"] = actions.close,
            },
          },
        },
        pickers = {
          -- All pickers use the same consistent layout
          lsp_definitions = {
            layout_strategy = "horizontal",
            layout_config = {
              preview_width = 0.6,
              width = 0.95,
              height = 0.9,
            },
            show_line = true,
            fname_width = 40,
          },
          lsp_references = {
            layout_strategy = "horizontal",
            layout_config = {
              preview_width = 0.6,
              width = 0.95,
              height = 0.9,
            },
            show_line = true,
            fname_width = 40,
          },
          lsp_workspace_symbols = {
            layout_strategy = "horizontal",
            layout_config = {
              preview_width = 0.6,
              width = 0.95,
              height = 0.9,
            },
            show_line = true,
            fname_width = 40,
          },
        },
      })
      
      -- Enable FZF Native Extension for Optimized Sorting
      telescope.load_extension("fzf")
      
      -- Visual Mode: Search Workspace Symbols
      vim.keymap.set("v", "<leader>.", function()
        vim.cmd('normal! "vy')
        local text = vim.fn.getreg('v')
        -- Query workspace symbols matching selected text
        builtin.lsp_workspace_symbols({
          query = text,
          prompt_title = "🎯 Find Definition: " .. text,
          show_line = true,
          layout_strategy = "horizontal",
          layout_config = {
            preview_width = 0.6,
            width = 0.95,
            height = 0.9,
          },
        })
      end, { desc = "Find definition of selected text" })
      
      -- Normal Mode: Navigate to Definition
      vim.keymap.set("n", "<leader>.", function()
        -- Validate LSP client availability
        local clients = vim.lsp.get_active_clients()
        if #clients == 0 then
          vim.notify("No LSP client active", vim.log.levels.WARN)
          return
        end
        
        builtin.lsp_definitions({
          prompt_title = "📍 Go to Definition",
          show_line = true,  -- Show line preview like FZF
          jump_type = "never",  -- Force Telescope picker instead of direct jump
          layout_strategy = "horizontal",
          layout_config = {
            preview_width = 0.6,
            width = 0.95,
            height = 0.9,
          },
        })
      end, { desc = "Go to definition" })
      
      -- Find All References
      vim.keymap.set("n", "<leader>,", function()
        -- Get the first LSP client to ensure position encoding is set
        local clients = vim.lsp.get_active_clients()
        if #clients == 0 then
          vim.notify("No LSP client active", vim.log.levels.WARN)
          return
        end
        
        builtin.lsp_references({
          prompt_title = "🔗 Find References",
          show_line = true,  -- Show line preview
          jump_type = "never",  -- Always show Telescope, never jump directly
          layout_strategy = "horizontal",
          layout_config = {
            preview_width = 0.6,
            width = 0.95,
            height = 0.9,
          },
        })
      end, { desc = "Find references with preview" })
    end,
  },
  
  -- Language Server Protocol Configuration
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")
      
      -- LSP Client Capabilities Configuration
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities.general = capabilities.general or {}
      capabilities.general.positionEncodings = { "utf-16" }
      
      -- Automatic Language Server Detection and Setup
      -- JavaScript/TypeScript Language Server
      if vim.fn.executable("typescript-language-server") == 1 then
        lspconfig.ts_ls.setup({ capabilities = capabilities })
      end
      
      -- Python Language Server (Pyright)
      if vim.fn.executable("pyright") == 1 then
        lspconfig.pyright.setup({ capabilities = capabilities })
      end
      
      -- Lua Language Server (Neovim configuration support)
      if vim.fn.executable("lua-language-server") == 1 then
        lspconfig.lua_ls.setup({
          capabilities = capabilities,
          settings = {
            Lua = {
              diagnostics = { globals = { "vim" } },
              workspace = { library = vim.api.nvim_get_runtime_file("", true) },
            },
          },
        })
      end
      
      -- PHP Language Server (Intelephense)
      if vim.fn.executable("intelephense") == 1 then
        lspconfig.intelephense.setup({ capabilities = capabilities })
      end
      
      -- Go Language Server (gopls)
      if vim.fn.executable("gopls") == 1 then
        lspconfig.gopls.setup({ capabilities = capabilities })
      end
      
      -- Rust Language Server (rust-analyzer)
      if vim.fn.executable("rust-analyzer") == 1 then
        lspconfig.rust_analyzer.setup({ capabilities = capabilities })
      end
    end,
  },
}