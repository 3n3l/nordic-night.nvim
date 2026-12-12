local M = {}

M.url = "https://github.com/s1n7ax/nvim-window-picker"

function M.get()
	return {
		WindowPickerStatusLine = { fg = CLRS.red, style = { "bold" } },
		WindowPickerStatusLineNC = { fg = CLRS.red, style = { "bold" } },
		WindowPickerWinBar = { fg = CLRS.red, style = { "bold" } },
		WindowPickerWinBarNC = { fg = CLRS.red, style = { "bold" } },
	}
end

return M
