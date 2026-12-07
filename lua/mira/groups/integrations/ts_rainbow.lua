local M = {}

M.url = "https://github.com/HiPhish/nvim-ts-rainbow"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		rainbowcol1 = { fg = palette.red },
		rainbowcol2 = { fg = palette.teal },
		rainbowcol3 = { fg = palette.yellow },
		rainbowcol4 = { fg = palette.blue },
		rainbowcol5 = { fg = palette.pink },
		rainbowcol6 = { fg = palette.flamingo },
		rainbowcol7 = { fg = palette.green },
	}
end

return M
