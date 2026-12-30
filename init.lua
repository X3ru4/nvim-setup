vim.loader.enable()

-- Disable default plugins
vim.g.loaded_fzf = 1
vim.g.loaded_gzip = 1
vim.g.loaded_man = 1
vim.g.loaded_matchit = 1
vim.g.loaded_matchparen = 1
vim.g.loaded_netrw = 1
vim.g.loaded_nvim_net_plugin = 1
vim.g.loaded_remote_plugins = 1
vim.g.loaded_rpluginzipPlugin = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_tutor_mode_plugin = 1
vim.g.loaded_zipPlugin = 1

vim.g.termfeatures = { osc52 = false }
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'
vim.opt.statusline = [[%!v:lua.require('modules.statusline')()]]
vim.opt.showtabline = 2
vim.opt.tabline = [[%!v:lua.require('modules.tabline')()]]

require('vim._core.ui2').enable({ enable = true })
require('config.options')
require('modules.vpack').setup()
require('modules.input')
require('config.keymaps')
require('config.autocmds')
require('config.usercmds')
require('config.lsp')
