local M = {}

M.url = "https://github.com/saghen/blink.pairs"

function M.get()
	return {
		BlinkPairsRed = { fg = P.red },
		BlinkPairsYellow = { fg = P.yellow },
		BlinkPairsBlue = { fg = P.blue },
		BlinkPairsOrange = { fg = P.peach },
		BlinkPairsGreen = { fg = P.green },
		BlinkPairsPurple = { fg = P.mauve },
		BlinkPairsCyan = { fg = P.teal },
		BlinkPairsUnmatched = { fg = P.red },
		BlinkPairsMatchParen = { link = "MatchParen" },
	}
end

return M
