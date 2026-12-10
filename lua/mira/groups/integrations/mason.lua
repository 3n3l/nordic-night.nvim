local M = {}

M.url = "https://github.com/mason-org/mason.nvim"

function M.get()
	local bg = C.transparent and P.none or P.lavender
	local fg = C.transparent and P.lavender or P.base

	local secondary_bg = C.transparent and P.none or P.blue
	local secondary_fg = C.transparent and P.blue or P.base

	local muted_bg = C.transparent and P.none or P.overlay0
	local muted_fg = C.transparent and P.overlay0 or P.base

	return {
		MasonHeader = { fg = fg, bg = bg, style = { "bold" } },
		MasonHeaderSecondary = { fg = secondary_fg, bg = secondary_bg, style = { "bold" } },

		MasonHighlight = { fg = P.green },
		MasonHighlightBlock = {
			bg = C.transparent and P.none or P.green,
			fg = C.transparent and P.green or P.base,
		},
		MasonHighlightBlockBold = { bg = secondary_bg, fg = secondary_fg, bold = true },

		MasonHighlightSecondary = { fg = P.mauve },
		MasonHighlightBlockSecondary = { fg = secondary_fg, bg = secondary_bg },
		MasonHighlightBlockBoldSecondary = { fg = fg, bg = bg, bold = true },

		MasonMuted = { fg = P.overlay0 },
		MasonMutedBlock = { bg = muted_bg, fg = muted_fg },
		MasonMutedBlockBold = { bg = P.yellow, fg = P.base, bold = true },

		MasonError = { fg = P.red },

		MasonHeading = { fg = P.lavender, bold = true },
	}
end

return M
