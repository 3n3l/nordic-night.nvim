local M = {}

M.url = "https://github.com/rcarriga/nvim-dap-ui"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		DapUIScope = { fg = palette.sky },
		DapUIType = { fg = palette.mauve },
		DapUIValue = { fg = palette.sky },
		DapUIVariable = { fg = palette.text },
		DapUIModifiedValue = { fg = palette.peach },
		DapUIDecoration = { fg = palette.sky },
		DapUIThread = { fg = palette.green },
		DapUIStoppedThread = { fg = palette.sky },
		DapUISource = { fg = palette.lavender },
		DapUILineNumber = { fg = palette.sky },
		DapUIFloatBorder = { link = "FloatBorder" },

		DapUIWatchesEmpty = { fg = palette.maroon },
		DapUIWatchesValue = { fg = palette.green },
		DapUIWatchesError = { fg = palette.maroon },

		DapUIBreakpointsPath = { fg = palette.sky },
		DapUIBreakpointsInfo = { fg = palette.green },
		DapUIBreakpointsCurrentLine = { fg = palette.green, style = { "bold" } },
		DapUIBreakpointsDisabledLine = { fg = palette.surface2 },

		DapUIStepOver = { fg = palette.blue },
		DapUIStepOverNC = { link = "DapUIStepOver" },
		DapUIStepInto = { fg = palette.blue },
		DapUIStepIntoNC = { link = "DapUIStepInto" },
		DapUIStepBack = { fg = palette.blue },
		DapUIStepBackNC = { link = "DapUIStepBack" },
		DapUIStepOut = { fg = palette.blue },
		DapUIStepOutNC = { link = "DapUIStepOut" },
		DapUIStop = { fg = palette.red },
		DapUIStopNC = { link = "DapUIStop" },
		DapUIPlayPause = { fg = palette.green },
		DapUIPlayPauseNC = { link = "DapUIPlayPause" },
		DapUIRestart = { fg = palette.green },
		DapUIRestartNC = { link = "DapUIRestart" },
		DapUIUnavailable = { fg = palette.surface1 },
		DapUIUnavailableNC = { link = "DapUIUnavailable" },

		DapUIWinSelect = { fg = palette.peach },
	}
end

return M
