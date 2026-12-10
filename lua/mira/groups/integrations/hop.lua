local M = {}

M.url = "https://github.com/hadronized/hop.nvim"

function M.get()
	local bg = OPTS.transparent and CLRS.none or CLRS.base
	return {
		HopNextKey = { bg = bg, fg = CLRS.peach, style = { "bold", "underline" } },
		HopNextKey1 = { bg = bg, fg = CLRS.blue, style = { "bold" } },
		HopNextKey2 = { bg = bg, fg = CLRS.teal, style = { "bold", "italic" } },
		HopUnmatched = { bg = bg, fg = CLRS.overlay0 },
	}
end

return M
