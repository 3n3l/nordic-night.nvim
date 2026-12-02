local config = require("mira.config")
local colors = require("mira.colors")
local groups = require("mira.groups")

---@param colorscheme Colorscheme
local set_name_background = function(colorscheme)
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
local set_terminal_colors = function(colorscheme)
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

local set_highlight_groups = function(highlights)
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

local M = {}

---@param style? "mira_dark"|"mira_light"
function M.apply(style)
	local resolved = style or config.options.style
	local colorscheme = colors.load(resolved)
	local highlights = groups.setup(config, colorscheme.palette)

	set_name_background(colorscheme)
	set_terminal_colors(colorscheme)
	set_highlight_groups(highlights)
end

function M.setup(opts)
	config.setup(opts)
end

return M
