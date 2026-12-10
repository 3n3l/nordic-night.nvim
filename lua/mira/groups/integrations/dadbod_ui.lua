local M = {}

M.url = "https://github.com/kristijanhusak/vim-dadbod-ui"

function M.get()
	return {
		NotificationInfo = { fg = P.blue, bg = P.mantle },
		NotificationWarning = { fg = P.yellow, bg = P.mantle },
		NotificationError = { fg = P.red, bg = P.mantle },
	}
end

return M
