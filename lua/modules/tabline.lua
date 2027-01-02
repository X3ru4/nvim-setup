local api = vim.api

local Tab = {
	update = true,
	result = '',
	width = 0,
}

local Buf = {
	cur_idx = 1,
	last_idx = 1,
	update = true,
	result = '',
	cache = {},
}

---@return string, integer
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

---@return integer[]
local function listed_buffers()
	return vim.tbl_filter(function(buf)
		return api.nvim_get_option_value('buflisted', { buf = buf })
	end, api.nvim_list_bufs())
end

---@param buffers integer[]
---@param current integer Current buffer
---@return {
---  buf: integer,
---  name: string,
---  modified: boolean,
---  tail: string,
---  head: string,
---  unique: string,
---}[], integer
local function get_bufdata(buffers, current)
	local data = {}
	local groups = {}
	local current_idx
	for idx, buf in ipairs(buffers) do
		if not Buf.cache[buf] then
			local bufname = api.nvim_buf_get_name(buf)
			Buf.cache[buf] = {
				name = bufname,
				tail = bufname ~= '' and vim.fn.fnamemodify(bufname, ':t'):gsub('%%', '%%%%') or '[No Name]',
				head = bufname ~= '' and vim.fn.fnamemodify(bufname, ':h:t') or '',
			}
		end
		data[idx] = {
			buf = buf,
			name = Buf.cache[buf].name,
			modified = api.nvim_get_option_value('modified', { buf = buf }),
			tail = Buf.cache[buf].tail,
			head = Buf.cache[buf].head,
			unique = '',
		}
		if buf == current then
			current_idx = idx
		end
		if data[idx].name ~= '' then
			groups[data[idx].tail] = groups[data[idx].tail] or {}
			table.insert(groups[data[idx].tail], data[idx])
		end
	end
	for _, g in pairs(groups) do
		if #g > 1 then
			for _, d in ipairs(g) do
				local same = 0
				for _, o in ipairs(g) do
					if o.head == d.head then
						same = same + 1
					end
				end
				d.unique = (same > 1 and vim.fn.pathshorten(vim.fn.fnamemodify(d.name, ':h')) or d.head):gsub('%%', '%%%%')
					.. '/'
			end
		end
	end
	return data, current_idx
end

---@class Section.Opts
---@field [1] string
---@field [2]? string      -- Highlight group
---@field hlscope? boolean -- Expand highlight scope

---Main formatting for sections
---@return Section.Opts[]
local function get_section(data, current)
	local icon, icon_hl = '', '@text'
	if MiniIcons then
		icon, icon_hl = MiniIcons.get('file', data.tail)
	end
	return {
		{ data.buf == current and '▎' or ' ', 'Added', hlscope = true },
		{ icon .. ' ', icon_hl, hlscope = true },
		{ '', api.nvim_get_option_value('modified', { buf = data.buf }) and 'Changed' or nil },
		{ data.unique, 'Underlined', hlscope = true },
		{ data.tail },
		{ ' ' },
	}
end

---@param section Section.Opts[]
---@param len integer
local function sub_section(section, len)
	local sum = 0
	for idx, sect in ipairs(section) do
		local width = api.nvim_strwidth(sect[1])
		sum = sum + width
		if sum > len then
			if sum - len < width then
				local byte_end = vim.str_byteindex(section[idx][1], 'utf-32', width - (sum - len) - 1)
				section[idx][1] = section[idx][1]:sub(1, byte_end) .. '>'
			else
				section[idx] = nil
			end
		end
	end
end

---@param section Section.Opts[]
---@return integer
local function get_section_width(section)
	local t = {}
	for i, s in ipairs(section) do
		t[i] = s[1]
	end
	return api.nvim_strwidth(table.concat(t))
end

---@param section Section.Opts[]
---@return string
local function combine_section(section, primary_hl)
	local t = { '%#' .. primary_hl .. '#' }
	for _, sect in ipairs(section) do
		local result = sect[1]
		if sect[2] then
			result = '%$' .. sect[2] .. '$' .. result
		end
		if sect.hlscope then
			result = '%#(' .. result .. '%#)'
		end
		t[#t + 1] = result
	end
	return table.concat(t)
end

---@param section Section.Opts[]
---@param current boolean
---@param len? integer
---@return string
local function complete_section(section, current, len)
	local primary_hl = current and 'TabLineBufferSel' or 'TabLineBuffer'
	if len and len > 0 then
		sub_section(section, len)
	end
	return combine_section(section, primary_hl)
end

---@param tabswidth integer
---@return string
local function Buffers(tabswidth)
	if not Buf.update then
		return Buf.result
	end
	local buffers = listed_buffers()
	if not next(buffers) then
		return Buf.result
	end
	local max_width = vim.o.columns - tabswidth
	local current = api.nvim_get_current_buf()
	local data, cidx = get_bufdata(buffers, current)
	Buf.cur_idx = math.min(cidx or Buf.cur_idx, #buffers)
	Buf.last_idx = math.max(1, math.min(Buf.last_idx, Buf.cur_idx))

	local widths = {}
	local sections = {}
	for i, d in ipairs(data) do
		sections[i] = get_section(d, current)
		widths[i] = get_section_width(sections[i])
	end

	local sum = 0
	for i = Buf.last_idx, Buf.cur_idx do
		sum = sum + widths[i]
	end
	while sum > max_width and Buf.last_idx < Buf.cur_idx do
		sum = sum - widths[Buf.last_idx]
		Buf.last_idx = Buf.last_idx + 1
	end
	if max_width - sum > 0 and Buf.last_idx > 1 then
		Buf.last_idx = Buf.last_idx - 1
	end

	local result = {}
	local i, len = Buf.last_idx, 0
	while i <= #buffers do
		local section = complete_section(sections[i], data[i].buf == current)
		len = len + widths[i]
		if len >= max_width and i > Buf.cur_idx then
			section = complete_section(sections[i], false, widths[i] - (len - max_width))
			result[#result + 1] = section
			break
		end
		result[#result + 1] = section
		i = i + 1
	end

	Buf.update = false
	Buf.result = table.concat(result) .. '%*'
	return Buf.result
end

local function TabLine()
	local tabs, tabswidth = Tabs()
	return Buffers(tabswidth) .. '%=' .. tabs
end

local hl = require('modules.highlight')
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
		Buf.update = true
	end,
})
api.nvim_create_autocmd({ 'BufEnter', 'BufFilePre', 'BufDelete', 'BufNewFile', 'BufNew' }, {
	callback = function(ev)
		Buf.update = true
		if ev.event == 'BufDelete' then
			Buf.cache[ev.buf] = nil
		end
	end,
})
api.nvim_create_autocmd('OptionSet', {
	pattern = 'modified',
	callback = function()
		Buf.update = true
		api.nvim__redraw({ tabline = true })
	end,
})
api.nvim_create_autocmd('VimResized', {
	callback = function()
		Tab.update = true
		Buf.update = true
	end,
})

return TabLine
