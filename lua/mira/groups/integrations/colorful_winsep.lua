local M = {}

M.url = "https://github.com/nvim-zh/colorful-winsep.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		ColorfulWinSep = { fg = palette.red, bg = config.transparent and palette.none or palette.base },
		NvimSeparator = { link = "ColorfulWinSep" },
	}
end

return M
