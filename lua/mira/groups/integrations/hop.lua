local M = {}

M.url = "https://github.com/hadronized/hop.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local bg = config.transparent and palette.none or palette.base
	return {
		HopNextKey = { bg = bg, fg = palette.peach, style = { "bold", "underline" } },
		HopNextKey1 = { bg = bg, fg = palette.blue, style = { "bold" } },
		HopNextKey2 = { bg = bg, fg = palette.teal, style = { "bold", "italic" } },
		HopUnmatched = { bg = bg, fg = palette.overlay0 },
	}
end

return M
