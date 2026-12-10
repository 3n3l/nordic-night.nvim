local M = {}

M.url = "https://github.com/yetone/avante.nvim"

function M.get()
	return {
		-- titles
		AvanteTitle = { fg = CLRS.lavender },
		AvanteReversedTitle = { fg = CLRS.lavender },

		AvanteSubtitle = { fg = CLRS.peach },
		AvanteReversedSubtitle = { fg = CLRS.peach },

		AvanteThirdTitle = { fg = CLRS.blue },
		AvanteReversedThirdTitle = { fg = CLRS.blue },

		-- hints
		AvanteInlineHint = { fg = CLRS.overlay0 },
		AvantePopupHint = { fg = CLRS.overlay0 },
		AvanteAnnotation = { fg = CLRS.overlay0 },
		AvanteSuggestion = { fg = CLRS.overlay0 },

		-- conflicts
		AvanteConflictCurrent = { bg = OPTS.transparent and CLRS.none or CLRS.mantle, fg = CLRS.green },
		AvanteConflictCurrentLabel = { bg = OPTS.transparent and CLRS.none or CLRS.mantle, fg = CLRS.green },

		AvanteConflictIncoming = { bg = OPTS.transparent and CLRS.none or CLRS.mantle, fg = CLRS.blue },
		AvanteConflictIncomingLabel = { bg = OPTS.transparent and CLRS.none or CLRS.mantle, fg = CLRS.blue },

		AvanteConflictAncestor = { bg = OPTS.transparent and CLRS.none or CLRS.mantle, fg = CLRS.teal },
		AvanteConflictAncestorLabel = { bg = OPTS.transparent and CLRS.none or CLRS.mantle, fg = CLRS.teal },

		AvanteToBeDeleted = { bg = OPTS.transparent and CLRS.none or CLRS.mantle, fg = CLRS.red },

		AvanteSidebarWinSeparator = { link = "WinSeparator" },

		AvantePromptInput = { link = "FloatNormal" },

		AvantePromptInputBorder = { link = "FloatBorder" },
	}
end

return M
