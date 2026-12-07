local M = {}

M.url = "https://github.com/nvim-zh/colorful-winsep.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local color = U.select_color(config.integrations.colorful_winsep.color, "red")

	return {
		ColorfulWinSep = {
			fg = color,
			bg = config.transparent and palette.none or palette.base,
		},
		NvimSeparator = { link = "ColorfulWinSep" },
	}
end

return M
