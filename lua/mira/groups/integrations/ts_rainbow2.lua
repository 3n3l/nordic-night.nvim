local M = {}

M.url = "https://github.com/HiPhish/nvim-ts-rainbow2"

function M.get()
	return {
		TSRainbowRed = { fg = P.red },
		TSRainbowYellow = { fg = P.yellow },
		TSRainbowBlue = { fg = P.blue },
		TSRainbowOrange = { fg = P.peach },
		TSRainbowGreen = { fg = P.green },
		TSRainbowViolet = { fg = P.mauve },
		TSRainbowCyan = { fg = P.teal },
	}
end

return M
