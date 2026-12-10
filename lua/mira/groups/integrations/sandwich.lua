local M = {}

M.url = "https://github.com/machakann/vim-sandwich"

function M.get()
	return {
		OperatorSandwichAdd = { bg = CLRS.blue, fg = CLRS.base },
		OperatorSandwichBuns = { bg = CLRS.blue, fg = CLRS.base },
		OperatorSandwichChange = { bg = CLRS.blue, fg = CLRS.base },
		OperatorSandwichDelete = { bg = CLRS.blue, fg = CLRS.base },
	}
end

return M
