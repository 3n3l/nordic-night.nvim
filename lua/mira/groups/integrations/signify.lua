local M = {}

M.url = "https://github.com/mhinz/vim-signify"

function M.get()
	return {
		SignifySignAdd = { fg = P.green },
		SignifySignChange = { fg = P.yellow },
		SignifySignDelete = { fg = P.red },
	}
end

return M
