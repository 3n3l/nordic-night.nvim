local M = {}

M.url = "https://github.com/nvim-treesitter/nvim-treesitter-context"

function M.get()
	return {
		TreesitterContext = {
			fg = CLRS.text,
			bg = OPTS.transparent and CLRS.none or CLRS.mantle,
		},
		TreesitterContextBottom = {
			sp = OPTS.transparent and CLRS.dim or CLRS.surface0,
			style = { "underline" },
		},
		TreesitterContextLineNumber = OPTS.transparent and {
			fg = CLRS.rosewater,
		} or {
			fg = CLRS.surface1,
			bg = CLRS.mantle,
		},
	}
end

return M
