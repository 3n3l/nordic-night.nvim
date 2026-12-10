local M = {}

M.url = "https://github.com/nvim-telekasten/telekasten.nvim"

function M.get()
	return {
		tkLink = { fg = CLRS.blue },
		tkBrackets = { fg = CLRS.pink },
		tkTag = { fg = CLRS.sky },
	}
end

return M
