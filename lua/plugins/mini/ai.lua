return {
	'nvim-mini/mini.ai',
	event = 'BufReadPost',
	opts = {
		n_lines = 50,
		custom_textobjects = {
			e = {
				{
					'%u[%l%d]+%f[^%l%d]',
					'%f[%S][%l%d]+%f[^%l%d]',
					'%f[%P][%l%d]+%f[^%l%d]',
					'^[%l%d]+%f[^%l%d]',
				},
				'^().*()$',
			},
			d = { '%f[%d%.%-][%-%+]?%d+%.?%d*%f[%D%.]' },
		},
		mappings = {
			-- Main textobject prefixes
			around = 'a',
			inside = 'i',

			-- Next/last variants
			-- NOTE: These override built-in LSP selection mappings on Neovim>=0.12
			-- Map LSP selection manually to use it (see `:h MiniAi.config`)
			around_next = 'ak',
			inside_next = 'ik',
			around_last = 'aj',
			inside_last = 'ij',

			-- Move cursor to corresponding edge of `a` textobject
			goto_left = 'g[',
			goto_right = 'g]',
		},
		silent = true,
	},
}
