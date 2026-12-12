local M = {}

M.url = "https://github.com/mfussenegger/nvim-dap"

function M.get()
	return {
		DapBreakpoint = { fg = CLRS.red },
		DapBreakpointCondition = { fg = CLRS.yellow },
		DapBreakpointRejected = { fg = CLRS.mauve },
		DapLogPoint = { fg = CLRS.sky },
		DapStopped = { fg = CLRS.maroon },
	}
end

return M
