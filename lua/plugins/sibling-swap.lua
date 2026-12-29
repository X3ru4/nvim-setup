VPack.add('https://github.com/Wansmer/sibling-swap.nvim', {
	on_event = { event = 'BufReadPost' },
	module = 'sibling-swap',
	opts = {
		keymaps = {
			['<leader>sl'] = 'swap_with_right',
			['<leader>sh'] = 'swap_with_left',
			['<leader>sol'] = 'swap_with_right_with_opp',
			['<leader>soh'] = 'swap_with_left_with_opp',
		},
	},
})
