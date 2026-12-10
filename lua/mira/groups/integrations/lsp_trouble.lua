local M = {}

M.url = "https://github.com/folke/trouble.nvim"

function M.get()
	return {
		TroubleText = { fg = P.green },
		TroubleCount = { fg = P.pink, bg = C.transparent and P.none or P.surface1 },
		TroubleNormal = { fg = P.text, bg = C.transparent and P.none or P.crust },
		TroubleNormalNC = { link = "TroubleNormal" },
	}
end

return M
