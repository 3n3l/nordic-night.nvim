local M = {}

---@param config Config
function M.set_color_scheme(config)
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = config.style
end

---@param palette Palette
function M.set_terminal_colors(palette)
	-- Blacks
	vim.g.terminal_color_0 = palette.overlay0
	vim.g.terminal_color_8 = palette.overlay1

	-- Whites
	vim.g.terminal_color_7 = palette.text
	vim.g.terminal_color_15 = palette.text

	-- Reds
	vim.g.terminal_color_1 = palette.red
	vim.g.terminal_color_9 = palette.red

	-- Greens
	vim.g.terminal_color_2 = palette.green
	vim.g.terminal_color_10 = palette.green

	-- Yellows
	vim.g.terminal_color_3 = palette.yellow
	vim.g.terminal_color_11 = palette.yellow

	-- Blues
	vim.g.terminal_color_4 = palette.blue
	vim.g.terminal_color_12 = palette.blue

	-- Magentas
	vim.g.terminal_color_5 = palette.pink
	vim.g.terminal_color_13 = palette.pink

	-- Cyans
	vim.g.terminal_color_6 = palette.sky
	vim.g.terminal_color_14 = palette.sky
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

---@param opts Config
function M.setup(opts)
	local config = require("mira.config").extend(opts)
	local colors = require("mira.colors").setup(config)
	local groups = require("mira.groups").setup(config, colors)

	M.set_color_scheme(config)
	M.set_highlight_groups(groups)
	M.set_terminal_colors(colors)
end

return M
