vpack.add('https://github.com/X3ru4/terminil.nvim', {
	on_event = {
		event = 'User',
		pattern = 'VeryLazy',
	},
	config = function()
		require('terminil').setup()
		local map = vim.keymap.set

		map('n', '<leader>to', function()
			tnil.termonly('hide')
		end)
		map('n', '<leader>tc', function()
			tnil.close()
		end)
		map('n', '<leader>th', function()
			tnil.hide()
		end)
		map('n', '<leader>tb', function()
			tnil.open({
				split = 'below',
				height = math.ceil(vim.o.lines * 0.3),
			})
		end)
		map('n', '<leader>ts', function()
			local behaviors = {
				'open',
				'close',
				'switch',
			}
			tnil.select(behaviors[vim.v.count1])
		end)
		map('n', '<leader>ta', function()
			tnil.add()
		end)
		map('n', '<leader>ty', function()
			tnil.switch(1)
		end)
		map('n', '<leader>tr', function()
			tnil.switch(-1)
		end)
	end,
})
