vpack.add('https://github.com/MeanderingProgrammer/render-markdown.nvim', {
	on_event = {
		event = 'FileType',
		pattern = 'markdown',
	},
	module = 'render-markdown',
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {
		completions = {
			blink = { enabled = true },
		},
	},
})
