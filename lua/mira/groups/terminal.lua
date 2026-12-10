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
		terminal_color_0 = P.overlay0,
		terminal_color_8 = P.overlay1,

		terminal_color_1 = P.red,
		terminal_color_9 = P.red,

		terminal_color_2 = P.green,
		terminal_color_10 = P.green,

		terminal_color_3 = P.yellow,
		terminal_color_11 = P.yellow,

		terminal_color_4 = P.blue,
		terminal_color_12 = P.blue,

		terminal_color_5 = P.pink,
		terminal_color_13 = P.pink,

		terminal_color_6 = P.sky,
		terminal_color_14 = P.sky,

		terminal_color_7 = P.text,
		terminal_color_15 = P.text,
	}
end

return M
