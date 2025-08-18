-- GUI-specific configuration for Neovim frontends

-- Neovide optimizations for better performance
if vim.g.neovide then
  -- Font configuration
  -- Try different approaches to set the font
  vim.opt.guifont = "monospace:h8"  -- Generic monospace should always work
  -- Also try setting it directly via vim.g
  vim.g.guifont = "monospace:h8"
  -- Scale factor for additional control
  vim.g.neovide_scale_factor = 0.8  -- Make everything 80% of normal size
  
  -- Performance optimizations
  vim.g.neovide_refresh_rate = 60              -- Match your monitor refresh rate
  vim.g.neovide_refresh_rate_idle = 5          -- Lower refresh when idle
  vim.g.neovide_no_idle = false                -- Allow idle optimizations
  vim.g.neovide_fullscreen = false
  vim.g.neovide_remember_window_size = true
  
  -- Disable ALL animations and VFX for better performance
  vim.g.neovide_cursor_vfx_mode = ""                -- CRITICAL: Disable ALL cursor particles/VFX
  vim.g.neovide_cursor_animation_length = 0         -- Disable cursor movement animations
  vim.g.neovide_cursor_short_animation_length = 0   -- Disable short cursor animations (typing)
  vim.g.neovide_cursor_trail_size = 1.0             -- Set to 1.0 for immediate cursor jump (no lag)
  vim.g.neovide_cursor_antialiasing = false         -- Disable cursor antialiasing
  vim.g.neovide_cursor_animate_in_insert_mode = false  -- No animation in insert mode
  vim.g.neovide_cursor_animate_command_line = false    -- No animation in command line
  vim.g.neovide_cursor_smooth_blink = false         -- Disable smooth blinking
  vim.g.neovide_cursor_unfocused_outline_width = 0  -- No outline when unfocused
  vim.g.neovide_scroll_animation_length = 0         -- Disable scroll animations
  vim.g.neovide_scroll_animation_far_lines = 0      -- Disable scroll animation for far jumps
  vim.g.neovide_position_animation_length = 0       -- Disable window position animations
  
  -- Visual effects (disable for performance)
  vim.g.neovide_floating_blur_amount_x = 0
  vim.g.neovide_floating_blur_amount_y = 0
  vim.g.neovide_floating_shadow = false
  vim.g.neovide_transparency = 1.0             -- No transparency
  
  -- Input settings
  vim.g.neovide_input_use_logo = false
  vim.g.neovide_input_macos_alt_is_meta = false
  vim.g.neovide_hide_mouse_when_typing = false
  vim.g.neovide_touch_deadzone = 0                  -- No touch deadzone
  vim.g.neovide_touch_drag_timeout = 0              -- No touch drag timeout
  
  -- Rendering optimizations
  vim.g.neovide_underline_stroke_scale = 1.0
  vim.g.neovide_padding_top = 0
  vim.g.neovide_padding_bottom = 0
  vim.g.neovide_padding_right = 0
  vim.g.neovide_padding_left = 0
  
  -- Additional performance settings
  vim.g.neovide_profiler = false                    -- Disable profiler
  vim.g.neovide_confirm_quit = false                -- No quit confirmation
  vim.g.neovide_detach_on_quit = "always_detach"    -- Faster quit
end

-- Other GUI frontends
if vim.fn.exists("g:GuiLoaded") == 1 then
  vim.cmd("GuiFont Inconsolata for Powerline:h11")
end

if vim.fn.exists("g:GtkGuiLoaded") == 1 then
  vim.fn.rpcnotify(1, "Gui", "Font", "Inconsolata for Powerline 11")
  vim.fn.rpcnotify(1, "Gui", "Option", "Tabline", 0)
end
