local M = {}

---@param config Config
---@param palette Palette
---@return Highlights
function M.setup(config, palette)
	local groups = { treesitter = true, syntax = true, editor = true, lsp = true }
	groups = vim.tbl_deep_extend("force", groups, config.integrations)

	local theme = {}
	for name, enabled in pairs(groups) do
		if enabled == true then
			local group = require("mira.groups." .. tostring(name)).setup(config, palette)
			for k, v in pairs(group) do
				theme[k] = v
			end
		end
	end

	-- the user might have defined own highlights, overwrite with them:
	config.on_highlights(theme, palette)

	return theme
end

return M
