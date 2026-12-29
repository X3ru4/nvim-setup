local api = vim.api
local augroup = api.nvim_create_augroup('packload', { clear = true })
local build = {}
local M = {}

M.plugins = {}

---@alias packload.PlugData { spec: vim.pack.Spec, path: string }

---@class packload.Spec
---@field build? fun(plug_data: packload.PlugData)
---@field module? string
---@field opts? table
---@field config? fun(plug_data: packload.PlugData)
---@field init? fun(plug_data: packload.PlugData)
---@field on_event? { event: vim.api.keyset.events, pattern?: any }
---@field enable? boolean

---@param f? function
---@param ... any
local function checkf(f, ...)
	if f then
		f(...)
	end
end

---@param plug_data packload.PlugData
local function setup(plug_data)
	local data = plug_data.spec.data or {} ---@type packload.Spec
	if data.enable == false then
		return
	end
	build[plug_data.spec.src] = data.build
	checkf(data.init, plug_data)
	vim.cmd.packadd(plug_data.spec.name)
	if data.opts then
		---@diagnostic disable-next-line: param-type-mismatch
		require(data.module or plug_data.spec.name).setup(data.opts)
	else
		checkf(data.config, plug_data)
	end
end

---@param force? boolean
function M.clean(force)
	local unused = {}
	for _, plug in ipairs(vim.pack.get()) do
		if not plug.active then
			table.insert(unused, plug.spec.name)
		end
	end
	if next(unused) then
		vim.pack.del(unused, { force = force })
	end
	api.nvim_echo({
		{ '[vpack]', 'Title' },
		{ ': ' },
		{ 'Cleaned', 'Added' },
	}, false)
end

---@param plug_data packload.PlugData
function M.load(plug_data)
	local data = plug_data.spec.data ---@type packload.Spec
	if data and data.on_event then
		api.nvim_create_autocmd(data.on_event.event, {
			group = augroup,
			pattern = data.on_event.pattern,
			once = true,
			callback = function()
				setup(plug_data)
			end,
		})
	else
		setup(plug_data)
	end
end

---@param spec string|vim.pack.Spec
---@param data? packload.Spec
function M.add(spec, data)
	local s = {}
	if type(spec) == 'string' then
		s.src = spec
	else
		s = spec
	end
	s.data = data
	table.insert(M.plugins, s)
end

function M.setup()
	api.nvim_create_autocmd('PackChanged', {
		group = augroup,
		callback = function(ev)
			local data = ev.data
			if data.kind == 'install' or data.kind == 'update' then
				if not data.active then
					vim.cmd.packadd(data.spec.name)
				end
				checkf(build[data.spec.src], data)
			end
		end,
	})
	api.nvim_create_autocmd('UIEnter', {
		group = augroup,
		once = true,
		callback = vim.schedule_wrap(function()
			api.nvim_exec_autocmds('User', { pattern = 'VeryLazy' })
		end),
	})

	_G.vpack = require('modules.vpack')

	for name, _ in vim.fs.dir(vim.fn.stdpath('config') .. '/lua/plugins') do
		local module = name:sub(1, name:find('.', 1, true) - 1)
		require('plugins.' .. module)
	end

	vim.pack.add(M.plugins, {
		load = M.load,
		confirm = true,
	})
end

return M
