local M = {}

M.url = "https://github.com/romgrk/barbar.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		BufferCurrent = { bg = palette.surface1, fg = palette.text },
		BufferCurrentIndex = { bg = palette.surface1, fg = palette.blue },
		BufferCurrentMod = { bg = palette.surface1, fg = palette.yellow },
		BufferCurrentSign = { bg = palette.surface1, fg = palette.blue },
		BufferCurrentTarget = { bg = palette.surface1, fg = palette.red },
		BufferVisible = { bg = palette.mantle, fg = palette.text },
		BufferVisibleIndex = { bg = palette.mantle, fg = palette.blue },
		BufferVisibleMod = { bg = palette.mantle, fg = palette.yellow },
		BufferVisibleSign = { bg = palette.mantle, fg = palette.blue },
		BufferVisibleTarget = { bg = palette.mantle, fg = palette.red },
		BufferInactive = { bg = palette.mantle, fg = palette.overlay0 },
		BufferInactiveIndex = { bg = palette.mantle, fg = palette.overlay0 },
		BufferInactiveMod = { bg = palette.mantle, fg = palette.yellow },
		BufferInactiveSign = { bg = palette.mantle, fg = palette.blue },
		BufferInactiveTarget = { bg = palette.mantle, fg = palette.red },
		BufferTabpages = { bg = palette.mantle, fg = palette.none },
		BufferTabpage = { bg = palette.mantle, fg = palette.blue },
	}
end

return M
