local M = {}

M.url = "https://github.com/saghen/blink.indent"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		BlinkIndent = { fg = palette.surface0 },
		BlinkIndentScope = { fg = palette.overlay2 },

		BlinkIndentRed = { fg = palette.red },
		BlinkIndentOrange = { fg = palette.peach },
		BlinkIndentYellow = { fg = palette.yellow },
		BlinkIndentGreen = { fg = palette.green },
		BlinkIndentCyan = { fg = palette.sky },
		BlinkIndentBlue = { fg = palette.blue },
		BlinkIndentViolet = { fg = palette.mauve },

		BlinkIndentRedUnderline = { sp = palette.red, style = { "underline" } },
		BlinkIndentOrangeUnderline = { sp = palette.peach, style = { "underline" } },
		BlinkIndentYellowUnderline = { sp = palette.yellow, style = { "underline" } },
		BlinkIndentGreenUnderline = { sp = palette.green, style = { "underline" } },
		BlinkIndentCyanUnderline = { sp = palette.sky, style = { "underline" } },
		BlinkIndentBlueUnderline = { sp = palette.blue, style = { "underline" } },
		BlinkIndentVioletUnderline = { sp = palette.mauve, style = { "underline" } },
	}
end

return M
