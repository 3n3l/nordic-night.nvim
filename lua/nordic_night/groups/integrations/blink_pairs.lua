local M = {}

M.url = "https://github.com/saghen/blink.pairs"

function M.get()
	return {
		BlinkPairsRed = { fg = CLRS.red },
		BlinkPairsYellow = { fg = CLRS.yellow },
		BlinkPairsBlue = { fg = CLRS.blue },
		BlinkPairsOrange = { fg = CLRS.peach },
		BlinkPairsGreen = { fg = CLRS.green },
		BlinkPairsPurple = { fg = CLRS.mauve },
		BlinkPairsCyan = { fg = CLRS.teal },
		BlinkPairsUnmatched = { fg = CLRS.red },
		BlinkPairsMatchParen = { link = "MatchParen" },
	}
end

return M
