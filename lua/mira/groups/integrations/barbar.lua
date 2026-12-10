local M = {}

M.url = "https://github.com/romgrk/barbar.nvim"

function M.get()
	return {
		BufferCurrent = { bg = P.surface1, fg = P.text },
		BufferCurrentIndex = { bg = P.surface1, fg = P.blue },
		BufferCurrentMod = { bg = P.surface1, fg = P.yellow },
		BufferCurrentSign = { bg = P.surface1, fg = P.blue },
		BufferCurrentTarget = { bg = P.surface1, fg = P.red },
		BufferVisible = { bg = P.mantle, fg = P.text },
		BufferVisibleIndex = { bg = P.mantle, fg = P.blue },
		BufferVisibleMod = { bg = P.mantle, fg = P.yellow },
		BufferVisibleSign = { bg = P.mantle, fg = P.blue },
		BufferVisibleTarget = { bg = P.mantle, fg = P.red },
		BufferInactive = { bg = P.mantle, fg = P.overlay0 },
		BufferInactiveIndex = { bg = P.mantle, fg = P.overlay0 },
		BufferInactiveMod = { bg = P.mantle, fg = P.yellow },
		BufferInactiveSign = { bg = P.mantle, fg = P.blue },
		BufferInactiveTarget = { bg = P.mantle, fg = P.red },
		BufferTabpages = { bg = P.mantle, fg = P.none },
		BufferTabpage = { bg = P.mantle, fg = P.blue },
	}
end

return M
