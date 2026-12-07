local M = {}

M.url = "https://github.com/vigoux/notifier.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		NotifierIcon = { fg = palette.mauve },
		NotifierContent = { fg = palette.overlay2, blend = 0, style = { "italic" } },
		NotifierContentDim = { fg = palette.overlay1, blend = 0, style = { "italic" } },
	}
end

return M
