-- GUI-specific configuration for Neovim frontends
if vim.fn.exists("g:GuiLoaded") == 1 then
  vim.cmd("GuiFont Inconsolata for Powerline:h11")
end

if vim.fn.exists("g:GtkGuiLoaded") == 1 then
  vim.fn.rpcnotify(1, "Gui", "Font", "Inconsolata for Powerline 11")
  vim.fn.rpcnotify(1, "Gui", "Option", "Tabline", 0)
end