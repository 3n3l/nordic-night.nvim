local M = {}

M.url = "https://github.com/airblade/vim-gitgutter"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		GitGutterAdd = { fg = palette.green },
		GitGutterChange = { fg = palette.yellow },
		GitGutterDelete = { fg = palette.red },
		GitGutterAddLineNr = { fg = palette.green },
		GitGutterChangeLineNr = { fg = palette.yellow },
		GitGutterDeleteLineNr = { fg = palette.red },
	}
end

return M
