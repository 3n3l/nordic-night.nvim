local M = {}

M.url = "https://github.com/kristijanhusak/vim-dadbod-ui"

function M.get()
	return {
		NotificationInfo = { fg = CLRS.blue, bg = CLRS.mantle },
		NotificationWarning = { fg = CLRS.yellow, bg = CLRS.mantle },
		NotificationError = { fg = CLRS.red, bg = CLRS.mantle },
	}
end

return M
