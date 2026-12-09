local M = {}

M.url = "https://github.com/yetone/avante.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		-- titles
		AvanteTitle = { fg = palette.lavender },
		AvanteReversedTitle = { fg = palette.lavender },

		AvanteSubtitle = { fg = palette.peach },
		AvanteReversedSubtitle = { fg = palette.peach },

		AvanteThirdTitle = { fg = palette.blue },
		AvanteReversedThirdTitle = { fg = palette.blue },

		-- hints
		AvanteInlineHint = { fg = palette.overlay0 },
		AvantePopupHint = { fg = palette.overlay0 },
		AvanteAnnotation = { fg = palette.overlay0 },
		AvanteSuggestion = { fg = palette.overlay0 },

		-- conflicts
		AvanteConflictCurrent = { bg = config.transparent and palette.none or palette.mantle, fg = palette.green },
		AvanteConflictCurrentLabel = { bg = config.transparent and palette.none or palette.mantle, fg = palette.green },

		AvanteConflictIncoming = { bg = config.transparent and palette.none or palette.mantle, fg = palette.blue },
		AvanteConflictIncomingLabel = { bg = config.transparent and palette.none or palette.mantle, fg = palette.blue },

		AvanteConflictAncestor = { bg = config.transparent and palette.none or palette.mantle, fg = palette.teal },
		AvanteConflictAncestorLabel = { bg = config.transparent and palette.none or palette.mantle, fg = palette.teal },

		AvanteToBeDeleted = { bg = config.transparent and palette.none or palette.mantle, fg = palette.red },

		AvanteSidebarWinSeparator = { link = "WinSeparator" },

		AvantePromptInput = { link = "FloatNormal" },

		AvantePromptInputBorder = { link = "FloatBorder" },
	}
end

return M
