-- luacheck: globals vim mapx
vim.g.mapleader=' '

-- Neovim compatibility with older plugins
if vim.tbl_islist == nil then
    vim.tbl_islist = vim.islist
end

if vim.lsp.get_active_clients == nil then
    vim.lsp.get_active_clients = vim.lsp.get_clients
end

require('plugins')
require("appearance")
require("behaviour")
require("keybinds")
require("navigation")
require("writing")
require("boilerplate")
