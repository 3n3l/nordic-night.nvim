-- TODO: make this return the correct color table based on chosen style/variant
local mira_dark = require("mira.colors.mira_dark")
local mira_light = require("mira.colors.mira_light")

local config = require("mira.config")

M = {}

--- @return Colorscheme
function M.setup(style)
	-- TODO: return different colorschemes based on name
	-- TODO: refactor this into using the name from the file itself
	local colors = {}
	if style == "mira_dark" then
		colors = vim.deepcopy(mira_dark)
	else
		colors = vim.deepcopy(mira_light)
	end

	config.options.on_colors(colors.palette)

	return colors
end

return M
