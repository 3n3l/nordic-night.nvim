local M = {}

M.url = "https://github.com/saghen/blink.indent"

function M.get()
	return {
		BlinkIndent = { fg = CLRS.surface0 },
		BlinkIndentScope = { fg = CLRS.overlay2 },

		BlinkIndentRed = { fg = CLRS.red },
		BlinkIndentOrange = { fg = CLRS.peach },
		BlinkIndentYellow = { fg = CLRS.yellow },
		BlinkIndentGreen = { fg = CLRS.green },
		BlinkIndentCyan = { fg = CLRS.sky },
		BlinkIndentBlue = { fg = CLRS.blue },
		BlinkIndentViolet = { fg = CLRS.mauve },

		BlinkIndentRedUnderline = { sp = CLRS.red, style = { "underline" } },
		BlinkIndentOrangeUnderline = { sp = CLRS.peach, style = { "underline" } },
		BlinkIndentYellowUnderline = { sp = CLRS.yellow, style = { "underline" } },
		BlinkIndentGreenUnderline = { sp = CLRS.green, style = { "underline" } },
		BlinkIndentCyanUnderline = { sp = CLRS.sky, style = { "underline" } },
		BlinkIndentBlueUnderline = { sp = CLRS.blue, style = { "underline" } },
		BlinkIndentVioletUnderline = { sp = CLRS.mauve, style = { "underline" } },
	}
end

return M
