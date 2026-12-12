local M = {}

M.url = "https://github.com/lambdalisue/vim-fern"

function M.get()
	return {
		FernBranchText = { fg = CLRS.blue },
	}
end

return M
