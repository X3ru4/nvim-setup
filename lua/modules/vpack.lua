---@alias vpack.PlugData { spec: vim.pack.Spec, path: string }
---@alias vpack.on_keys.Opts { mode: string|string[], keys: string, opts?: vim.keymap.set.Opts, feedkeys?: boolean }
---@alias vpack.on_cmds.Opts { cmd: string, opts?: vim.api.keyset.user_command, exec?: boolean }

---@class vpack.Spec
---@field enable? boolean
---@field build? fun(plug_data: vpack.PlugData)
---@field init? fun(plug_data: vpack.PlugData)
---@field config? fun(plug_data: vpack.PlugData)
---@field module? string Specify the name of the module to be loaded. require(`module`).setup(`opts`)
---@field opts? table  A shorter way to use require(`module`).setup(`opts`)
---@field on_event? { event: vim.api.keyset.events|vim.api.keyset.events[], pattern?: string|string[] }
---@field on_keys? vpack.on_keys.Opts|vpack.on_keys.Opts[]
---@field on_cmds? vpack.on_cmds.Opts|vpack.on_cmds.Opts[]
---@field needed_for? string[] Declare the plugins that need to be loaded with this plugin.

local api = vim.api
local augroup = api.nvim_create_augroup('vippack', { clear = true })
---@type [string, string[]]
local needed_for = {}
---@type [string, boolean?]
local loaded_plugins = {}
---@type [string, boolean?]
local buildable = {}
local M = {}

---@type vim.pack.Spec[]
M.plugins_spec = {}
---@type vpack.PlugData[]
M.plugins_data = {}
---@type [string, integer]
local plugins_data_idx = {}
M.lazy = {} -- lazy-load utilities

---@param f? function|any
---@param ... any
local function checkf(f, ...)
	if type(f) == 'function' then
		f(...)
	end
end

local function vp_msg(chunks)
	api.nvim_echo(
		vim.list_extend({
			{ '[vpack]', 'Title' },
			{ ': ' },
		}, chunks),
		true
	)
end

---@param name string or src
---@return boolean
function M.is_loaded(name)
	return loaded_plugins[name] ~= nil and loaded_plugins[name] or false
end

---@param name string or src
---@return vpack.PlugData?
function M.get_data(name)
	return M.plugins_data[plugins_data_idx[name]]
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

---@param cmd string
---@param callback function
---@param opts? vim.api.keyset.user_command
---@param exec? boolean
local function on_cmd(cmd, callback, opts, exec)
	exec = exec == nil and true or exec
	api.nvim_create_user_command(cmd, function(args)
		api.nvim_del_user_command(cmd)
		callback()
		if exec then
			api.nvim_cmd({
				cmd = cmd,
				args = args.fargs,
				bang = args.bang,
				nargs = args.nargs,
				range = args.range ~= 0 and { args.line1, args.line2 } or nil,
				count = args.count ~= -1 and args.count or nil,
			})
		end
	end, opts or {})
end

---@param cmds vpack.on_cmds.Opts|vpack.on_cmds.Opts[]
---@param callback function
function M.lazy.on_cmds(cmds, callback)
	if not cmds[1] then
		on_cmd(cmds.cmd, callback, cmds.opts, cmds.exec)
	else
		local called = false
		for _, cmd in ipairs(cmds) do
			on_cmd(cmd.cmd, function()
				if not called then
					callback()
					called = true
				end
			end, cmd.opts, cmd.exec)
		end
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
	vp_msg({ { 'Cleaned!', 'Added' } })
end

---@param name string or src
function M.build(name)
	local plug_data = M.get_data(name)
	if not plug_data then
		vp_msg({ { 'Unknown plugin: ' .. name, 'ErrorMsg' } })
		return
	end
	if plug_data.spec.data and plug_data.spec.data.build then
		plug_data.spec.data.build()
		vp_msg({
			{ name, 'Type' },
			{ ': ' },
			{ 'Build successful!', 'Added' },
		})
	else
		vp_msg({
			{ name, 'Type' },
			{ ': ' },
			{ 'Unknown build', 'WarningMsg' },
		})
	end
end

---@type fun(name: string)
local packadd = vim.cmd.packadd

---@param plug_data vpack.PlugData
local function setup(plug_data)
	local spec = plug_data.spec ---@type vim.pack.Spec
	local data = spec.data or {} ---@type vpack.Spec

	if M.is_loaded(spec.src) or data.enable == false then
		return
	end

	-- Dependencies
	if needed_for[spec.src] then
		for _, src in ipairs(needed_for[spec.src]) do
			local d = M.get_data(src)
			if d then
				setup(d)
			end
		end
		needed_for[spec.src] = nil
	end

	-- Init
	checkf(data.init, plug_data)

	-- Load
	packadd(spec.name)

	-- Build
	if buildable[spec.src] then
		checkf(data.build, plug_data)
		buildable[spec.src] = false
	end

	-- Config
	if data.opts then
		---@diagnostic disable-next-line: param-type-mismatch
		require(data.module or spec.name).setup(data.opts)
	else
		checkf(data.config, plug_data)
	end

	-- Update data
	loaded_plugins[spec.src] = true
	loaded_plugins[spec.name] = true
end

---Setup lazy-load
---@param plug_data vpack.PlugData
---@return boolean? :Returns true if successful and false otherwise.
local function setup_lazy(plug_data)
	local data = plug_data.spec.data ---@type vpack.Spec

	local function config()
		setup(plug_data)
	end

	if data.on_event or data.on_keys or data.on_cmds then
		if data.on_event then
			M.lazy.on_event(data.on_event.event, data.on_event.pattern, config)
		end
		if data.on_keys then
			M.lazy.on_keys(data.on_keys, config)
		end
		if data.on_cmds then
			M.lazy.on_cmds(data.on_cmds, config)
		end
		return true
	else
		return false
	end
end

---@param plug_data vpack.PlugData
function M.load(plug_data)
	if not plug_data.spec.data then
		packadd(plug_data.spec.name)
		loaded_plugins[plug_data.spec.src] = true
		loaded_plugins[plug_data.spec.name] = true
		return
	end
	if not setup_lazy(plug_data) then
		setup(plug_data)
	end
end

---@param spec string|vim.pack.Spec
---@param data? vpack.Spec
function M.add(spec, data)
	local s = {} -- base

	-- Normalize
	if type(spec) == 'string' then
		s.src = spec
	else
		s = spec
	end

	s.data = data

	-- Setup dependencies
	if data and data.needed_for then
		for _, src in ipairs(data.needed_for) do
			needed_for[src] = needed_for[src] or {}
			table.insert(needed_for[src], s.src)
		end
	end

	table.insert(M.plugins_spec, s)
end

function M.setup()
	api.nvim_create_autocmd('PackChanged', {
		group = augroup,
		callback = function(ev)
			local spec = ev.data.spec
			if ev.data.kind == 'install' or ev.data.kind == 'update' then
				buildable[spec.src] = true
				if spec.data and spec.data.build and M.is_loaded(spec.src) then
					spec.data.build(ev.data)
				end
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

	_G.vpack = M

	for name, _ in vim.fs.dir(vim.fn.stdpath('config') .. '/lua/plugins') do
		local module = name:sub(1, name:find('.lua', 1, true) - 1)
		require('plugins.' .. module)
	end

	local idx = 1
	vim.pack.add(M.plugins_spec, {
		load = function(plug_data)
			M.plugins_data[idx] = plug_data
			plugins_data_idx[plug_data.spec.src] = idx
			plugins_data_idx[plug_data.spec.name] = idx
			idx = idx + 1
		end,
		confirm = true,
	})

	for _, plug_data in pairs(M.plugins_data) do
		M.load(plug_data --[[@as vpack.PlugData]])
	end
end

return M
