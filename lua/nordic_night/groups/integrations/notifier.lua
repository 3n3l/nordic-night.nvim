local M = {}

M.url = "https://github.com/vigoux/notifier.nvim"

function M.get()
	return {
		NotifierIcon = { fg = CLRS.mauve },
		NotifierContent = { fg = CLRS.overlay2, blend = 0, style = { "italic" } },
		NotifierContentDim = { fg = CLRS.overlay1, blend = 0, style = { "italic" } },
	}
end

return M
