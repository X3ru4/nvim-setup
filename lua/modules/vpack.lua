---@alias vpack.PlugData { spec: vim.pack.Spec, path: string }

---@class vpack.Spec
---@field enable? boolean
---@field build? fun(plug_data: vpack.PlugData)
---@field init? fun(plug_data: vpack.PlugData)
---@field config? fun(plug_data: vpack.PlugData)
---@field module? string Specify the name of the module to be loaded. require(`module`).setup(`opts`)
---@field opts? table  A shorter way to use require(`module`).setup(`opts`)
---@field on_event? { event: vim.api.keyset.events|vim.api.keyset.events[], pattern?: string|string[] }
---@field needed_for? string[] Declare the plugins that need to be loaded with this plugin.

local api = vim.api
local augroup = api.nvim_create_augroup('vippack', { clear = true })
---@type [string, fun(plug_data: vpack.PlugData)?]
local build = {}
---@type [string, vpack.PlugData?]
local needed_for = {}
---@type [string, boolean?]
local loaded_plugins = {}
local M = {}

M.plugins = {}
M.lazy = {} -- Lazyload utilities

---@param f? function|any
---@param ... any
local function checkf(f, ...)
	if type(f) == 'function' then
		f(...)
	end
end

function M.is_loaded(src)
	return loaded_plugins[src] ~= nil and loaded_plugins[src] or false
end

---@type fun(name: string)
local packadd = vim.cmd.packadd

---@param plug_data vpack.PlugData
local function setup(plug_data)
	local data = plug_data.spec.data or {} ---@type vpack.Spec
	local spec = plug_data.spec
	if data.enable == false or M.is_loaded(spec.src) then
		return
	end
	if needed_for[spec.src] then
		for _, p in ipairs(needed_for[spec.src]) do
			setup(p)
		end
		needed_for[spec.src] = nil
	end
	checkf(data.init, plug_data)
	packadd(spec.name)
	if data.opts then
		---@diagnostic disable-next-line: param-type-mismatch
		require(data.module or spec.name).setup(data.opts)
	else
		checkf(data.config, plug_data)
	end
	loaded_plugins[spec.src] = true
end

---@param event vim.api.keyset.events|vim.api.keyset.events[]
---@param pattern? string|string[]
---@param callback string|fun(args: vim.api.keyset.create_autocmd.callback_args): boolean?
function M.lazy.on_event(event, pattern, callback)
	api.nvim_create_autocmd(event, {
		group = augroup,
		once = true,
		pattern = pattern or '*',
		callback = callback,
	})
end

---@param mode string|string[]
---@param keys string
---@param callback function
---@param opts? vim.keymap.set.Opts
---@param feedkeys? boolean
local function on_keys(mode, keys, callback, opts, feedkeys)
	feedkeys = feedkeys == nil and true or feedkeys
	vim.keymap.set(mode, keys, function()
		vim.keymap.del(mode, keys)
		callback()
		if feedkeys then
			api.nvim_feedkeys(vim.keycode(keys), 'm', false)
		end
	end, opts)
end

---@alias vpack.on_keys.Opts { mode: string|string[], keys: string, opts?: vim.keymap.set.Opts, feedkeys?: boolean }

---@param list vpack.on_keys.Opts|vpack.on_keys.Opts[]
---@param callback function
function M.lazy.on_keys(list, callback)
	if not list[1] then
		on_keys(list.mode, list.keys, callback, list.opts, list.feedkeys)
	else
		local called = false
		for _, keys in ipairs(list) do
			on_keys(keys.mode, keys.keys, function()
				if not called then
					callback()
					called = true
				end
			end, keys.opts, keys.feedkeys)
		end
	end
end

---@param name string
---@param callback function
---@param opts? vim.api.keyset.user_command
---@param exec? boolean
function M.lazy.on_cmd(name, callback, opts, exec)
	api.nvim_create_user_command(name, function(args)
		api.nvim_del_user_command(name)
		callback()
		if exec then
			api.nvim_cmd({
				cmd = name,
				args = args.fargs,
				bang = args.bang,
				nargs = args.nargs,
				range = args.range ~= 0 and { args.line1, args.line2 } or nil,
				count = args.count ~= -1 and args.count or nil,
			})
		end
	end, opts)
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

---@param plug_data vpack.PlugData
function M.load(plug_data)
	local data = plug_data.spec.data ---@type vpack.Spec
	if data and data.on_event then
		M.lazy.on_event(data.on_event.event, data.on_event.pattern, function()
			setup(plug_data)
		end)
	else
		setup(plug_data)
	end
end

---@param spec string|vim.pack.Spec
---@param data? vpack.Spec
function M.add(spec, data)
	local s = {}
	if type(spec) == 'string' then
		s.src = spec
	else
		s = spec
	end
	s.data = data
	if data then
		if data.needed_for then
			for _, src in ipairs(data.needed_for) do
				needed_for[src] = needed_for[src] or {}
				s.name = s.name or s.src:gsub('%.git', ''):match('[^/]+$')
				table.insert(needed_for[src], { spec = s })
			end
		end
		build[s.src] = data.build
	end
	table.insert(M.plugins, s)
end

function M.setup()
	api.nvim_create_autocmd('PackChanged', {
		group = augroup,
		callback = function(ev)
			local data = ev.data
			if data.kind == 'install' or data.kind == 'update' then
				if not data.active then
					packadd(data.spec.name)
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

	_G.VPack = M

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
