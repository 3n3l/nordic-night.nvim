local M = {}

M.url = "https://github.com/lukas-reineke/indent-blankline.nvim"

function M.get()
	return {
		IblIndent = { fg = P.surface0 },
		IblScope = { fg = P.overlay2 },
	}
end

return M
