vpack.add('https://github.com/stevearc/oil.nvim', {
	on_event = {
		event = 'User',
		pattern = 'VeryLazy',
	},
	config = function()
		local oil = require('oil')

		function _G.get_oil_winbar()
			local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
			local dir = oil.get_current_dir(bufnr)
			if dir then
				return '%#Label#' .. vim.fn.fnamemodify(dir, ':~')
			else
				-- If there is no current directory (e.g. over ssh), just show the buffer name
				return '%#Label#' .. vim.api.nvim_buf_get_name(0)
			end
		end

		local prompt = ' Open: '
		local alias = {
			termux = '~/.termux/',
			storage = '~/storage/',
			fish = '~/.config/fish/',
			plugin = '~/.local/share/nvim/site/pack/core/opt/',
		}

		vim.keymap.set('n', '<leader>e', oil.open, { desc = 'Open Oil' })
		vim.keymap.set('n', '<leader>E', function()
			oil.open('.')
		end, { desc = 'Open Oil' })

		oil.setup({
			win_options = {
				winbar = '%!v:lua.get_oil_winbar()',
			},
			confirmation = {
				border = nil,
				win_options = {},
			},
			progress = {
				border = nil,
				win_options = {},
			},
			delete_to_trash = false,
			use_default_keymaps = false,
			keymaps = {
				['<C-j>'] = { 'actions.select', opts = { vertical = true } },
				['<C-h>'] = { 'actions.select', opts = { horizontal = true } },
				['<C-t>'] = { 'actions.select', opts = { tab = true } },
				['<C-p>'] = 'actions.preview',
				['<C-l>'] = 'actions.refresh',
				['<CR>'] = 'actions.select',
				['<BS>'] = { 'actions.parent', mode = 'n' },
				['_'] = { 'actions.open_cwd', mode = 'n' },
				['q'] = { 'actions.close', mode = 'n' },
				['.'] = { 'actions.toggle_hidden', mode = 'n' },
				['g?'] = { 'actions.show_help', mode = 'n' },
				['gs'] = { 'actions.change_sort', mode = 'n' },
				['gx'] = 'actions.open_external',
				['gw'] = {
					function()
						vim.ui.input({ prompt = prompt, completion = 'file' }, function(input)
							if input then
								if input:sub(1, 1) == '@' then
									local what = input:sub(2)
									local dir = alias[what]
									if dir then
										oil.open(dir)
									else
										local ok, stdpath = pcall(vim.fn.stdpath, what)
										if ok and type(stdpath) == 'string' then
											oil.open(stdpath)
										else
											vim.notify('Where "' .. what .. '"?', vim.log.levels.INFO, { title = 'oil.nvim', icon = '󰏇 ' })
										end
									end
								else
									oil.open(input)
								end
							end
						end)
					end,
					mode = 'n',
				},
			},
			columns = {
				-- 'permissions',
				'size',
				'icon',
				-- 'mtime',
			},
		})
	end,
})

vpack.add('https://github.com/malewicz1337/oil-git.nvim', {
	on_event = {
		event = 'FileType',
		pattern = 'oil',
	},
	module = 'oil-git',
	opts = {
		show_branch = false,
		highlights = {
			OilGitAdded = { link = 'Added' },
			OilGitBranch = { link = 'Keyword' },
			OilGitModified = { link = 'Changed' },
			OilGitRenamed = { link = 'Changed' },
			OilGitDeleted = { link = 'Removed' },
			OilGitCopied = { link = 'DiagnosticHint' },
			OilGitConflict = { link = 'Function' },
			OilGitUntracked = { link = 'Comment' },
			OilGitIgnored = { link = 'Ignore' },
		},
	},
})
