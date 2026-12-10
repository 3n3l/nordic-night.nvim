local M = {}

function M.get()
	-- return {
	-- 	terminal_color_0 = "#FFF000",
	-- 	terminal_color_8 = "#FFF000",
	--
	-- 	terminal_color_1 = "#FFF000",
	-- 	terminal_color_9 = "#FFF000",
	--
	-- 	terminal_color_2 = "#FFF000",
	-- 	terminal_color_10 = "#FFF000",
	--
	-- 	terminal_color_3 = "#FFF000",
	-- 	terminal_color_11 = "#FFF000",
	--
	-- 	terminal_color_4 = "#FFF000",
	-- 	terminal_color_12 = "#FFF000",
	--
	-- 	terminal_color_5 = "#FFF000",
	-- 	terminal_color_13 = "#FFF000",
	--
	-- 	terminal_color_6 = "#FFF000",
	-- 	terminal_color_14 = "#FFF000",
	--
	-- 	terminal_color_7 = "#FFF000",
	-- 	terminal_color_15 = "#FFF000",
	-- }

	return {
		terminal_color_0 = CLRS.overlay0,
		terminal_color_8 = CLRS.overlay1,

		terminal_color_1 = CLRS.red,
		terminal_color_9 = CLRS.red,

		terminal_color_2 = CLRS.green,
		terminal_color_10 = CLRS.green,

		terminal_color_3 = CLRS.yellow,
		terminal_color_11 = CLRS.yellow,

		terminal_color_4 = CLRS.blue,
		terminal_color_12 = CLRS.blue,

		terminal_color_5 = CLRS.pink,
		terminal_color_13 = CLRS.pink,

		terminal_color_6 = CLRS.sky,
		terminal_color_14 = CLRS.sky,

		terminal_color_7 = CLRS.text,
		terminal_color_15 = CLRS.text,
	}
end

return M
