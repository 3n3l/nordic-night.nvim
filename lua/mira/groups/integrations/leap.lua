local M = {}

M.url = "https://github.com/ggandor/leap.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		LeapMatch = {
			fg = config.transparent and palette.pink or U.vary_color({ light = "#222222" }, U.brighten(palette.green, 0.3)),
			style = { "underline", "nocombine", config.transparent and "bold" or nil },
		},
		LeapLabel = {
			fg = config.transparent and palette.green or U.vary_color({ light = "#222222" }, palette.base),
			bg = config.transparent and palette.none or U.vary_color({ light = U.brighten(palette.red, 0.4) }, U.brighten(palette.green, 0.3)),
			style = { "nocombine", config.transparent and "bold" or nil },
		},
		LeapBackdrop = { fg = config.transparent and palette.overlay0 or palette.none },
	}
end

return M
