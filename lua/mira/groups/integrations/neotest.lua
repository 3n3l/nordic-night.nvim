local M = {}

M.url = "https://github.com/nvim-neotest/neotest"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		NeotestPassed = { fg = palette.green },
		NeotestFailed = { fg = palette.red },
		NeotestRunning = { fg = palette.yellow },
		NeotestSkipped = { fg = palette.blue },
		NeotestTest = { fg = palette.text },
		NeotestNamespace = { fg = palette.mauve },
		NeotestFocused = { style = { "bold", "underline" } },
		NeotestFile = { fg = palette.blue },
		NeotestDir = { fg = palette.blue },
		NeotestIndent = { fg = palette.overlay1 },
		NeotestExpandMarker = { fg = palette.overlay1 },
		NeotestAdapterName = { fg = palette.maroon },
		NeotestWinSelect = { fg = palette.blue, style = { "bold" } },
		NeotestMarked = { fg = palette.peach, style = { "bold" } },
		NeotestTarget = { fg = palette.red },
		NeotestUnknown = { fg = palette.text },
	}
end

return M
