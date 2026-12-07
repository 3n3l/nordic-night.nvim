local M = {}

M.url = "https://github.com/kristijanhusak/vim-dadbod-ui"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		NotificationInfo = { fg = palette.blue, bg = palette.mantle },
		NotificationWarning = { fg = palette.yellow, bg = palette.mantle },
		NotificationError = { fg = palette.red, bg = palette.mantle },
	}
end

return M
