local M = {}

M.url = "https://github.com/saghen/blink.indent"

function M.get()
	return {
		BlinkIndent = { fg = P.surface0 },
		BlinkIndentScope = { fg = P.overlay2 },

		BlinkIndentRed = { fg = P.red },
		BlinkIndentOrange = { fg = P.peach },
		BlinkIndentYellow = { fg = P.yellow },
		BlinkIndentGreen = { fg = P.green },
		BlinkIndentCyan = { fg = P.sky },
		BlinkIndentBlue = { fg = P.blue },
		BlinkIndentViolet = { fg = P.mauve },

		BlinkIndentRedUnderline = { sp = P.red, style = { "underline" } },
		BlinkIndentOrangeUnderline = { sp = P.peach, style = { "underline" } },
		BlinkIndentYellowUnderline = { sp = P.yellow, style = { "underline" } },
		BlinkIndentGreenUnderline = { sp = P.green, style = { "underline" } },
		BlinkIndentCyanUnderline = { sp = P.sky, style = { "underline" } },
		BlinkIndentBlueUnderline = { sp = P.blue, style = { "underline" } },
		BlinkIndentVioletUnderline = { sp = P.mauve, style = { "underline" } },
	}
end

return M
