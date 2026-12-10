local M = {}

M.url = "https://github.com/folke/which-key.nvim"

function M.get()
	return {
		WhichKey = { link = "NormalFloat" },
		WhichKeyBorder = { link = "FloatBorder" },

		WhichKeyGroup = { fg = CLRS.blue },
		WhichKeySeparator = { fg = CLRS.overlay0 },
		WhichKeyDesc = { fg = CLRS.pink },
		WhichKeyValue = { fg = CLRS.overlay0 },
	}
end

return M
