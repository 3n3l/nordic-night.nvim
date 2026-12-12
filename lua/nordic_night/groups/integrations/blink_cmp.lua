local M = {}

M.url = "https://github.com/saghen/blink.cmp"

function M.get()
	return {
		BlinkCmpLabel = { fg = CLRS.overlay2 },
		BlinkCmpLabelDeprecated = { fg = CLRS.overlay0, style = { "strikethrough" } },
		BlinkCmpKind = { fg = CLRS.blue },
		BlinkCmpMenu = { link = "Pmenu" },
		BlinkCmpDoc = { link = "NormalFloat" },
		BlinkCmpLabelMatch = { link = "PmenuMatch" },
		BlinkCmpMenuSelection = { bg = CLRS.surface1, style = { "bold" } },
		BlinkCmpScrollBarGutter = { bg = CLRS.surface1 },
		BlinkCmpScrollBarThumb = { bg = CLRS.overlay0 },
		BlinkCmpLabelDescription = { link = "PmenuExtra" },
		BlinkCmpLabelDetail = { link = "PmenuExtra" },
		BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },

		BlinkCmpKindText = { fg = CLRS.green },
		BlinkCmpKindMethod = { fg = CLRS.blue },
		BlinkCmpKindFunction = { fg = CLRS.blue },
		BlinkCmpKindConstructor = { fg = CLRS.blue },
		BlinkCmpKindField = { fg = CLRS.green },
		BlinkCmpKindVariable = { fg = CLRS.flamingo },
		BlinkCmpKindClass = { fg = CLRS.yellow },
		BlinkCmpKindInterface = { fg = CLRS.yellow },
		BlinkCmpKindModule = { fg = CLRS.blue },
		BlinkCmpKindProperty = { fg = CLRS.blue },
		BlinkCmpKindUnit = { fg = CLRS.green },
		BlinkCmpKindValue = { fg = CLRS.peach },
		BlinkCmpKindEnum = { fg = CLRS.yellow },
		BlinkCmpKindKeyword = { fg = CLRS.mauve },
		BlinkCmpKindSnippet = { fg = CLRS.flamingo },
		BlinkCmpKindColor = { fg = CLRS.red },
		BlinkCmpKindFile = { fg = CLRS.blue },
		BlinkCmpKindReference = { fg = CLRS.red },
		BlinkCmpKindFolder = { fg = CLRS.blue },
		BlinkCmpKindEnumMember = { fg = CLRS.teal },
		BlinkCmpKindConstant = { fg = CLRS.peach },
		BlinkCmpKindStruct = { fg = CLRS.blue },
		BlinkCmpKindEvent = { fg = CLRS.blue },
		BlinkCmpKindOperator = { fg = CLRS.sky },
		BlinkCmpKindTypeParameter = { fg = CLRS.maroon },
		BlinkCmpKindCopilot = { fg = CLRS.teal },
	}
end

return M
