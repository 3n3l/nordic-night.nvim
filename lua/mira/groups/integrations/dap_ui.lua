local M = {}

M.url = "https://github.com/rcarriga/nvim-dap-ui"

function M.get()
	return {
		DapUIScope = { fg = P.sky },
		DapUIType = { fg = P.mauve },
		DapUIValue = { fg = P.sky },
		DapUIVariable = { fg = P.text },
		DapUIModifiedValue = { fg = P.peach },
		DapUIDecoration = { fg = P.sky },
		DapUIThread = { fg = P.green },
		DapUIStoppedThread = { fg = P.sky },
		DapUISource = { fg = P.lavender },
		DapUILineNumber = { fg = P.sky },
		DapUIFloatBorder = { link = "FloatBorder" },

		DapUIWatchesEmpty = { fg = P.maroon },
		DapUIWatchesValue = { fg = P.green },
		DapUIWatchesError = { fg = P.maroon },

		DapUIBreakpointsPath = { fg = P.sky },
		DapUIBreakpointsInfo = { fg = P.green },
		DapUIBreakpointsCurrentLine = { fg = P.green, style = { "bold" } },
		DapUIBreakpointsDisabledLine = { fg = P.surface2 },

		DapUIStepOver = { fg = P.blue },
		DapUIStepOverNC = { link = "DapUIStepOver" },
		DapUIStepInto = { fg = P.blue },
		DapUIStepIntoNC = { link = "DapUIStepInto" },
		DapUIStepBack = { fg = P.blue },
		DapUIStepBackNC = { link = "DapUIStepBack" },
		DapUIStepOut = { fg = P.blue },
		DapUIStepOutNC = { link = "DapUIStepOut" },
		DapUIStop = { fg = P.red },
		DapUIStopNC = { link = "DapUIStop" },
		DapUIPlayPause = { fg = P.green },
		DapUIPlayPauseNC = { link = "DapUIPlayPause" },
		DapUIRestart = { fg = P.green },
		DapUIRestartNC = { link = "DapUIRestart" },
		DapUIUnavailable = { fg = P.surface1 },
		DapUIUnavailableNC = { link = "DapUIUnavailable" },

		DapUIWinSelect = { fg = P.peach },
	}
end

return M
