local M = {}

M.url = "https://github.com/ggandor/lightspeed.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		LightspeedLabel = { fg = palette.red, style = { "bold", "underline" } },
		LightspeedLabelDistant = {
			fg = U.vary_color({ latte = palette.blue }, palette.sky),
			style = { "bold", "underline" },
		},
		LightspeedShortcut = {
			fg = "#ffffff",
			bg = U.increase_saturation(palette.red, 0.7),
			style = { "bold" },
		},
		LightspeedMaskedChar = {
			fg = U.vary_color({ latte = U.lighten(palette.pink, 0.7, palette.text) }, U.darken(palette.pink, 0.7, palette.base)),
		},
		LightspeedUnlabeledMatch = { fg = palette.text, style = { "bold" } },
		LightspeedGreyWash = { link = "Comment" },
		LightspeedUniqueChar = { link = "LightspeedUnlabeledMatch" },
		LightspeedOneCharMatch = { link = "LightspeedShortcut" },
		LightspeedPendingOpArea = { link = "IncSearch" },
		LightspeedCursor = { link = "Cursor" },
	}
end

return M
