local M = {}

M.url = "https://github.com/goolord/alpha-nvim"

function M.get()
	return {
		AlphaShortcut = { fg = P.green },
		AlphaHeader = { fg = P.blue },
		AlphaHeaderLabel = { fg = P.peach },
		AlphaButtons = { fg = P.lavender },
		AlphaFooter = { fg = P.yellow, style = { "italic" } },
	}
end

return M
