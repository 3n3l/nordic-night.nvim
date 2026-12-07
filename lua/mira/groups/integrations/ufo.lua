local M = {}

M.url = "https://github.com/kevinhwang91/nvim-ufo"

---@param config Config
---@param palette Palette
M.get = function()
	return {
		UfoFoldedFg = { fg = palette.lavender },
		UfoFoldedEllipsis = { fg = palette.crust, bg = palette.blue },
	}
end

return M
