local M = {}

M.url = "https://github.com/ThePrimeagen/harpoon"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		HarpoonWindow = { fg = palette.text, bg = config.transparent and palette.none or palette.base },
		HarpoonBorder = { fg = palette.blue },
	}
end

return M
