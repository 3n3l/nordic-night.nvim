local M = {}

function M.set_color_scheme()
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = C.style
end

function M.set_terminal_colors()
	-- Blacks
	vim.g.terminal_color_0 = P.overlay0
	vim.g.terminal_color_8 = P.overlay1

	-- Whites
	vim.g.terminal_color_7 = P.text
	vim.g.terminal_color_15 = P.text

	-- Reds
	vim.g.terminal_color_1 = P.red
	vim.g.terminal_color_9 = P.red

	-- Greens
	vim.g.terminal_color_2 = P.green
	vim.g.terminal_color_10 = P.green

	-- Yellows
	vim.g.terminal_color_3 = P.yellow
	vim.g.terminal_color_11 = P.yellow

	-- Blues
	vim.g.terminal_color_4 = P.blue
	vim.g.terminal_color_12 = P.blue

	-- Magentas
	vim.g.terminal_color_5 = P.pink
	vim.g.terminal_color_13 = P.pink

	-- Cyans
	vim.g.terminal_color_6 = P.sky
	vim.g.terminal_color_14 = P.sky
end

function M.set_highlight_groups()
	local groups = require("mira.groups").setup()
	for name, group in pairs(groups) do
		if group.style then
			for _, style in ipairs(group.style) do
				group[style] = true
			end
		end
		group.style = nil
		vim.api.nvim_set_hl(0, name, group)
	end
end

function M.setup()
	M.set_color_scheme()
	M.set_highlight_groups()
	M.set_terminal_colors()
end

return M
