local M = {}

M.url = "https://github.com/saghen/blink.pairs"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		BlinkPairsRed = { fg = palette.red },
		BlinkPairsYellow = { fg = palette.yellow },
		BlinkPairsBlue = { fg = palette.blue },
		BlinkPairsOrange = { fg = palette.peach },
		BlinkPairsGreen = { fg = palette.green },
		BlinkPairsPurple = { fg = palette.mauve },
		BlinkPairsCyan = { fg = palette.teal },
		BlinkPairsUnmatched = { fg = palette.red },
		BlinkPairsMatchParen = { link = "MatchParen" },
	}
end

return M
