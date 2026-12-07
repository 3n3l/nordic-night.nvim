local M = {}

M.url = "https://github.com/MagicDuck/grug-far.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		GrugFarResultsMatch = { link = "IncSearch" },
	}
end

return M
