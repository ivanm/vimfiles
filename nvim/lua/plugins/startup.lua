return {
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")
      
      -- Startup Dashboard Content: Quick Reference Guide
      dashboard.section.header.val = {
        "                    SHORTCUTS                    ",
        "",
        "  <leader>.  →  Find Definition (Telescope)",
        "  <leader>,  →  Find References",
        "  <leader>s  →  Search & Replace (Spectre)",
        "  Ctrl-P     →  Find Files",
        "  Ctrl-O     →  Search Text (ripgrep)",
        "  <leader>e  →  File Explorer",
        "  <leader>t  →  New Tab Explorer",
        "",
        "  ── Navigation ──",
        "  Ctrl-J/K   →  Switch Tabs",
        "  Ctrl-Arrow →  Switch Panes",
        "  Ctrl-L     →  Comment Line",
        "  Ctrl-D     →  Duplicate Line",
        "",
        "  ── In Telescope ──",
        "  Enter      →  Open",
        "  Ctrl-t     →  Open in Tab",
        "  Ctrl-x     →  Open in Split",
        "  Ctrl-v     →  Open in Vertical Split",
      }
      
      -- Disable Interactive Buttons
      dashboard.section.buttons.val = {}
      
      -- Disable Footer Section
      dashboard.section.footer.val = ""
      
      -- Header Color Scheme
      dashboard.section.header.opts.hl = "Comment"
      
      -- Dashboard Layout Configuration
      dashboard.opts.layout = {
        { type = "padding", val = 2 },
        dashboard.section.header,
      }
      
      alpha.setup(dashboard.opts)
    end,
  },
}