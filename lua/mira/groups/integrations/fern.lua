local M = {}

M.url = "https://github.com/lambdalisue/vim-fern"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		FernBranchText = { fg = palette.blue },
	}
end

return M
