local M = {}

M.url = "https://github.com/mason-org/mason.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local bg = config.transparent and palette.none or palette.lavender
	local fg = config.transparent and palette.lavender or palette.base

	local secondary_bg = config.transparent and palette.none or palette.blue
	local secondary_fg = config.transparent and palette.blue or palette.base

	local muted_bg = config.transparent and palette.none or palette.overlay0
	local muted_fg = config.transparent and palette.overlay0 or palette.base

	return {
		MasonHeader = { fg = fg, bg = bg, style = { "bold" } },
		MasonHeaderSecondary = { fg = secondary_fg, bg = secondary_bg, style = { "bold" } },

		MasonHighlight = { fg = palette.green },
		MasonHighlightBlock = {
			bg = config.transparent and palette.none or palette.green,
			fg = config.transparent and palette.green or palette.base,
		},
		MasonHighlightBlockBold = { bg = secondary_bg, fg = secondary_fg, bold = true },

		MasonHighlightSecondary = { fg = palette.mauve },
		MasonHighlightBlockSecondary = { fg = secondary_fg, bg = secondary_bg },
		MasonHighlightBlockBoldSecondary = { fg = fg, bg = bg, bold = true },

		MasonMuted = { fg = palette.overlay0 },
		MasonMutedBlock = { bg = muted_bg, fg = muted_fg },
		MasonMutedBlockBold = { bg = palette.yellow, fg = palette.base, bold = true },

		MasonError = { fg = palette.red },

		MasonHeading = { fg = palette.lavender, bold = true },
	}
end

return M
