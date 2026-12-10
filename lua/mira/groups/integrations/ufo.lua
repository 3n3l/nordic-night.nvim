local M = {}

M.url = "https://github.com/kevinhwang91/nvim-ufo"

M.get = function()
	return {
		UfoFoldedFg = { fg = P.lavender },
		UfoFoldedEllipsis = { fg = P.crust, bg = P.blue },
	}
end

return M
