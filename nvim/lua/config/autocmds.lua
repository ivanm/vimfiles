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
  callback = function()
    -- Double-click to open files/directories
    vim.keymap.set("n", "<2-LeftMouse>", "<CR>", { buffer = true, silent = true })
    -- 'u' to go up one directory
    vim.keymap.set("n", "u", "-<ESC>", { buffer = true, silent = true })
    -- Single left-click to position cursor (in case it's needed)
    vim.keymap.set("n", "<LeftMouse>", "<LeftMouse>", { buffer = true, silent = true })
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