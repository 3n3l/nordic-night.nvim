local M = {}

M.url = "https://github.com/HiPhish/rainbow-delimiters.nvim"

function M.get()
	return {
		RainbowDelimiterRed = { fg = P.red },
		RainbowDelimiterYellow = { fg = P.yellow },
		RainbowDelimiterBlue = { fg = P.blue },
		RainbowDelimiterOrange = { fg = P.peach },
		RainbowDelimiterGreen = { fg = P.green },
		RainbowDelimiterViolet = { fg = P.mauve },
		RainbowDelimiterCyan = { fg = P.teal },
	}
end

return M
