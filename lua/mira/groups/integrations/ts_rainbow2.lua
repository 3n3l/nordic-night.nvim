local M = {}

M.url = "https://github.com/HiPhish/nvim-ts-rainbow2"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		TSRainbowRed = { fg = palette.red },
		TSRainbowYellow = { fg = palette.yellow },
		TSRainbowBlue = { fg = palette.blue },
		TSRainbowOrange = { fg = palette.peach },
		TSRainbowGreen = { fg = palette.green },
		TSRainbowViolet = { fg = palette.mauve },
		TSRainbowCyan = { fg = palette.teal },
	}
end

return M
