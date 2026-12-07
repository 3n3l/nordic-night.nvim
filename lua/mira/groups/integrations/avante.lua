local M = {}

M.url = "https://github.com/yetone/avante.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local rounded = config.integrations.avante.windows_sidebar_header_rounded
	return {
		-- titles
		AvanteTitle = rounded and { bg = palette.lavender, fg = palette.base } or { fg = palette.lavender },
		AvanteReversedTitle = rounded and { bg = palette.none, fg = palette.lavender } or { fg = palette.lavender },

		AvanteSubtitle = rounded and { bg = palette.peach, fg = palette.base } or { fg = palette.peach },
		AvanteReversedSubtitle = rounded and { bg = palette.none, fg = palette.peach } or { fg = palette.peach },

		AvanteThirdTitle = rounded and { bg = palette.blue, fg = palette.base } or { fg = palette.blue },
		AvanteReversedThirdTitle = rounded and { bg = palette.none, fg = palette.blue } or { fg = palette.blue },

		-- hints
		AvanteInlineHint = { fg = palette.overlay0 },
		AvantePopupHint = { fg = palette.overlay0 },
		AvanteAnnotation = { fg = palette.overlay0 },
		AvanteSuggestion = { fg = palette.overlay0 },

		-- conflicts
		AvanteConflictCurrent = {
			bg = config.transparent and palette.none or palette.mantle,
			fg = palette.green,
		},
		AvanteConflictCurrentLabel = {
			bg = config.transparent and palette.none or palette.mantle,
			fg = palette.green,
		},

		AvanteConflictIncoming = {
			bg = config.transparent and palette.none or palette.mantle,
			fg = palette.blue,
		},
		AvanteConflictIncomingLabel = {
			bg = config.transparent and palette.none or palette.mantle,
			fg = palette.blue,
		},

		AvanteConflictAncestor = {
			bg = config.transparent and palette.none or palette.mantle,
			fg = palette.teal,
		},
		AvanteConflictAncestorLabel = {
			bg = config.transparent and palette.none or palette.mantle,
			fg = palette.teal,
		},

		AvanteToBeDeleted = {
			bg = config.transparent and palette.none or palette.mantle,
			fg = palette.red,
		},

		AvanteSidebarWinSeparator = {
			link = "WinSeparator",
		},

		AvantePromptInput = {
			link = "FloatNormal",
		},

		AvantePromptInputBorder = {
			link = "FloatBorder",
		},
	}
end

return M
