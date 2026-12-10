local M = {}

M.url = "https://github.com/hrsh7th/nvim-cmp"

function M.get()
	return {
		CmpItemAbbr = { fg = CLRS.overlay2 },
		CmpItemAbbrDeprecated = { fg = CLRS.overlay0, style = { "strikethrough" } },
		CmpItemKind = { fg = CLRS.blue },
		CmpItemMenu = { fg = CLRS.text },
		CmpItemAbbrMatch = { fg = CLRS.text, style = { "bold" } },
		CmpItemAbbrMatchFuzzy = { fg = CLRS.text, style = { "bold" } },

		-- kind support
		CmpItemKindSnippet = { fg = CLRS.mauve },
		CmpItemKindKeyword = { fg = CLRS.red },
		CmpItemKindText = { fg = CLRS.teal },
		CmpItemKindMethod = { fg = CLRS.blue },
		CmpItemKindConstructor = { fg = CLRS.blue },
		CmpItemKindFunction = { fg = CLRS.blue },
		CmpItemKindFolder = { fg = CLRS.blue },
		CmpItemKindModule = { fg = CLRS.blue },
		CmpItemKindConstant = { fg = CLRS.peach },
		CmpItemKindField = { fg = CLRS.green },
		CmpItemKindProperty = { fg = CLRS.green },
		CmpItemKindEnum = { fg = CLRS.green },
		CmpItemKindUnit = { fg = CLRS.green },
		CmpItemKindClass = { fg = CLRS.yellow },
		CmpItemKindVariable = { fg = CLRS.flamingo },
		CmpItemKindFile = { fg = CLRS.blue },
		CmpItemKindInterface = { fg = CLRS.yellow },
		CmpItemKindColor = { fg = CLRS.red },
		CmpItemKindReference = { fg = CLRS.red },
		CmpItemKindEnumMember = { fg = CLRS.red },
		CmpItemKindStruct = { fg = CLRS.blue },
		CmpItemKindValue = { fg = CLRS.peach },
		CmpItemKindEvent = { fg = CLRS.blue },
		CmpItemKindOperator = { fg = CLRS.blue },
		CmpItemKindTypeParameter = { fg = CLRS.blue },
		CmpItemKindCopilot = { fg = CLRS.teal },
	}
end

return M
