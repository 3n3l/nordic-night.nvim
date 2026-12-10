local M = {}

M.url = "https://github.com/lukas-reineke/indent-blankline.nvim"

function M.get()
	return {
		IblIndent = { fg = CLRS.surface0 },
		IblScope = { fg = CLRS.overlay2 },
	}
end

return M
