local M = {}

M.url = "https://github.com/nvim-neotest/neotest"

function M.get()
	return {
		NeotestPassed = { fg = CLRS.green },
		NeotestFailed = { fg = CLRS.red },
		NeotestRunning = { fg = CLRS.yellow },
		NeotestSkipped = { fg = CLRS.blue },
		NeotestTest = { fg = CLRS.text },
		NeotestNamespace = { fg = CLRS.mauve },
		NeotestFocused = { style = { "bold", "underline" } },
		NeotestFile = { fg = CLRS.blue },
		NeotestDir = { fg = CLRS.blue },
		NeotestIndent = { fg = CLRS.overlay1 },
		NeotestExpandMarker = { fg = CLRS.overlay1 },
		NeotestAdapterName = { fg = CLRS.maroon },
		NeotestWinSelect = { fg = CLRS.blue, style = { "bold" } },
		NeotestMarked = { fg = CLRS.peach, style = { "bold" } },
		NeotestTarget = { fg = CLRS.red },
		NeotestUnknown = { fg = CLRS.text },
	}
end

return M
