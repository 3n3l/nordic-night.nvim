local M = {}

M.url = "https://github.com/s1n7ax/nvim-window-picker"

function M.get()
	return {
		WindowPickerStatusLine = { fg = P.red, style = { "bold" } },
		WindowPickerStatusLineNC = { fg = P.red, style = { "bold" } },
		WindowPickerWinBar = { fg = P.red, style = { "bold" } },
		WindowPickerWinBarNC = { fg = P.red, style = { "bold" } },
	}
end

return M
