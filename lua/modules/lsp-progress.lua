local api = vim.api
local ns = api.nvim_create_namespace('LspProgress')
local title = '  Lsp Progress '
local title_width = api.nvim_strwidth(title)
local win, buf, id, timer

local function get_width(content)
	local t = {}
	for i, c in ipairs(content) do
		t[i] = c[1]
	end
	return api.nvim_strwidth(table.concat(t))
end

local function open_win(content)
	local width = get_width(content)
	local win_width = width < title_width and title_width or width

	if not buf or not api.nvim_buf_is_valid(buf) then
		buf = api.nvim_create_buf(false, true)
		api.nvim_set_option_value('modifiable', false, { buf = buf })
	end

	if not win or not api.nvim_win_is_valid(win) then
		win = api.nvim_open_win(buf, false, {
			style = 'minimal',
			relative = 'editor',
			anchor = 'NE',
			border = 'none',
			focusable = false,
			noautocmd = true,
			title = title,
			row = vim.o.lines - 2,
			col = vim.o.columns,
			height = 1,
			width = win_width,
		})
	end
	if win and api.nvim_win_is_valid(win) then
		api.nvim_win_resize(win, win_width, -1)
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
	group = api.nvim_create_augroup('LspProgress', { clear = true }),
	callback = function(ev)
		local value = ev.data.params.value
		if not value then
			return
		end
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

		local content = {
			{ ' ' },
			{ client, 'Function' },
			{ ': ' },
			{ value.title .. ' ' },
			{ percent .. '% ', 'Statement' },
			{ message, kind == 'end' and 'Added' or 'Changed' },
			{ ' ' },
		}
		open_win(content)
	end,
})
