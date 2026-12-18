vim.bo.expandtab = true
vim.bo.shiftwidth = 4
vim.bo.softtabstop = -1
vim.bo.tabstop = 4
vim.b.undo_ftplugin = vim.b.undo_ftplugin .. " | setlocal expandtab< shiftwidth< softtabstop< tabstop<"
