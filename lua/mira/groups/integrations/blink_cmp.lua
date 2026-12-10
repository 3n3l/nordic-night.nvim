local M = {}

M.url = "https://github.com/saghen/blink.cmp"

function M.get()
	return {
		BlinkCmpLabel = { fg = P.overlay2 },
		BlinkCmpLabelDeprecated = { fg = P.overlay0, style = { "strikethrough" } },
		BlinkCmpKind = { fg = P.blue },
		BlinkCmpMenu = { link = "Pmenu" },
		BlinkCmpDoc = { link = "NormalFloat" },
		BlinkCmpLabelMatch = { link = "PmenuMatch" },
		BlinkCmpMenuSelection = { bg = P.surface1, style = { "bold" } },
		BlinkCmpScrollBarGutter = { bg = P.surface1 },
		BlinkCmpScrollBarThumb = { bg = P.overlay0 },
		BlinkCmpLabelDescription = { link = "PmenuExtra" },
		BlinkCmpLabelDetail = { link = "PmenuExtra" },
		BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },

		BlinkCmpKindText = { fg = P.green },
		BlinkCmpKindMethod = { fg = P.blue },
		BlinkCmpKindFunction = { fg = P.blue },
		BlinkCmpKindConstructor = { fg = P.blue },
		BlinkCmpKindField = { fg = P.green },
		BlinkCmpKindVariable = { fg = P.flamingo },
		BlinkCmpKindClass = { fg = P.yellow },
		BlinkCmpKindInterface = { fg = P.yellow },
		BlinkCmpKindModule = { fg = P.blue },
		BlinkCmpKindProperty = { fg = P.blue },
		BlinkCmpKindUnit = { fg = P.green },
		BlinkCmpKindValue = { fg = P.peach },
		BlinkCmpKindEnum = { fg = P.yellow },
		BlinkCmpKindKeyword = { fg = P.mauve },
		BlinkCmpKindSnippet = { fg = P.flamingo },
		BlinkCmpKindColor = { fg = P.red },
		BlinkCmpKindFile = { fg = P.blue },
		BlinkCmpKindReference = { fg = P.red },
		BlinkCmpKindFolder = { fg = P.blue },
		BlinkCmpKindEnumMember = { fg = P.teal },
		BlinkCmpKindConstant = { fg = P.peach },
		BlinkCmpKindStruct = { fg = P.blue },
		BlinkCmpKindEvent = { fg = P.blue },
		BlinkCmpKindOperator = { fg = P.sky },
		BlinkCmpKindTypeParameter = { fg = P.maroon },
		BlinkCmpKindCopilot = { fg = P.teal },
	}
end

return M
