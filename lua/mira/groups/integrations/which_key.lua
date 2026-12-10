local M = {}

M.url = "https://github.com/folke/which-key.nvim"

function M.get()
	return {
		WhichKey = { link = "NormalFloat" },
		WhichKeyBorder = { link = "FloatBorder" },

		WhichKeyGroup = { fg = P.blue },
		WhichKeySeparator = { fg = P.overlay0 },
		WhichKeyDesc = { fg = P.pink },
		WhichKeyValue = { fg = P.overlay0 },
	}
end

return M
