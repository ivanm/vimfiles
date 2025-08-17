return {
  -- Terminal Color Approximation (CSApprox)
  {
    "godlygeek/csapprox",
    lazy = false,
    priority = 1001,
  },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1002,  -- Higher priority to load first
    config = function()
      vim.cmd("colorscheme tokyonight-night")  -- or tokyonight-storm, tokyonight-day, tokyonight-moon
      vim.g.airline_theme = "tokyonight"  -- Update airline theme too
    end,
  },
  -- Dark Theme Configuration (Quantum) - Disabled
  -- {
  --   "tyrannicaltoucan/vim-quantum",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     vim.g.quantum_black = 1
  --     vim.g.airline_theme = "quantum"
  --     vim.cmd("colorscheme quantum")
  --   end,
  -- },
  -- Status Line Enhancement (Airline)
  {
    "bling/vim-airline",
    dependencies = {
      "vim-airline/vim-airline-themes",
      "tyrannicaltoucan/vim-quantum",
    },
    lazy = false,
    priority = 999,
    init = function()
      -- Pre-initialization Configuration
      vim.g.airline_powerline_fonts = 1
      vim.g.airline_theme = "quantum"
    end,
    config = function()
      -- Airline Configuration and Layout Customization
      vim.g.airline_powerline_fonts = 1
      vim.g.airline_theme = "quantum"
      vim.g["airline#extensions#default#layout"] = {
        { "a", "c" },
        { "x", "y", "z", "warning" },
      }
      vim.g["airline#extensions#default#section_truncate_width"] = {
        x = 70,
        y = 70,
        z = 70,
      }
      vim.g["airline#extensions#tabline#enabled"] = 0
      vim.g["airline#extensions#branch#enabled"] = 1

      -- Apply Configuration Changes
      vim.cmd("AirlineRefresh")

      -- MCP Server Connection Status Indicator
      vim.g.airline_section_z =
        '%3p%% %l:%c%{($NVIM_LISTEN_ADDRESS == "/tmp/nvim" || (exists("v:servername") && v:servername == "/tmp/nvim")) ? " [mcp on]" : ""}'
    end,
  },

  -- Visual Indentation Guides
  {
    "nathanaelkane/vim-indent-guides",
    event = "BufReadPre",
    config = function()
      vim.g.indent_guides_guide_size = 2
      vim.g.indent_guides_start_level = 1
    end,
  },

  -- Window Focus Visual Enhancement
  {
    "blueyed/vim-diminactive",
    event = "VeryLazy",
  },

  -- Git Change Indicators in Sign Column
  {
    "airblade/vim-gitgutter",
    event = "BufReadPre",
  },
}
