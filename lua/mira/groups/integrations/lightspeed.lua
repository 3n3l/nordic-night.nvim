local M = {}

M.url = "https://github.com/ggandor/lightspeed.nvim"

function M.get()
	return {
		LightspeedLabel = { fg = CLRS.red, style = { "bold", "underline" } },
		LightspeedLabelDistant = {
			fg = UTIL.vary_color({ light = CLRS.blue }, CLRS.sky),
			style = { "bold", "underline" },
		},
		LightspeedShortcut = {
			fg = "#ffffff",
			bg = UTIL.increase_saturation(CLRS.red, 0.7),
			style = { "bold" },
		},
		LightspeedMaskedChar = {
			fg = UTIL.vary_color({ light = UTIL.lighten(CLRS.pink, 0.7, CLRS.text) }, UTIL.darken(CLRS.pink, 0.7, CLRS.base)),
		},
		LightspeedUnlabeledMatch = { fg = CLRS.text, style = { "bold" } },
		LightspeedGreyWash = { link = "Comment" },
		LightspeedUniqueChar = { link = "LightspeedUnlabeledMatch" },
		LightspeedOneCharMatch = { link = "LightspeedShortcut" },
		LightspeedPendingOpArea = { link = "IncSearch" },
		LightspeedCursor = { link = "Cursor" },
	}
end

return M
