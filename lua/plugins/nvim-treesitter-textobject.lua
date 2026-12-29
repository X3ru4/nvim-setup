VPack.add({
	src = 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects',
	version = 'main',
}, {
	on_event = { event = 'BufReadPost' },
	init = function()
		vim.g.no_plugin_maps = true
	end,
	config = function()
		require('nvim-treesitter-textobjects').setup({
			select = {
				lookahead = true,
				include_surrounding_whitespace = false,
			},
			move = {
				set_jumps = true,
			},
		})

		local map = vim.keymap.set
		local mode = { 'n', 'x', 'o' }
		local ts_move = require('nvim-treesitter-textobjects.move')

		-- more at https://github.com/nvim-treesitter/nvim-treesitter-textobjects/blob/main/BUILTIN_TEXTOBJECTS.md
		map(mode, ']m', function()
			ts_move.goto_next('@function.outer', 'textobjects')
		end)
		map(mode, '[m', function()
			ts_move.goto_previous('@function.outer', 'textobjects')
		end)

		map(mode, ']d', function()
			ts_move.goto_next('@loop.outer', 'textobjects')
		end)
		map(mode, '[d', function()
			ts_move.goto_previous('@loop.outer', 'textobjects')
		end)

		map(mode, ']c', function()
			ts_move.goto_next('@conditional.outer', 'textobjects')
		end)
		map(mode, '[c', function()
			ts_move.goto_previous('@conditional.outer', 'textobjects')
		end)

		map(mode, '<PageUp>', function()
			ts_move.goto_previous('@block.outer', 'textobjects')
		end)
		map(mode, '<PageDown>', function()
			ts_move.goto_next('@block.outer', 'textobjects')
		end)

		local ts_repeat_move = require('nvim-treesitter-textobjects.repeatable_move')
		map(mode, ';', ts_repeat_move.repeat_last_move_next)
		map(mode, ',', ts_repeat_move.repeat_last_move_previous)

		local ts_select = require('nvim-treesitter-textobjects.select')
		map({ 'x', 'o' }, 'am', function()
			ts_select.select_textobject('@function.outer', 'textobjects')
		end)
		map({ 'x', 'o' }, 'im', function()
			ts_select.select_textobject('@function.inner', 'textobjects')
		end)
		map({ 'x', 'o' }, 'ad', function()
			ts_select.select_textobject('@loop.outer', 'textobjects')
		end)
		map({ 'x', 'o' }, 'id', function()
			ts_select.select_textobject('@loop.inner', 'textobjects')
		end)
	end,
})
