M = {}

---@return Palette
function M.setup()
	local colors = vim.deepcopy(require("mira.colors." .. C.style))

	-- the user might have defined own colors, overwrite with them:
	C.on_colors(colors)

	colors.none = "NONE"

	return colors
end

return M
