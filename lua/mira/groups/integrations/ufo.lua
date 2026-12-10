local M = {}

M.url = "https://github.com/kevinhwang91/nvim-ufo"

M.get = function()
	return {
		UfoFoldedFg = { fg = CLRS.lavender },
		UfoFoldedEllipsis = { fg = CLRS.crust, bg = CLRS.blue },
	}
end

return M
