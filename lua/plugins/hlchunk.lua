return {
	'shellRaining/hlchunk.nvim',
	cond = false,
	event = { 'BufReadPre', 'BufNewFile' },
	config = function()
		local hl = require('utils.highlight')

		---@type HlChunk.UserChunkConf
		local chunk = {
			enable = true,
			style = function()
				return {
					hl.to_hex(hl.getfg('Added')),
					hl.to_hex(hl.getfg('Removed')),
				}
			end,
			textobject = 'ic',
			use_treesitter = true,
			error_sign = false,
			-- animation related
			-- duration = 250, -- duration of the animation
			delay = 0, -- disable animation
		}
		---@type HlChunk.UserIndentConf
		local indent = {
			enable = true,
			style = function()
				return hl.to_hex(hl.getfg('NonText'))
			end,
		}

		require('hlchunk.mods.chunk')(chunk):enable()
		require('hlchunk.mods.indent')(indent):enable()
	end,
}
