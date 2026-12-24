local ui2 = require('vim._core.ui2')
local api = vim.api

ui2.cfg.msg.targets.default = 'msg'
ui2.cfg.msg.msg = { height = 0.5 }
ui2.cfg.msg.pager = { height = 0.8 }
vim.keymap.set('n', 'mm', ui2.msg.msg_clear, { desc = 'Hide messages' })

local orig_show_msg = ui2.msg.show_msg
ui2.msg.show_msg = function(tgt, kind, content, replace_last, append, id)
	orig_show_msg(tgt, kind, content, replace_last, append, id)
	if tgt == 'msg' then
		api.nvim_win_set_config(ui2.wins[tgt], {
			border = { '', '', '', ' ', '', '', '', ' ' },
		})
	end
end

local echo_id
api.nvim_create_autocmd('LspProgress', {
	group = ui2.augroup,
	callback = function(ev)
		local value = ev.data.params.value

		if not value then
			return
		end

		local client = vim.lsp.get_client_by_id(ev.data.client_id).name
		local kind = value.kind
		local message = value.message or ''
		local percent = value.percentage or 0
		local status = 'running'
		local title = value.title

		if kind == 'begin' then
			message = 'Starting…'
		end

		if kind == 'end' then
			message = 'Done ✓'
			percent = 100
			status = 'success'
		end

		local chunks = {
			{ client, 'Function' }, -- { '<msg>', '<highlight>' }
			{ ': ' },
			{ title .. ' ' },
			{ percent .. '% ', 'Statement' },
			{ message, kind == 'end' and 'Added' or 'Changed' },
		}

		echo_id = api.nvim_echo(chunks, false, {
			id = echo_id,
			kind = 'progress',
			source = 'lsp-progress',
			status = status,
		})
	end,
})
