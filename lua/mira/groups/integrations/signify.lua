local M = {}

M.url = "https://github.com/mhinz/vim-signify"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		SignifySignAdd = { fg = palette.green },
		SignifySignChange = { fg = palette.yellow },
		SignifySignDelete = { fg = palette.red },
	}
end

return M
