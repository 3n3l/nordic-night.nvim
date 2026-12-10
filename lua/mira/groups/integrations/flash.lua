local M = {}

M.url = "https://github.com/folke/flash.nvim"

function M.get()
	local bg = OPTS.transparent and CLRS.none or CLRS.base
	return {
		FlashBackdrop = { fg = CLRS.overlay0 },
		FlashLabel = { fg = CLRS.green, bg = bg, style = { "bold" } },
		FlashMatch = { fg = CLRS.lavender, bg = bg },
		FlashCurrent = { fg = CLRS.peach, bg = bg },
		FlashPrompt = { link = "NormalFloat" },
	}
end

return M
