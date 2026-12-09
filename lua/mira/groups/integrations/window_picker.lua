local M = {}

M.url = "https://github.com/s1n7ax/nvim-window-picker"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		WindowPickerStatusLine = { fg = palette.red, style = { "bold" } },
		WindowPickerStatusLineNC = { fg = palette.red, style = { "bold" } },
		WindowPickerWinBar = { fg = palette.red, style = { "bold" } },
		WindowPickerWinBarNC = { fg = palette.red, style = { "bold" } },
	}
end

return M
