local M = {}

M.url = "https://github.com/nvim-zh/colorful-winsep.nvim"

function M.get(C, P)
	return {
		ColorfulWinSep = { fg = P.red, bg = C.transparent and P.none or P.base },
		NvimSeparator = { link = "ColorfulWinSep" },
	}
end

return M
