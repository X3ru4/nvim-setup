VPack.add('https://github.com/nvim-mini/mini.nvim', {
	config = function()
		--- Module MiniIcons
		require('mini.icons').setup({
			lsp = {
				['function'] = { glyph = '' },
			},
		})

		VPack.lazy.on_event('User', 'VeryLazy', function()
			--- Module MiniAi
			require('mini.ai').setup({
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
			})

			--- Module MiniClue
			local MiniClue = require('mini.clue')
			MiniClue.setup({
				triggers = {
					-- Leader triggers
					{ mode = 'n', keys = '<Leader>' },
					{ mode = 'x', keys = '<Leader>' },

					-- Built-in completion
					{ mode = 'i', keys = '<C-x>' },

					-- `g` key
					{ mode = 'n', keys = 'g' },
					{ mode = 'x', keys = 'g' },

					-- Marks
					{ mode = 'n', keys = '\'' },
					{ mode = 'n', keys = '`' },
					{ mode = 'x', keys = '\'' },
					{ mode = 'x', keys = '`' },

					-- Registers
					{ mode = 'n', keys = '"' },
					{ mode = 'x', keys = '"' },
					{ mode = 'i', keys = '<C-r>' },
					{ mode = 'c', keys = '<C-r>' },

					-- Window commands
					{ mode = 'n', keys = '<C-w>' },

					-- `z` key
					{ mode = 'n', keys = 'z' },
					{ mode = 'x', keys = 'z' },

					-- [ and ]
					{ mode = 'n', keys = '[' },
					{ mode = 'x', keys = '[' },
					{ mode = 'n', keys = ']' },
					{ mode = 'x', keys = ']' },
				},

				clues = {
					-- Enhance this by adding descriptions for <Leader> mapping groups
					MiniClue.gen_clues.builtin_completion(),
					MiniClue.gen_clues.g(),
					MiniClue.gen_clues.marks(),
					MiniClue.gen_clues.registers(),
					MiniClue.gen_clues.square_brackets(),
					MiniClue.gen_clues.windows(),
					MiniClue.gen_clues.z(),
				},

				-- Clue window settings
				window = {
					-- Floating window config
					config = {
						border = nil,
					},

					-- Delay before showing clue window
					delay = 200,

					-- Keys to scroll inside the clue window
					scroll_down = '<C-d>',
					scroll_up = '<C-u>',
				},
			})

			--- Module MiniGit
			require('mini.git').setup()
			vim.keymap.set('n', '<leader>gr', MiniGit.show_range_history, { desc = 'Show range history' })
			vim.keymap.set('n', '<leader>gd', MiniGit.show_diff_source, { desc = 'Show diff source' })
			vim.keymap.set('n', '<leader>gc', MiniGit.show_at_cursor, { desc = 'Show at cursor' })

			--- Module MiniHipatterns
			require('mini.hipatterns').setup({
				highlighters = {
					-- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
					fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
					hack = { pattern = '%f[%w]()HACK()%f[%W]', group = 'MiniHipatternsHack' },
					todo = { pattern = '%f[%w]()TODO()%f[%W]', group = 'MiniHipatternsTodo' },
					note = { pattern = '%f[%w]()NOTE()%f[%W]', group = 'MiniHipatternsNote' },

					perf = { pattern = '%f[%w]()PERF()%f[%W]', group = 'MiniHipatternsHack' },
					optimize = { pattern = '%f[%w]()OPTIMIZE()%f[%W]', group = 'MiniHipatternsHack' },
					buf = { pattern = '%f[%w]()BUG()%f[%W]', group = 'MiniHipatternsFixme' },
					review = { pattern = '%f[%w]()REVIEW()%f[%W]', group = 'MiniHipatternsTodo' },
				},
			})
		end)

		---Module MiniAlign
		VPack.lazy.on_keys({
			{ mode = { 'n', 'x' }, keys = 'ga', opts = { desc = 'Align' } },
			{ mode = { 'n', 'x' }, keys = 'gA', opts = { desc = 'Align with preview' } },
		}, function()
			-- Module mappings. Use `''` (empty string) to disable one.
			require('mini.align').setup({
				mappings = {
					start = 'ga',
					start_with_preview = 'gA',
				},

				-- Modifiers changing alignment steps and/or options

				-- Default options controlling alignment process
				options = {
					split_pattern = '',
					justify_side = 'left',
					merge_delimiter = '',
				},

				-- Default steps performing alignment (if `nil`, default is used)
				steps = {
					pre_split = {},
					split = nil,
					pre_justify = {},
					justify = nil,
					pre_merge = {},
					merge = nil,
				},

				-- Whether to disable showing non-error feedback
				-- This also affects (purely informational) helper messages shown after
				-- idle time if user input is required.
				silent = true,
			})
		end)

		--- Module MiniDiff
		VPack.lazy.on_event('BufReadPost', '*', function()
			vim.keymap.set('n', '<leader>go', function()
				MiniDiff.toggle_overlay(0)
			end, { desc = 'Toggle diff overlay' })
			require('mini.diff').setup({
				view = {
					-- Visualization style. Possible values are 'sign' and 'number'.
					---@type "sign"|"number"
					style = 'number',

					-- Signs used for hunks with 'sign' view
					-- signs = { add = '', change = '', delete = '' },
					signs = { add = '▎', change = '▎', delete = '▎' },
				},
			})

			--- Module MiniIndentscope
			require('mini.indentscope').setup({
				draw = {
					delay = 0,
					-- disable animation
					-- animation = function()
					-- 	return 0
					-- end,
				},
				options = {
					-- Whether to first check input line to be a border of adjacent scope.
					-- Use it if you want to place cursor on function header to get scope of
					-- its body.
					try_as_border = true,
				},
				symbol = '│',
			})
		end)

		--- Module MiniMove
		VPack.lazy.on_keys({
			{ mode = { 'n', 'x' }, keys = '<A-h>' },
			{ mode = { 'n', 'x' }, keys = '<A-l>' },
			{ mode = { 'n', 'x' }, keys = '<A-j>' },
			{ mode = { 'n', 'x' }, keys = '<A-k>' },
		}, require('mini.move').setup)

		--- Module MiniSurround
		VPack.lazy.on_keys({
			{ mode = { 'n', 'x' }, keys = '<leader>sa' },
			{ mode = { 'n', 'x' }, keys = '<leader>sd' },
			{ mode = { 'n', 'x' }, keys = '<leader>sf' },
			{ mode = { 'n', 'x' }, keys = '<leader>sF' },
			{ mode = { 'n', 'x' }, keys = '<leader>sr' },
		}, function()
			require('mini.surround').setup({
				mappings = {
					add = '<leader>sa',
					delete = '<leader>sd',
					find = '<leader>sf',
					find_left = '<leader>sF',
					replace = '<leader>sr',
					suffix_last = 'l',
					suffix_next = 'n',
				},
				silent = true,
			})
		end)
	end,
})
