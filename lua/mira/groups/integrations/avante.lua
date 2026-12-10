local M = {}

M.url = "https://github.com/yetone/avante.nvim"

function M.get()
	return {
		-- titles
		AvanteTitle = { fg = P.lavender },
		AvanteReversedTitle = { fg = P.lavender },

		AvanteSubtitle = { fg = P.peach },
		AvanteReversedSubtitle = { fg = P.peach },

		AvanteThirdTitle = { fg = P.blue },
		AvanteReversedThirdTitle = { fg = P.blue },

		-- hints
		AvanteInlineHint = { fg = P.overlay0 },
		AvantePopupHint = { fg = P.overlay0 },
		AvanteAnnotation = { fg = P.overlay0 },
		AvanteSuggestion = { fg = P.overlay0 },

		-- conflicts
		AvanteConflictCurrent = { bg = C.transparent and P.none or P.mantle, fg = P.green },
		AvanteConflictCurrentLabel = { bg = C.transparent and P.none or P.mantle, fg = P.green },

		AvanteConflictIncoming = { bg = C.transparent and P.none or P.mantle, fg = P.blue },
		AvanteConflictIncomingLabel = { bg = C.transparent and P.none or P.mantle, fg = P.blue },

		AvanteConflictAncestor = { bg = C.transparent and P.none or P.mantle, fg = P.teal },
		AvanteConflictAncestorLabel = { bg = C.transparent and P.none or P.mantle, fg = P.teal },

		AvanteToBeDeleted = { bg = C.transparent and P.none or P.mantle, fg = P.red },

		AvanteSidebarWinSeparator = { link = "WinSeparator" },

		AvantePromptInput = { link = "FloatNormal" },

		AvantePromptInputBorder = { link = "FloatBorder" },
	}
end

return M
