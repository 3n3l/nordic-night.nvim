local M = {}

M.url = "https://github.com/nvim-telekasten/telekasten.nvim"

function M.get()
	return {
		tkLink = { fg = P.blue },
		tkBrackets = { fg = P.pink },
		tkTag = { fg = P.sky },
	}
end

return M
