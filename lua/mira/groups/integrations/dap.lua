local M = {}

M.url = "https://github.com/mfussenegger/nvim-dap"

function M.get()
	return {
		DapBreakpoint = { fg = P.red },
		DapBreakpointCondition = { fg = P.yellow },
		DapBreakpointRejected = { fg = P.mauve },
		DapLogPoint = { fg = P.sky },
		DapStopped = { fg = P.maroon },
	}
end

return M
