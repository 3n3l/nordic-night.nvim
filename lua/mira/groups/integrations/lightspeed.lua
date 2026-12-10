local M = {}

M.url = "https://github.com/ggandor/lightspeed.nvim"

function M.get()
	return {
		LightspeedLabel = { fg = P.red, style = { "bold", "underline" } },
		LightspeedLabelDistant = {
			fg = U.vary_color({ light = P.blue }, P.sky),
			style = { "bold", "underline" },
		},
		LightspeedShortcut = {
			fg = "#ffffff",
			bg = U.increase_saturation(P.red, 0.7),
			style = { "bold" },
		},
		LightspeedMaskedChar = {
			fg = U.vary_color({ light = U.lighten(P.pink, 0.7, P.text) }, U.darken(P.pink, 0.7, P.base)),
		},
		LightspeedUnlabeledMatch = { fg = P.text, style = { "bold" } },
		LightspeedGreyWash = { link = "Comment" },
		LightspeedUniqueChar = { link = "LightspeedUnlabeledMatch" },
		LightspeedOneCharMatch = { link = "LightspeedShortcut" },
		LightspeedPendingOpArea = { link = "IncSearch" },
		LightspeedCursor = { link = "Cursor" },
	}
end

return M
