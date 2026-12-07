local M = {}

M.url = "https://github.com/DanilaMihailov/beacon.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		Beacon = { bg = palette.blue },
	}
end

return M
