-- TODO: make this return the correct color table based on chosen style/variant
local mira_dark = require("mira.colors.mira_dark")
local mira_light = require("mira.colors.mira_light")

local config = require("mira.config")

---@class Colorscheme
---@field name string
---@field type string
---@field palette Palette

---@class Palette
-- ---@field surface_0 string
-- ---@field surface_1 string
-- ---@field subtle_0 string
-- ---@field subtle_1 string
-- ---@field salient string
-- ---@field popout string
-- ---@field bg_0 string
-- ---@field bg_1 string
-- ---@field fg_0 string
-- ---@field fg_1 string
-- ---@field error string
-- ---@field warning string
-- ---@field info string
-- ---@field hint string
-- ---@field ok string
---@field rosewater string
---@field flamingo string
---@field pink string
---@field mauve string
---@field red string
---@field maroon string
---@field peach string
---@field yellow string
---@field green string
---@field teal string
---@field sky string
---@field sapphire string
---@field blue string
---@field lavender string
---@field text string
---@field subtext1 string
---@field subtext0 string
---@field overlay2 string
---@field overlay1 string
---@field overlay0 string
---@field surface2 string
---@field surface1 string
---@field surface0 string
---@field base string
---@field mantle string
---@field crust string

M = {}

--- @return Colorscheme
function M.load(style)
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
