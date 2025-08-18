local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Visual Feedback Configuration: Highlight cursor line during insert mode
local insert_highlight = augroup("InsertHighlight", { clear = true })
autocmd("InsertEnter", {
  group = insert_highlight,
  pattern = "*",
  command = "set cursorline",
})
autocmd("InsertLeave", {
  group = insert_highlight,
  pattern = "*",
  command = "set nocursorline",
})

-- File Explorer (Netrw) Custom Behavior
local netrw_mapping_group = augroup("NetrwMapping", { clear = true })
autocmd("FileType", {
  group = netrw_mapping_group,
  pattern = "netrw",
  callback = function(args)
    -- Use vim.schedule to ensure mappings are set after netrw initializes
    vim.schedule(function()
      -- Try both keymap.set and cmd approaches
      -- Double-click to open files/directories
      vim.keymap.set("n", "<2-LeftMouse>", "<CR>", { buffer = args.buf, silent = true, nowait = true })
      vim.cmd(string.format("nmap <buffer> <silent> <nowait> <2-LeftMouse> <CR>"))
      
      -- 'u' to go up one directory
      vim.keymap.set("n", "u", "-<ESC>", { buffer = args.buf, silent = true })
      
      -- Single left-click to position cursor
      vim.keymap.set("n", "<LeftMouse>", "<LeftMouse>", { buffer = args.buf, silent = true })
    end)
  end,
})

-- Plugin Compatibility: Suppress Telescope position_encoding warnings
local original_notify = vim.notify
vim.notify = function(msg, ...)
  if msg:match("position_encoding param is required") then
    return
  end
  original_notify(msg, ...)
end