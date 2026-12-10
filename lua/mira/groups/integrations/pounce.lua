local M = {}

M.url = "https://github.com/rlane/pounce.nvim"

function M.get()
	return {
		PounceMatch = { bg = U.lighten(P.green, 0.7), fg = P.base, style = { "bold" } },
		PounceGap = { bg = U.darken(P.green, 0.7), fg = P.base, style = { "bold" } },
		PounceAccept = { bg = P.peach, fg = P.base, style = { "bold" } },
		PounceAcceptBest = { bg = P.teal, fg = P.base, style = { "bold" } },
	}
end

return M
