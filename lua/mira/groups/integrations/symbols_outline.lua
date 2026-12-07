local M = {}

M.url = "https://github.com/simrat39/symbols-outline.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		-- https://github.com/simrat39/symbols-outline.nvim
		FocusedSymbol = { fg = palette.yellow, bg = palette.none },

		-- https://github.com/hedyhli/outline.nvim
		OutlineCurrent = { link = "FocusedSymbol" },
	}
end

return M
