local M = {}

M.url = "https://github.com/airblade/vim-gitgutter"

function M.get()
	return {
		GitGutterAdd = { fg = P.green },
		GitGutterChange = { fg = P.yellow },
		GitGutterDelete = { fg = P.red },
		GitGutterAddLineNr = { fg = P.green },
		GitGutterChangeLineNr = { fg = P.yellow },
		GitGutterDeleteLineNr = { fg = P.red },
	}
end

return M
