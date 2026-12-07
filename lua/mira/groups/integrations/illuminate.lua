local M = {}

M.url = "https://github.com/RRethy/vim-illuminate"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		IlluminatedWordText = { bg = U.darken(palette.surface1, 0.7, palette.base) },
		IlluminatedWordRead = { bg = U.darken(palette.surface1, 0.7, palette.base) },
		IlluminatedWordWrite = {
			bg = U.darken(palette.surface1, 0.7, palette.base),
			style = config.integrations.illuminate.lsp and { "standout" } or {},
		},
	}
end

return M
