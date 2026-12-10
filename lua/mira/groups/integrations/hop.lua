local M = {}

M.url = "https://github.com/hadronized/hop.nvim"

function M.get()
	local bg = C.transparent and P.none or P.base
	return {
		HopNextKey = { bg = bg, fg = P.peach, style = { "bold", "underline" } },
		HopNextKey1 = { bg = bg, fg = P.blue, style = { "bold" } },
		HopNextKey2 = { bg = bg, fg = P.teal, style = { "bold", "italic" } },
		HopUnmatched = { bg = bg, fg = P.overlay0 },
	}
end

return M
