local M = {}

M.url = "https://github.com/goolord/alpha-nvim"

function M.get()
	return {
		AlphaShortcut = { fg = CLRS.green },
		AlphaHeader = { fg = CLRS.blue },
		AlphaHeaderLabel = { fg = CLRS.peach },
		AlphaButtons = { fg = CLRS.lavender },
		AlphaFooter = { fg = CLRS.yellow, style = { "italic" } },
	}
end

return M
