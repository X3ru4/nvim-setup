return {
	'saghen/blink.pairs',
	dependencies = 'saghen/blink.lib',
	version = vim.version.range('*'),
	build = function()
		require('blink.pairs').build():pwait(60000)
	end,
	event = 'VeryLazy',
	config = function()
		require('blink.pairs').setup({
			mappings = {
				enabled = true,
				cmdline = true,
				wrap = {
					['<C-b>'] = false,
					['<C-S-b>'] = 'motion',
					['<C-S-n>'] = 'motion_reverse',
				},
				pairs = {},
			},
			highlights = {
				enabled = true,
				cmdline = false,
				groups = { 'BlinkPairs' },
				unmatched_group = 'BlinkPairsUnmatched',
				matchparen = {
					enabled = true,
				},
			},
		})

		vim.api.nvim_set_hl(0, 'BlinkPairsUnmatched', { link = 'Error' })
	end,
}
