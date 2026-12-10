local M = {}

M.url = "https://github.com/mason-org/mason.nvim"

function M.get()
	local bg = OPTS.transparent and CLRS.none or CLRS.lavender
	local fg = OPTS.transparent and CLRS.lavender or CLRS.base

	local secondary_bg = OPTS.transparent and CLRS.none or CLRS.blue
	local secondary_fg = OPTS.transparent and CLRS.blue or CLRS.base

	local muted_bg = OPTS.transparent and CLRS.none or CLRS.overlay0
	local muted_fg = OPTS.transparent and CLRS.overlay0 or CLRS.base

	return {
		MasonHeader = { fg = fg, bg = bg, style = { "bold" } },
		MasonHeaderSecondary = { fg = secondary_fg, bg = secondary_bg, style = { "bold" } },

		MasonHighlight = { fg = CLRS.green },
		MasonHighlightBlock = {
			bg = OPTS.transparent and CLRS.none or CLRS.green,
			fg = OPTS.transparent and CLRS.green or CLRS.base,
		},
		MasonHighlightBlockBold = { bg = secondary_bg, fg = secondary_fg, bold = true },

		MasonHighlightSecondary = { fg = CLRS.mauve },
		MasonHighlightBlockSecondary = { fg = secondary_fg, bg = secondary_bg },
		MasonHighlightBlockBoldSecondary = { fg = fg, bg = bg, bold = true },

		MasonMuted = { fg = CLRS.overlay0 },
		MasonMutedBlock = { bg = muted_bg, fg = muted_fg },
		MasonMutedBlockBold = { bg = CLRS.yellow, fg = CLRS.base, bold = true },

		MasonError = { fg = CLRS.red },

		MasonHeading = { fg = CLRS.lavender, bold = true },
	}
end

return M
