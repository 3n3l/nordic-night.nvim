local M = {}

M.url = "https://github.com/HiPhish/nvim-ts-rainbow"

function M.get()
	return {
		rainbowcol1 = { fg = CLRS.red },
		rainbowcol2 = { fg = CLRS.teal },
		rainbowcol3 = { fg = CLRS.yellow },
		rainbowcol4 = { fg = CLRS.blue },
		rainbowcol5 = { fg = CLRS.pink },
		rainbowcol6 = { fg = CLRS.flamingo },
		rainbowcol7 = { fg = CLRS.green },
	}
end

return M
