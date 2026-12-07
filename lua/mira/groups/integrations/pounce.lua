local M = {}

M.url = "https://github.com/rlane/pounce.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		PounceMatch = { bg = U.lighten(palette.green, 0.7), fg = palette.base, style = { "bold" } },
		PounceGap = { bg = U.darken(palette.green, 0.7), fg = palette.base, style = { "bold" } },
		PounceAccept = { bg = palette.peach, fg = palette.base, style = { "bold" } },
		PounceAcceptBest = { bg = palette.teal, fg = palette.base, style = { "bold" } },
	}
end

return M
