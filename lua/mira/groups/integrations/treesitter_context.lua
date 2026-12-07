local M = {}

M.url = "https://github.com/nvim-treesitter/nvim-treesitter-context"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		TreesitterContext = {
			fg = palette.text,
			bg = config.transparent and palette.none or palette.mantle,
		},
		TreesitterContextBottom = {
			sp = config.transparent and palette.dim or palette.surface0,
			style = { "underline" },
		},
		TreesitterContextLineNumber = config.transparent and {
			fg = palette.rosewater,
		} or {
			fg = palette.surface1,
			bg = palette.mantle,
		},
	}
end

return M
