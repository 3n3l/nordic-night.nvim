local M = {}

M.url = "https://github.com/francescarpi/buffon.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		BuffonUnloadedBuffer = { fg = palette.surface1 },
		BuffonShortcut = { fg = palette.peach },
		BuffonLineActive = { fg = palette.sapphire },
		BuffonUnsavedIndicator = { fg = palette.red },
	}
end

return M
