local M = {}

M.url = "https://github.com/folke/flash.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local bg = config.transparent and palette.none or palette.base
	return {
		FlashBackdrop = { fg = palette.overlay0 },
		FlashLabel = { fg = palette.green, bg = bg, style = { "bold" } },
		FlashMatch = { fg = palette.lavender, bg = bg },
		FlashCurrent = { fg = palette.peach, bg = bg },
		FlashPrompt = { link = "NormalFloat" },
	}
end

return M
