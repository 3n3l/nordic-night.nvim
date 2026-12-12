local M = {}

M.url = "https://github.com/rlane/pounce.nvim"

function M.get()
	return {
		PounceMatch = { bg = UTIL.lighten(CLRS.green, 0.7), fg = CLRS.base, style = { "bold" } },
		PounceGap = { bg = UTIL.darken(CLRS.green, 0.7), fg = CLRS.base, style = { "bold" } },
		PounceAccept = { bg = CLRS.peach, fg = CLRS.base, style = { "bold" } },
		PounceAcceptBest = { bg = CLRS.teal, fg = CLRS.base, style = { "bold" } },
	}
end

return M
