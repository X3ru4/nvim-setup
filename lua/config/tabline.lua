local api = vim.api

local function list_buf()
	return vim.tbl_filter(function(buf)
		return vim.bo[buf].buflisted
	end, api.nvim_list_bufs())
end

local function get_bufdata()
	local data = {}
	for _, buf in ipairs(list_buf()) do
		local bufname = api.nvim_buf_get_name(buf)
		table.insert(data, {
			buf = buf,
			name = bufname,
			tail = bufname ~= '' and vim.fn.fnamemodify(bufname, ':t') or '[No Name]',
			unique = '',
		})
	end
	for idx1, chunk1 in ipairs(data) do
		if #data[idx1].unique > 0 and chunk1.name ~= '' then
			for idx2, chunk2 in ipairs(data) do
				if idx1 ~= idx2 and #data[idx2].unique > 0 and chunk1.tail == chunk2.tail then
					if chunk1.head == chunk2.head then
						data[idx1].unique = vim.fn.pathshorten(vim.fn.fnamemodify(chunk1.name, ':~:h')) .. '/'
						data[idx2].unique = vim.fn.pathshorten(vim.fn.fnamemodify(chunk2.name, ':~:h')) .. '/'
					else
						data[idx1].unique = vim.fs.dirname(chunk1.name) .. '/'
						data[idx2].unique = vim.fs.dirname(chunk2.name) .. '/'
					end
				end
			end
		end
	end
	return data
end

local TabsWidth = 0
local B = {
	update = true,
	str = '',
	bufdata = {},
	start_idx = 1,
	end_idx = 1,
	current_idx = 1,
	started = false,
}
local function Buffers()
	if not B.update then
		return B.str
	end
	local bufs = list_buf()
	if #B.bufdata ~= #bufs then
		B.bufdata = get_bufdata()
	else
		for idx, data in ipairs(B.bufdata) do
			if data.buf ~= bufs[idx] then
				B.bufdata = get_bufdata()
				break
			end
		end
	end
	if not next(B.bufdata) then
		return B.str
	end
	local contents = {}
	local widths = {}
	local max_width = vim.o.columns - TabsWidth
	local current_buf = api.nvim_get_current_buf()
	for idx, data in ipairs(B.bufdata) do
		local content = ' ' .. data.unique .. data.tail .. (vim.bo[data.buf].modified and '[+]' or '') .. ' '
		contents[idx] = content
		widths[idx] = vim.fn.strdisplaywidth(content)
		if data.buf == current_buf then
			B.current_idx = idx
		end
	end

	B.start_idx = math.min(B.start_idx, #widths)
	B.end_idx = math.min(B.end_idx, #widths)

	if not B.started or B.current_idx < B.start_idx or B.current_idx > B.end_idx then
		if not B.started or B.current_idx > B.end_idx then
			local i, l = B.start_idx, 0
			while i < #widths and l + widths[i] < max_width do
				l = l + widths[i]
				i = i + 1
			end
			B.end_idx = B.current_idx > i and B.current_idx or i
			local rev_i, rev_l = B.end_idx, 0
			while rev_i > 0 and rev_l + widths[rev_i] < max_width do
				rev_l = rev_l + widths[rev_i]
				rev_i = rev_i - 1
			end
			B.start_idx = rev_i > 0 and rev_i or 1
		end
		if B.current_idx < B.start_idx then
			B.start_idx = B.current_idx
			local i, l = B.start_idx, 0
			while i < #widths and l + widths[i] < max_width do
				l = l + widths[i]
				i = i + 1
			end
			B.end_idx = i
		end
	end
	B.started = true
	B.str = ''

	local idx = B.start_idx
	local len = 0
	while idx <= B.end_idx do
		len = len + widths[idx]
		local content = contents[idx]
		local primary_hl = B.bufdata[idx].buf == current_buf and 'TabLineBufferCurrent' or 'TabLineBuffer'
		local accent_hl = vim.bo[B.bufdata[idx].buf].modified and '%$TabLineBufferModified$' or ''
		local hl = '%#' .. primary_hl .. '#' .. accent_hl
		if len > max_width and B.current_idx == B.start_idx then
			content = vim.fn.strcharpart(content, 0, widths[idx] - (len - max_width))
		end
		B.str = B.str .. hl .. content
		idx = idx + 1
	end

	B.str = B.str .. '%*'
	B.update = false
	return B.str
end

local TabsUpdate = true
local TabsCache = ''
local function Tabs()
	if not TabsUpdate then
		return TabsCache
	end
	local tabs = api.nvim_list_tabpages()
	if #tabs < 2 then
		TabsWidth = 0
		return ''
	end
	local current_tab = api.nvim_get_current_tabpage()
	TabsCache = ''
	TabsWidth = 0
	for _, tab in ipairs(tabs) do
		local tabnr = api.nvim_tabpage_get_number(tab)
		local tabnr_str = tostring(tabnr)
		TabsCache = table.concat({
			TabsCache,
			'%',
			tabnr_str,
			'T',
			'%#',
			tab == current_tab and 'TabLineTabCurrent' or 'TabLineTab',
			'#',
			tab ~= current_tab and '%$TabLineTabSep$▏' or ' ',
			tabnr_str,
			' %T',
		})
		TabsWidth = TabsWidth + #tostring(tab) + 2
	end
	TabsCache = TabsCache .. '%*'
	return TabsCache
end

local function TabLine()
	local tabs = Tabs()
	return Buffers() .. '%=' .. tabs
end

local augroup = api.nvim_create_augroup('TabLineAG', { clear = true })
api.nvim_create_autocmd({ 'BufEnter', 'BufLeave', 'BufFilePre' }, {
	group = augroup,
	callback = function()
		B.update = true
	end,
})
api.nvim_create_autocmd('OptionSet', {
	group = augroup,
	pattern = 'modified',
	callback = function()
		B.update = true
		vim.cmd.redrawtabline()
	end,
})
api.nvim_create_autocmd({ 'TabNew', 'TabClosed', 'TabEnter', 'TabMoved' }, {
	group = augroup,
	callback = function()
		TabsUpdate = true
		B.update = true
		vim.cmd.redrawtabline()
	end,
})

local hl = require('utils.highlight')
hl.add_hook(function()
	local fill = hl.get('TabLineFill')
	local tabline = hl.get('TabLine')
	hl.set('TabLineBuffer', { fg = fill.fg, bg = fill.bg })
	hl.set('TabLineBufferCurrent', { fg = tabline.fg, bg = hl.getbg('TabLineSel') })
	hl.set('TabLineBufferModified', { fg = hl.getfg('Changed') })
	hl.set('TabLineTab', { link = 'Normal' })
	hl.set('TabLineTabCurrent', { fg = hl.getfg('Added'), bold = true, reverse = true })
	hl.set('TabLineTabSep', { fg = tabline.fg })
end, true)

return TabLine
