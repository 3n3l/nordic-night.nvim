M = {}

---@return Palette
function M.setup()
	local colors = vim.deepcopy(require("mira.colors." .. OPTS.style))

	-- the user might have defined own colors, overwrite with them:
	OPTS.on_colors(colors)

	colors.none = "NONE"

	return colors
end

return M
