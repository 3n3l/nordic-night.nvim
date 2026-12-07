local M = {}

M.url = "https://github.com/j-hui/fidget.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		FidgetTask = {
			bg = config.transparent and palette.none or palette.mantle,
			fg = palette.text,
		},
		FidgetTitle = { fg = palette.blue },
	}
end

return M
