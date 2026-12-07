local M = {}

M.url = "https://github.com/nvim-telekasten/telekasten.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		tkLink = { fg = palette.blue },
		tkBrackets = { fg = palette.pink },
		tkTag = { fg = palette.sky },
	}
end

return M
