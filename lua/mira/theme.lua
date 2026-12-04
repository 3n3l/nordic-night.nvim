local M = {}

---@param colorscheme Colorscheme
function M.set_color_scheme(colorscheme)
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end
	vim.o.termguicolors = true
	if vim.o.background ~= colorscheme.type then
		vim.o.background = colorscheme.type
	end
	vim.g.colors_name = colorscheme.name
end

---@param colorscheme Colorscheme
function M.set_terminal_colors(colorscheme)
	-- Blacks
	vim.g.terminal_color_0 = colorscheme.palette.overlay0
	vim.g.terminal_color_8 = colorscheme.palette.overlay1

	-- Whites
	vim.g.terminal_color_7 = colorscheme.palette.text
	vim.g.terminal_color_15 = colorscheme.palette.text

	-- Reds
	vim.g.terminal_color_1 = colorscheme.palette.red
	vim.g.terminal_color_9 = colorscheme.palette.red

	-- Greens
	vim.g.terminal_color_2 = colorscheme.palette.green
	vim.g.terminal_color_10 = colorscheme.palette.green

	-- Yellows
	vim.g.terminal_color_3 = colorscheme.palette.yellow
	vim.g.terminal_color_11 = colorscheme.palette.yellow

	-- Blues
	vim.g.terminal_color_4 = colorscheme.palette.blue
	vim.g.terminal_color_12 = colorscheme.palette.blue

	-- Magentas
	vim.g.terminal_color_5 = colorscheme.palette.pink
	vim.g.terminal_color_13 = colorscheme.palette.pink

	-- Cyans
	vim.g.terminal_color_6 = colorscheme.palette.sky
	vim.g.terminal_color_14 = colorscheme.palette.sky
end

function M.set_highlight_groups(highlights)
	for hl, color in pairs(highlights) do
		if color.style then
			for _, style in ipairs(color.style) do
				color[style] = true
			end
		end
		color.style = nil
		vim.api.nvim_set_hl(0, hl, color)
	end
end

---@param style string
---@param config Config
function M.setup(style, config)
	local colors = require("mira.colors").setup(config, style)
	local groups = require("mira.groups").setup(config, colors.palette)

	M.set_color_scheme(colors)
	M.set_terminal_colors(colors)
	M.set_highlight_groups(groups)
end

return M
