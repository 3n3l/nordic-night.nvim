local M = {}

M.url = "https://github.com/rcarriga/nvim-dap-ui"

function M.get()
	return {
		DapUIScope = { fg = CLRS.sky },
		DapUIType = { fg = CLRS.mauve },
		DapUIValue = { fg = CLRS.sky },
		DapUIVariable = { fg = CLRS.text },
		DapUIModifiedValue = { fg = CLRS.peach },
		DapUIDecoration = { fg = CLRS.sky },
		DapUIThread = { fg = CLRS.green },
		DapUIStoppedThread = { fg = CLRS.sky },
		DapUISource = { fg = CLRS.lavender },
		DapUILineNumber = { fg = CLRS.sky },
		DapUIFloatBorder = { link = "FloatBorder" },

		DapUIWatchesEmpty = { fg = CLRS.maroon },
		DapUIWatchesValue = { fg = CLRS.green },
		DapUIWatchesError = { fg = CLRS.maroon },

		DapUIBreakpointsPath = { fg = CLRS.sky },
		DapUIBreakpointsInfo = { fg = CLRS.green },
		DapUIBreakpointsCurrentLine = { fg = CLRS.green, style = { "bold" } },
		DapUIBreakpointsDisabledLine = { fg = CLRS.surface2 },

		DapUIStepOver = { fg = CLRS.blue },
		DapUIStepOverNC = { link = "DapUIStepOver" },
		DapUIStepInto = { fg = CLRS.blue },
		DapUIStepIntoNC = { link = "DapUIStepInto" },
		DapUIStepBack = { fg = CLRS.blue },
		DapUIStepBackNC = { link = "DapUIStepBack" },
		DapUIStepOut = { fg = CLRS.blue },
		DapUIStepOutNC = { link = "DapUIStepOut" },
		DapUIStop = { fg = CLRS.red },
		DapUIStopNC = { link = "DapUIStop" },
		DapUIPlayPause = { fg = CLRS.green },
		DapUIPlayPauseNC = { link = "DapUIPlayPause" },
		DapUIRestart = { fg = CLRS.green },
		DapUIRestartNC = { link = "DapUIRestart" },
		DapUIUnavailable = { fg = CLRS.surface1 },
		DapUIUnavailableNC = { link = "DapUIUnavailable" },

		DapUIWinSelect = { fg = CLRS.peach },
	}
end

return M
