local M = {}

M.url = "https://github.com/HiPhish/nvim-ts-rainbow2"

function M.get()
	return {
		TSRainbowRed = { fg = CLRS.red },
		TSRainbowYellow = { fg = CLRS.yellow },
		TSRainbowBlue = { fg = CLRS.blue },
		TSRainbowOrange = { fg = CLRS.peach },
		TSRainbowGreen = { fg = CLRS.green },
		TSRainbowViolet = { fg = CLRS.mauve },
		TSRainbowCyan = { fg = CLRS.teal },
	}
end

return M
