local M = {}

M.url = "https://github.com/HiPhish/rainbow-delimiters.nvim"

function M.get()
	return {
		RainbowDelimiterRed = { fg = CLRS.red },
		RainbowDelimiterYellow = { fg = CLRS.yellow },
		RainbowDelimiterBlue = { fg = CLRS.blue },
		RainbowDelimiterOrange = { fg = CLRS.peach },
		RainbowDelimiterGreen = { fg = CLRS.green },
		RainbowDelimiterViolet = { fg = CLRS.mauve },
		RainbowDelimiterCyan = { fg = CLRS.teal },
	}
end

return M
