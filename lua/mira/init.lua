local M = {}

U = require("mira.utils")

---@type {light?: string, dark?: string}
M.background = {}

---@param opts? Config
function M.load(opts)
	local config = require("mira.config").extend(opts)

	-- Letting the color scheme change with `set background=light|dark` requires
	-- us to set and store the current color scheme and background options
	local curr_bg = vim.o.background
	local next_bg = config.style == "mira_light" and "light" or "dark"
	if curr_bg ~= next_bg then
		if vim.g.colors_name == config.style then
			-- Background has changed, set the style accordingly
			config.style = curr_bg == "light" and (M.background.light or config.background.light) or (M.background.dark or config.background.dark)
		else
			-- Color scheme has changed, set the background accordingly
			vim.o.background = next_bg
		end
	end

	P = require("mira.colors").setup()
	U = require("mira.utils.colors")

	M.background[vim.o.background] = C.style

	require("mira.theme").setup()

	return require("mira.theme").setup(config)
end

function M.setup(opts)
	require("mira.config").setup(opts)
end

return M
