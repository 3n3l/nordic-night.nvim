local M = {}

M.url = "https://github.com/goolord/alpha-nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		AlphaShortcut = { fg = palette.green },
		AlphaHeader = { fg = palette.blue },
		AlphaHeaderLabel = { fg = palette.peach },
		AlphaButtons = { fg = palette.lavender },
		AlphaFooter = { fg = palette.yellow, style = { "italic" } },
	}
end

return M
