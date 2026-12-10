local M = {}

M.url = "https://github.com/machakann/vim-sandwich"

function M.get()
	return {
		OperatorSandwichAdd = { bg = P.blue, fg = P.base },
		OperatorSandwichBuns = { bg = P.blue, fg = P.base },
		OperatorSandwichChange = { bg = P.blue, fg = P.base },
		OperatorSandwichDelete = { bg = P.blue, fg = P.base },
	}
end

return M
