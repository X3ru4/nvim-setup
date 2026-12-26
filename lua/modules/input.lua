local api = vim.api
local augroup = api.nvim_create_augroup('MyInput', { clear = true })
local min_width = 25

local function close(win)
	vim.cmd.stopinsert()
	if api.nvim_win_is_valid(win) then
		api.nvim_win_close(win, true)
	end
end

local win
---@param opts? vim.ui.input.Opts Additional options. See |input()|
---@param on_confirm fun(input?: string)
---               Called once the user confirms or abort the input.
---               `input` is what the user typed (it might be
---               an empty string if nothing was entered), or
---               `nil` if the user aborted the dialog.
---@diagnostic disable-next-line: duplicate-set-field
vim.ui.input = function(opts, on_confirm)
	opts = opts or {}
	local buf = api.nvim_create_buf(false, true)
	local map = vim.keymap.set

	win = api.nvim_open_win(buf, true, {
		relative = 'cursor',
		title = ' 󰌌 Input ',
		title_pos = 'left',
		width = min_width,
		height = 1,
		row = 1,
		col = 0,
		style = 'minimal',
	})

	api.nvim_set_option_value('bufhidden', 'delete', { buf = buf })
	api.nvim_set_option_value('filetype', 'input', { buf = buf })
	api.nvim_set_option_value('statuscolumn', '%#Title#' .. (opts.prompt or '> ') .. '%*', { win = win })
	api.nvim_set_option_value('winfixbuf', true, { win = win })
	api.nvim_set_option_value('wrap', true, { win = win })

	map({ 'n', 'i' }, '<esc>', function()
		close(win)
		on_confirm(nil)
	end, { buf = buf, nowait = true })
	map({ 'n', 'i' }, '<cr>', function()
		local input = api.nvim_buf_get_lines(buf, 0, 1, false)[1]
		close(win)
		on_confirm(input)
	end, { buf = buf, nowait = true })

	if opts.default then
		api.nvim_buf_set_text(buf, 0, 0, 0, 0, opts.default)
	end

	vim.cmd.startinsert({ bang = true })
end

api.nvim_create_autocmd({ 'TextChanged', 'TextChangedI' }, {
	group = augroup,
	callback = function(ev)
		if win ~= ev.win then
			return
		end
		local statuscol_width = api.nvim_strwidth(vim.wo[win].statuscolumn:match('%%#Title#(.*)%%'))
		local line_width = statuscol_width + api.nvim_strwidth(api.nvim_buf_get_lines(ev.buf, 0, 1, false)[1])
		local width = api.nvim_win_get_width(win)
		if line_width >= width then
			api.nvim_win_resize(ev.win, width + 1, -1)
		else
			api.nvim_win_resize(ev.win, math.max(min_width, line_width + 1), -1)
		end
	end,
})
