VPack.add('https://github.com/X3ru4/boole.nvim', {
	on_event = { event = 'BufReadPost' },
	module = 'boole',
	---@module 'boole'
	---@type boole.config
	opts = {
		presets = { 'colors', 'weekdays', 'months' },
		additions = {
			{ 'continue', 'break' },
		},
		allow_caps_additions = {
			{ 'true', 'false' },
			{ 'light', 'dark' },
		},
		maximum_loop = false,
	},
})
