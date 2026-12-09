local M = {}

M.url = "https://github.com/lukas-reineke/indent-blankline.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		IblIndent = { fg = palette.surface0 },
		IblScope = { fg = palette.overlay2 },
	}
end

return M
