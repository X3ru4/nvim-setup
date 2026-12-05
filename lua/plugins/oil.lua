return {
	'stevearc/oil.nvim',
	cmd = 'Oil',
	keys = {
		{ '<leader>e', '<cmd>Oil<cr>', desc = 'Open oil home' },
		{ '<leader>E', '<cmd>Oil .<cr>', desc = 'Open oil' },
		'gf',
	},
	config = function()
		local Fzf = require('fzf-lua')
		local Oil = require('oil')

		function _G.get_oil_winbar()
			local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
			local dir = Oil.get_current_dir(bufnr)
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

		local function advance_open()
			vim.ui.input({ prompt = prompt, completion = 'file' }, function(input)
				if input then
					if input:sub(1, 1) == '@' then
						local what = input:sub(2)
						local dir = alias[what]
						if dir then
							Oil.open(dir)
						else
							local ok, stdpath = pcall(vim.fn.stdpath, what)
							if ok and type(stdpath) == 'string' then
								Oil.open(stdpath)
							else
								vim.notify('Where "' .. what .. '"?', vim.log.levels.INFO, { title = 'oil.nvim', icon = '󰏇 ' })
							end
						end
					else
						Oil.open(input)
					end
				end
			end)
		end

		Oil.setup({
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
					advance_open,
					mode = 'n',
				},
				['gf'] = {
					function()
						vim.ui.input({ prompt = prompt, completion = 'file', default = '~/' }, function(input)
							if input then
								Oil.open(input)
							end
						end)
					end,
					mode = 'n',
				},
				['<leader>ff'] = {
					function()
						Fzf.files({ cwd = Oil.get_current_dir(0) })
					end,
					mode = 'n',
				},
				['<leader>fg'] = {
					function()
						Fzf.live_grep({ cwd = Oil.get_current_dir(0) })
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
}
