vpack.add('https://github.com/nmac427/guess-indent.nvim', {
	on_event = { event = 'BufReadPre' },
	module = 'guess-indent',
	opts = {
		filetype_exclude = { -- A list of filetypes for which the auto command gets disabled
			'netrw',
			'tutor',
			'help',
			'checkhealth',
			'oil',
			'lazy',
			'mason',
			'snipe-menu',
			'alpha',
		},
	},
})
