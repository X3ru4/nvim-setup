local api = vim.api

local Tab = {
	update = true,
	result = '',
	width = 0,
}
local function Tabs()
	if not Tab.update then
		return Tab.result, Tab.width
	end
	local tabs = api.nvim_list_tabpages()
	if #tabs < 2 then
		return '', 0
	end
	Tab.result = ''
	Tab.width = 0
	local current = api.nvim_get_current_tabpage()
	for _, tab in ipairs(tabs) do
		local tabnr = api.nvim_tabpage_get_number(tab)
		local hl = tab == current and '%#TabLineTabSel#' or '%#TabLineTab#'
		local prefix = hl .. (tab == current and ' ' or '▏')
		Tab.result = Tab.result .. prefix .. tabnr .. ' '
		Tab.width = Tab.width + #tostring(tabnr) + 2
	end
	Tab.update = false
	return Tab.result, Tab.width
end

local function listed_buffers()
	return vim.tbl_filter(function(buf)
		return api.nvim_get_option_value('buflisted', { buf = buf })
	end, api.nvim_list_bufs())
end

local function get_bufdata(buffers, current)
	local data = {}
	local current_idx
	for idx, buf in ipairs(buffers) do
		local bufname = api.nvim_buf_get_name(buf)
		data[idx] = {
			buf = buf,
			name = bufname,
			modified = api.nvim_get_option_value('modified', { buf = buf }),
			tail = bufname ~= '' and vim.fn.fnamemodify(bufname, ':t'):gsub('%%', '%%%%') or '[No Name]',
			head = bufname ~= '' and vim.fn.fnamemodify(bufname, ':h:t'):gsub('%%', '%%%%') or '',
			unique = '',
		}
		if buf == current then
			current_idx = idx
		end
	end
	for i1, d1 in pairs(data) do
		for i2, d2 in pairs(data) do
			if i1 == i2 or d1.name == '' or d1.unique ~= '' or d2.unique ~= '' then
				break
			end
			if d1.tail == d2.tail then
				if d1.head == d2.head then
					d1.unique = vim.fn.pathshorten(vim.fn.fnamemodify(d1.name, ':h')) .. '/'
					d2.unique = vim.fn.pathshorten(vim.fn.fnamemodify(d2.name, ':h')) .. '/'
				else
					d1.unique = d1.head .. '/'
					d2.unique = d2.head .. '/'
				end
			end
		end
	end
	return data, current_idx
end

local function get_section(data)
	local icon, icon_hl = MiniIcons.get('file', data.tail)
	return {
		{ ' ' },
		{ icon .. ' ', icon_hl, lock = true },
		{ '', data.modified and 'Changed' or nil },
		{ data.unique, 'Underlined', lock = true },
		{ data.tail },
		{ ' ' },
	}
end

local function sub_section(section, len)
	local l = 0
	for idx, val in ipairs(section) do
		local width = vim.fn.strdisplaywidth(val[1])
		l = l + width
		if l > len then
			if l - len < width then
				section[idx][1] = vim.fn.strcharpart(section[idx][1], 0, width - (l - len))
			else
				section[idx] = nil
			end
		end
	end
end

local function get_section_width(section)
	local t = {}
	for _, val in ipairs(section) do
		table.insert(t, val[1])
	end
	return vim.fn.strdisplaywidth(table.concat(t))
end

local function combine_section(section, primary_hl)
	local result = { '%#' .. primary_hl .. '#' }
	for _, val in ipairs(section) do
		local str = val[1]
		if val[2] then
			str = '%$' .. val[2] .. '$' .. str
		end
		if val.lock then
			str = '%#(' .. str .. '%#)'
		end
		table.insert(result, str)
	end
	return table.concat(result)
end

local function complete_section(data, current, len)
	local primary_hl = data.buf == current and 'TabLineBufferSel' or 'TabLineBuffer'
	local section = get_section(data)
	if len and len > 0 then
		sub_section(section, len)
	end
	return combine_section(section, primary_hl), get_section_width(section)
end

local function sections_len(data, start, _end)
	local len = 0
	for i = start, _end do
		len = len + get_section_width(get_section(data[i]))
	end
	return len
end

local B = {
	cur_idx = 1,
	last_idx = 1,
	update = true,
	result = '',
}
local function Buffers(tabswidth)
	if not B.update then
		return B.result
	end
	local result = { '' }
	local buffers = listed_buffers()
	if not next(buffers) then
		return ''
	end
	local max_width = vim.o.columns - tabswidth
	local current = api.nvim_get_current_buf()
	local data, cidx = get_bufdata(buffers, current)
	B.cur_idx = cidx or B.cur_idx
	B.last_idx = B.cur_idx < B.last_idx and B.cur_idx or B.last_idx

	while sections_len(data, B.last_idx, B.cur_idx) > max_width do
		B.last_idx = B.last_idx + 1
	end

	local i, len = B.last_idx, 0
	while i <= #buffers do
		local section, width = complete_section(data[i], current)
		len = len + width
		if len >= max_width then
			section = complete_section(data[i], current, width - (len - max_width))
			table.insert(result, section)
			break
		end
		table.insert(result, section)
		i = i + 1
	end

	B.update = false
	B.result = table.concat(result) .. '%*'
	return B.result
end

local function TabLine()
	local tabs, tabswidth = Tabs()
	return Buffers(tabswidth) .. '%=' .. tabs
end

local hl = require('utils.highlight')
hl.add_hook(function()
	hl.set('TabLineTab', { link = 'TabLine' })
	hl.set('TabLineTabSel', {
		fg = hl.getbg('TabLine'),
		bg = hl.getfg('Added'),
	})
	hl.set('TabLineBuffer', { link = 'TabLineFill' })
	hl.set('TabLineBufferSel', { link = 'TabLine' })
end, true)

api.nvim_create_autocmd({ 'TabNew', 'TabClosedPre', 'TabEnter', 'TabMoved' }, {
	callback = function()
		Tab.update = true
	end,
})
api.nvim_create_autocmd({ 'BufEnter', 'BufFilePre', 'BufDelete', 'BufNewFile', 'BufNew' }, {
	callback = function()
		B.update = true
	end,
})
api.nvim_create_autocmd('OptionSet', {
	pattern = 'modified',
	callback = function()
		B.update = true
		vim.cmd.redrawtabline()
	end,
})
api.nvim_create_autocmd('VimResized', {
	callback = function()
		B.update = true
		Tab.update = true
	end,
})

return TabLine
