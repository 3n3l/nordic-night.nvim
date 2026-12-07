local M = {}

M.url = "https://github.com/comfysage/artio.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local transparent = config.transparent

	return {
		ArtioNormal = {
			fg = palette.text,
			bg = transparent and "NONE" or palette.mantle,
		},
		ArtioSel = {
			fg = palette.flamingo,
			bg = palette.surface0,
			style = { "bold" },
		},
		ArtioMatch = { fg = palette.blue },
		ArtioPointer = { fg = palette.flamingo },
		ArtioPrompt = { fg = palette.blue },
		ArtioMark = { fg = palette.yellow },
		ArtioMarkLine = { link = "Visual" },
	}
end

return M
