local M = {}

M.url = "https://github.com/mfussenegger/nvim-dap"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		DapBreakpoint = { fg = palette.red },
		DapBreakpointCondition = { fg = palette.yellow },
		DapBreakpointRejected = { fg = palette.mauve },
		DapLogPoint = { fg = palette.sky },
		DapStopped = { fg = palette.maroon },
	}
end

return M
