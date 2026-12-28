_G.vpack = require('modules.vpack')

vpack.add('https://github.com/neovim/nvim-lspconfig')
for name, _ in vim.fs.dir(vim.fn.stdpath('config') .. '/lua/plugins') do
	local module = name:sub(1, name:find('.', 1, true) - 1)
	require('plugins.' .. module)
end

vpack.setup()
