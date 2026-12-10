local M = {}

M.url = "https://github.com/francescarpi/buffon.nvim"

function M.get()
	return {
		BuffonUnloadedBuffer = { fg = P.surface1 },
		BuffonShortcut = { fg = P.peach },
		BuffonLineActive = { fg = P.sapphire },
		BuffonUnsavedIndicator = { fg = P.red },
	}
end

return M
