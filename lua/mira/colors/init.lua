M = {}

---@param opts Config
function M.setup(opts)
	local config = require("mira.config").extend(opts)
	local colors = vim.deepcopy(require("mira.colors." .. config.style))

	-- the user might have defined own colors, overwrite with them:
	config.on_colors(colors.palette)

	colors.none = "NONE"

	return colors
end

return M
