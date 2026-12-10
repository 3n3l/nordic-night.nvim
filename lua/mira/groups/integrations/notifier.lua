local M = {}

M.url = "https://github.com/vigoux/notifier.nvim"

function M.get()
	return {
		NotifierIcon = { fg = P.mauve },
		NotifierContent = { fg = P.overlay2, blend = 0, style = { "italic" } },
		NotifierContentDim = { fg = P.overlay1, blend = 0, style = { "italic" } },
	}
end

return M
