local M = {}

M.url = "https://github.com/justinmk/vim-sneak"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		Sneak = { fg = palette.overlay2, bg = palette.pink },
		SneakScope = { bg = palette.text },
	}
end

return M
