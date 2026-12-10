local M = {}

M.url = "https://github.com/HiPhish/nvim-ts-rainbow"

function M.get()
	return {
		rainbowcol1 = { fg = P.red },
		rainbowcol2 = { fg = P.teal },
		rainbowcol3 = { fg = P.yellow },
		rainbowcol4 = { fg = P.blue },
		rainbowcol5 = { fg = P.pink },
		rainbowcol6 = { fg = P.flamingo },
		rainbowcol7 = { fg = P.green },
	}
end

return M
