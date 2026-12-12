M = {}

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
---@field none string
---@field terminal table
function M.get()
	local colors = vim.deepcopy(require("nordic_night.colors." .. OPTS.style))

	-- the user might have defined own colors, overwrite with them:
	colors = vim.tbl_deep_extend("keep", OPTS.custom_colors.all or {}, OPTS.custom_colors[OPTS.style] or {}, colors or {})

	colors.none = "NONE"

	return colors
end

return M
