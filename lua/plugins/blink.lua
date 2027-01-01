vpack.add({
	src = 'https://github.com/folke/lazydev.nvim',
}, {
	on_event = {
		event = 'FileType',
		pattern = 'lua',
	},
	module = 'lazydev',
	opts = {
		library = {
			{ path = '${3rd}/luv/library', words = { 'vim%.uv' } },
		},
	},
})

-- blink.cmp and blink.pairs depend on this plugin.
vpack.add('https://github.com/saghen/blink.lib', {
	on_event = { event = 'User', pattern = 'VeryLazy' },
	needed_for = {
		'https://github.com/saghen/blink.cmp',
		'https://github.com/saghen/blink.pairs',
	},
})

local blink_cmp_event = { event = { 'InsertEnter', 'CmdlineEnter' } }
vpack.add('https://github.com/timrydefalk/blink-cmp-emoji', { on_event = blink_cmp_event })
vpack.add('https://github.com/rafamadriz/friendly-snippets', { on_event = blink_cmp_event })
vpack.add('https://github.com/saghen/blink.cmp', {
	on_event = blink_cmp_event,
	build = function()
		require('blink.cmp').build():pwait()
	end,
	config = function()
		require('blink.cmp').setup({
			keymap = {
				preset = 'enter',
				['<Tab>'] = { 'snippet_forward', 'fallback' },
				['<S-Tab>'] = { 'snippet_backward', 'fallback' },
			},
			fuzzy = {
				implementation = 'prefer_rust_with_warning',
			},
			cmdline = {
				enabled = true,
				keymap = {
					preset = 'default',
					['<Tab>'] = { 'show_and_insert_or_accept_single', 'select_next' },
					['<S-Tab>'] = { 'show_and_insert_or_accept_single', 'select_prev' },
				},
				completion = {
					menu = {
						auto_show = function()
							return vim.fn.getcmdtype() == ':'
						end,
					},
				},
			},
			appearance = {
				nerd_font_variant = 'normal',
			},
			signature = { enabled = false },
			completion = {
				ghost_text = { enabled = false },
				accept = { auto_brackets = { enabled = true } },
				documentation = {
					auto_show = false,
					auto_show_delay_ms = 500,
					treesitter_highlighting = true,
					window = {
						scrollbar = false,
						border = 'none',
					},
				},
				menu = {
					max_height = 8,
					scrollbar = true,
					border = 'none',
					draw = {
						padding = 1,
						gap = 1,
						columns = { { 'kind_icon' }, { 'label', 'kind', gap = 1 } },
						components = {
							kind_icon = {
								text = function(ctx)
									local kind_icon, _, is_default = MiniIcons.get('lsp', ctx.kind)
									if is_default then
										return ctx.kind_icon .. ctx.icon_gap
									end
									return kind_icon .. ctx.icon_gap
								end,
							},
							label = {
								width = { fill = true, max = 30 },
							},
							kind = {
								width = { fill = false },
							},
						},
						treesitter = { 'lsp' },
					},
				},
			},
			sources = {
				default = { 'emoji', 'lsp', 'buffer', 'path', 'snippets' },
				per_filetype = {
					lua = { inherit_defaults = true, 'lazydev' },
				},
				providers = {
					lazydev = {
						name = 'LazyDev',
						module = 'lazydev.integrations.blink',
					},
					emoji = {
						module = 'blink-cmp-emoji',
						name = 'blink-cmp-emoji',
						max_items = 10,
						min_keyword_length = 1,
						score_offset = 10,
						opts = {
							trigger = ';;',
						},
					},
				},
			},
		})
	end,
})

vpack.add({
	src = 'https://github.com/saghen/blink.pairs',
	version = vim.version.range('*'),
}, {
	on_event = {
		event = 'User',
		pattern = 'VeryLazy',
	},
	build = function()
		require('blink.pairs').build():pwait(60000)
	end,
	config = function()
		require('blink.pairs').setup({
			mappings = {
				enabled = true,
				cmdline = true,
				wrap = {
					['<C-b>'] = false,
					['<C-S-b>'] = 'motion',
					['<C-S-n>'] = 'motion_reverse',
				},
				pairs = {},
			},
			highlights = {
				enabled = true,
				cmdline = false,
				groups = { 'BlinkPairs' },
				unmatched_group = 'BlinkPairsUnmatched',
				matchparen = {
					enabled = true,
				},
			},
		})

		vim.api.nvim_set_hl(0, 'BlinkPairsUnmatched', { link = 'Error' })
	end,
})

vpack.add('https://github.com/saghen/blink.indent', {
	enable = false,
	on_event = { event = 'BufReadPost' },
	---@module 'blink.indent'
	---@type blink.indent.Config
	opts = {
		static = {
			-- whitespace_char = ' ',
			char = '▏',
		},
		scope = {
			char = '▏',
			indent_at_cursor = true,
			highlights = { 'BlinkIndentScope' },
		},
	},
})
