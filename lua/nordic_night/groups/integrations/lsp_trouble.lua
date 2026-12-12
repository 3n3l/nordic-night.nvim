local M = {}

M.url = "https://github.com/folke/trouble.nvim"

function M.get()
	return {
		TroubleText = { fg = CLRS.green },
		TroubleCount = { fg = CLRS.pink, bg = OPTS.transparent and CLRS.none or CLRS.surface1 },
		TroubleNormal = { fg = CLRS.text, bg = OPTS.transparent and CLRS.none or CLRS.crust },
		TroubleNormalNC = { link = "TroubleNormal" },
	}
end

return M
