local M = {}

M.url = "https://github.com/francescarpi/buffon.nvim"

function M.get()
	return {
		BuffonUnloadedBuffer = { fg = CLRS.surface1 },
		BuffonShortcut = { fg = CLRS.peach },
		BuffonLineActive = { fg = CLRS.sapphire },
		BuffonUnsavedIndicator = { fg = CLRS.red },
	}
end

return M
