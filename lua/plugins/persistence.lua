vpack.add('https://github.com/folke/persistence.nvim', {
	on_event = {
		event = 'User',
		pattern = 'VeryLazy',
	},
	config = function()
		local persistence = require('persistence')
		persistence.setup()

		vim.keymap.set('n', '<leader>ss', function()
			persistence.load()
		end, { desc = 'Session restore' })
		vim.keymap.set('n', '<leader>sS', function()
			persistence.select()
		end, { desc = 'Session select' })
		vim.keymap.set('n', '<leader>se', function()
			persistence.load({ last = true })
		end, { desc = 'Session restore last ses' })
		vim.keymap.set('n', '<leader>st', function()
			persistence.stop()
		end, { desc = 'Session stop' })
	end,
})
