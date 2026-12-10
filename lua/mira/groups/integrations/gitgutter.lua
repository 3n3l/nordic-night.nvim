local M = {}

M.url = "https://github.com/airblade/vim-gitgutter"

function M.get()
	return {
		GitGutterAdd = { fg = CLRS.green },
		GitGutterChange = { fg = CLRS.yellow },
		GitGutterDelete = { fg = CLRS.red },
		GitGutterAddLineNr = { fg = CLRS.green },
		GitGutterChangeLineNr = { fg = CLRS.yellow },
		GitGutterDeleteLineNr = { fg = CLRS.red },
	}
end

return M
