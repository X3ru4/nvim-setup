return {
	'nvim-mini/mini.hipatterns',
	event = 'VeryLazy',
	opts = {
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
	},
}
