local M = {}

M.url = "https://github.com/folke/which-key.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		WhichKey = { link = "NormalFloat" },
		WhichKeyBorder = { link = "FloatBorder" },

		WhichKeyGroup = { fg = palette.blue },
		WhichKeySeparator = { fg = palette.overlay0 },
		WhichKeyDesc = { fg = palette.pink },
		WhichKeyValue = { fg = palette.overlay0 },
	}
end

return M
