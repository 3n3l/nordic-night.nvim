local M = {}

M.url = "https://github.com/folke/flash.nvim"

function M.get()
	local bg = C.transparent and P.none or P.base
	return {
		FlashBackdrop = { fg = P.overlay0 },
		FlashLabel = { fg = P.green, bg = bg, style = { "bold" } },
		FlashMatch = { fg = P.lavender, bg = bg },
		FlashCurrent = { fg = P.peach, bg = bg },
		FlashPrompt = { link = "NormalFloat" },
	}
end

return M
