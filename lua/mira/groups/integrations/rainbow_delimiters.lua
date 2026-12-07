local M = {}

M.url = "https://github.com/HiPhish/rainbow-delimiters.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		RainbowDelimiterRed = { fg = palette.red },
		RainbowDelimiterYellow = { fg = palette.yellow },
		RainbowDelimiterBlue = { fg = palette.blue },
		RainbowDelimiterOrange = { fg = palette.peach },
		RainbowDelimiterGreen = { fg = palette.green },
		RainbowDelimiterViolet = { fg = palette.mauve },
		RainbowDelimiterCyan = { fg = palette.teal },
	}
end

return M
