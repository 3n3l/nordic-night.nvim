local M = {}

M.url = "https://github.com/romgrk/barbar.nvim"

function M.get()
	return {
		BufferCurrent = { bg = CLRS.surface1, fg = CLRS.text },
		BufferCurrentIndex = { bg = CLRS.surface1, fg = CLRS.blue },
		BufferCurrentMod = { bg = CLRS.surface1, fg = CLRS.yellow },
		BufferCurrentSign = { bg = CLRS.surface1, fg = CLRS.blue },
		BufferCurrentTarget = { bg = CLRS.surface1, fg = CLRS.red },
		BufferVisible = { bg = CLRS.mantle, fg = CLRS.text },
		BufferVisibleIndex = { bg = CLRS.mantle, fg = CLRS.blue },
		BufferVisibleMod = { bg = CLRS.mantle, fg = CLRS.yellow },
		BufferVisibleSign = { bg = CLRS.mantle, fg = CLRS.blue },
		BufferVisibleTarget = { bg = CLRS.mantle, fg = CLRS.red },
		BufferInactive = { bg = CLRS.mantle, fg = CLRS.overlay0 },
		BufferInactiveIndex = { bg = CLRS.mantle, fg = CLRS.overlay0 },
		BufferInactiveMod = { bg = CLRS.mantle, fg = CLRS.yellow },
		BufferInactiveSign = { bg = CLRS.mantle, fg = CLRS.blue },
		BufferInactiveTarget = { bg = CLRS.mantle, fg = CLRS.red },
		BufferTabpages = { bg = CLRS.mantle, fg = CLRS.none },
		BufferTabpage = { bg = CLRS.mantle, fg = CLRS.blue },
	}
end

return M
