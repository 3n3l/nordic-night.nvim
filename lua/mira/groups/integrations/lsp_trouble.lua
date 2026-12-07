local M = {}

M.url = "https://github.com/folke/trouble.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		TroubleText = { fg = palette.green },
		TroubleCount = { fg = palette.pink, bg = config.transparent and palette.none or palette.surface1 },
		TroubleNormal = { fg = palette.text, bg = config.transparent and palette.none or palette.crust },
		TroubleNormalNC = { link = "TroubleNormal" },
	}
end

return M
