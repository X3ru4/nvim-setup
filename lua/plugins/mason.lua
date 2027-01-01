vpack.add('https://github.com/mason-org/mason.nvim', {
	on_cmds = {
		{ cmd = 'Mason' },
		{ cmd = 'MasonInstall' },
		{ cmd = 'MasonLog' },
		{ cmd = 'MasonUninstall' },
		{ cmd = 'MasonUninstallAll' },
		{ cmd = 'MasonUpdate' },
	},
	module = 'mason',
	opts = {
		ui = {
			height = 0.8,
			border = nil,
			backdrop = 100,
			icons = {
				package_installed = ' ',
				package_pending = ' ',
				package_uninstalled = ' ',
			},
		},
	},
})
