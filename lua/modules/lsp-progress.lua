local api = vim.api
local ns = api.nvim_create_namespace('LspProgress')
local augroup = api.nvim_create_augroup('LspProgress', { clear = true })
local win, buf, id, timer

local function get_width(content)
	local t = {}
	for i, c in ipairs(content) do
		t[i] = c[1]
	end
	return api.nvim_strwidth(table.concat(t))
end

local function ensure_buf()
	if not buf or not api.nvim_buf_is_valid(buf) then
		buf = api.nvim_create_buf(false, true)
		api.nvim_set_option_value('modifiable', false, { buf = buf })
	end
end

local function ensure_win(conf)
	conf = conf or {}
	local default = {
		style = 'minimal',
		relative = 'editor',
		border = 'none',
		focusable = false,
		noautocmd = true,
	}
	if not win or not api.nvim_win_is_valid(win) then
		win = api.nvim_open_win(buf, false, vim.tbl_deep_extend('force', default, conf))
	end
end

local function get_content(ev)
	local value = ev.data.params.value
	local client = vim.lsp.get_client_by_id(ev.data.client_id).name
	local kind = value.kind
	local message = value.message or ''
	local percent = value.percentage or 0

	if kind == 'begin' then
		message = 'Starting…'
	end
	if kind == 'end' then
		message = 'Done ✓'
		percent = 100
	end

	return {
		{ ' ' },
		{ client, 'Function' },
		{ ': ' },
		{ value.title .. ' ' },
		{ percent .. '% ', 'Statement' },
		{ message, kind == 'end' and 'Added' or 'Changed' },
		{ ' ' },
	}
end

local function open_win(ev)
	local content = get_content(ev)
	local width = get_width(content)
	ensure_buf()
	ensure_win({
		row = vim.o.lines - 2,
		col = vim.o.columns,
		height = 1,
		width = width,
	})

	if win and api.nvim_win_is_valid(win) then
		api.nvim_win_resize(win, width, -1)
	end

	id = api.nvim_buf_set_extmark(buf, ns, 0, 0, {
		virt_text = content,
		virt_text_pos = 'inline',
		id = id,
	})

	if not timer or (timer and timer:is_closing()) then
		timer = vim.uv.new_timer()
	else
		timer:stop()
		timer:start(
			1500,
			0,
			vim.schedule_wrap(function()
				if win and api.nvim_win_is_valid(win) then
					api.nvim_win_hide(win)
				end
				timer:stop()
				timer:close()
			end)
		)
	end
end

api.nvim_create_autocmd('LspProgress', {
	group = augroup,
	callback = function(ev)
		if not ev.data.params.value then
			return
		end
		open_win(ev)
	end,
})

api.nvim_create_autocmd({ 'CmdlineEnter', 'CmdlineLeave' }, {
	group = augroup,
	callback = function()
		if win and api.nvim_win_is_valid(win) then
			vim.schedule(function()
				api.nvim_win_set_config(win, {
					relative = 'editor',
					row = vim.o.lines - 2 - vim.o.cmdheight,
					col = vim.o.columns,
				})
			end)
		end
	end,
})
