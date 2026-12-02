local M = {}

---@class Highlight
---@field fg string|nil
---@field bg string|nil
---@field sp string|nil
---@field style string|nil|Highlight
---@field link string|nil

---@alias Highlights table<string,Highlight>

---@param config Config
---@param palette Palette
-- ---@return Highlights
function M.setup(config, palette)
	local theme = vim.tbl_deep_extend(
		"force",
		require("mira.groups.treesitter").setup(config.options, palette),
		require("mira.groups.syntax").setup(config.options, palette),
		require("mira.groups.editor").setup(config.options, palette),
		require("mira.groups.lsp").setup(config.options, palette)
	)

	-- local config = require("mira.config")
	config.options.on_highlights(theme, palette)

	return theme
end

return M
