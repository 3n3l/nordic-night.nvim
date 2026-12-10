local M = {}

M.url = "https://github.com/nvim-treesitter/nvim-treesitter-context"

function M.get()
	return {
		TreesitterContext = {
			fg = P.text,
			bg = C.transparent and P.none or P.mantle,
		},
		TreesitterContextBottom = {
			sp = C.transparent and P.dim or P.surface0,
			style = { "underline" },
		},
		TreesitterContextLineNumber = C.transparent and {
			fg = P.rosewater,
		} or {
			fg = P.surface1,
			bg = P.mantle,
		},
	}
end

return M
