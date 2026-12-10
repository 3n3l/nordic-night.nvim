local M = {}

M.url = "https://github.com/nvim-neotest/neotest"

function M.get()
	return {
		NeotestPassed = { fg = P.green },
		NeotestFailed = { fg = P.red },
		NeotestRunning = { fg = P.yellow },
		NeotestSkipped = { fg = P.blue },
		NeotestTest = { fg = P.text },
		NeotestNamespace = { fg = P.mauve },
		NeotestFocused = { style = { "bold", "underline" } },
		NeotestFile = { fg = P.blue },
		NeotestDir = { fg = P.blue },
		NeotestIndent = { fg = P.overlay1 },
		NeotestExpandMarker = { fg = P.overlay1 },
		NeotestAdapterName = { fg = P.maroon },
		NeotestWinSelect = { fg = P.blue, style = { "bold" } },
		NeotestMarked = { fg = P.peach, style = { "bold" } },
		NeotestTarget = { fg = P.red },
		NeotestUnknown = { fg = P.text },
	}
end

return M
