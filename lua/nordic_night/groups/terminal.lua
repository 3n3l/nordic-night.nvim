local M = {}

function M.get()
	return {
		terminal_color_0 = CLRS.overlay0,
		terminal_color_8 = CLRS.overlay1,

		terminal_color_1 = CLRS.red,
		terminal_color_9 = CLRS.red,

		terminal_color_2 = CLRS.green,
		terminal_color_10 = CLRS.green,

		terminal_color_3 = CLRS.yellow,
		terminal_color_11 = CLRS.yellow,

		terminal_color_4 = CLRS.sapphire,
		terminal_color_12 = CLRS.sapphire,

		terminal_color_5 = CLRS.mauve,
		terminal_color_13 = CLRS.mauve,

		terminal_color_6 = CLRS.sky,
		terminal_color_14 = CLRS.sky,

		terminal_color_7 = CLRS.text,
		terminal_color_15 = CLRS.text,
	}
end

return M
