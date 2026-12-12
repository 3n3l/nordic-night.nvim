local M = {}

M.url = "https://github.com/mhinz/vim-signify"

function M.get()
	return {
		SignifySignAdd = { fg = CLRS.green },
		SignifySignChange = { fg = CLRS.yellow },
		SignifySignDelete = { fg = CLRS.red },
	}
end

return M
