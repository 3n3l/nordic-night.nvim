local M = {}

M.url = "https://github.com/machakann/vim-sandwich"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		OperatorSandwichAdd = { bg = palette.blue, fg = palette.base },
		OperatorSandwichBuns = { bg = palette.blue, fg = palette.base },
		OperatorSandwichChange = { bg = palette.blue, fg = palette.base },
		OperatorSandwichDelete = { bg = palette.blue, fg = palette.base },
	}
end

return M
