local M = {}

M.url = "https://github.com/kylechui/nvim-surround"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		NvimSurroundHighlight = { sp = palette.peach, style = { "underline" } },
	}
end

return M
