vpack.add('https://github.com/catgoose/nvim-colorizer.lua', {
	on_event = { event = 'BufReadPost' },
	module = 'colorizer',
	opts = {
		options = {
			parsers = {
				css = false, -- preset: enables names, hex, rgb, hsl, oklch
				css_fn = false,
				tailwind = { enable = true },
				names = { enable = true },
				rgb = { enable = false },
				hsl = { enable = false },
				oklch = { enable = false },
				xterm = { enable = true },
				hex = {
					default = true,
					rgb = false,
					rgba = false,
					rrggbb = true,
					rrggbbaa = true,
					aarrggbb = false,
				},
			},
			display = {
				mode = 'virtualtext',
				virtualtext = {
					char = '',
					position = 'after',
					hl_mode = 'foreground',
				},
			},
		},
		-- filetypes = {
		-- 	'mininotify-history',
		-- },
	},
})
