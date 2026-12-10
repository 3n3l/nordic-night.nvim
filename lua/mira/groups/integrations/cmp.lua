local M = {}

M.url = "https://github.com/hrsh7th/nvim-cmp"

function M.get()
	return {
		CmpItemAbbr = { fg = P.overlay2 },
		CmpItemAbbrDeprecated = { fg = P.overlay0, style = { "strikethrough" } },
		CmpItemKind = { fg = P.blue },
		CmpItemMenu = { fg = P.text },
		CmpItemAbbrMatch = { fg = P.text, style = { "bold" } },
		CmpItemAbbrMatchFuzzy = { fg = P.text, style = { "bold" } },

		-- kind support
		CmpItemKindSnippet = { fg = P.mauve },
		CmpItemKindKeyword = { fg = P.red },
		CmpItemKindText = { fg = P.teal },
		CmpItemKindMethod = { fg = P.blue },
		CmpItemKindConstructor = { fg = P.blue },
		CmpItemKindFunction = { fg = P.blue },
		CmpItemKindFolder = { fg = P.blue },
		CmpItemKindModule = { fg = P.blue },
		CmpItemKindConstant = { fg = P.peach },
		CmpItemKindField = { fg = P.green },
		CmpItemKindProperty = { fg = P.green },
		CmpItemKindEnum = { fg = P.green },
		CmpItemKindUnit = { fg = P.green },
		CmpItemKindClass = { fg = P.yellow },
		CmpItemKindVariable = { fg = P.flamingo },
		CmpItemKindFile = { fg = P.blue },
		CmpItemKindInterface = { fg = P.yellow },
		CmpItemKindColor = { fg = P.red },
		CmpItemKindReference = { fg = P.red },
		CmpItemKindEnumMember = { fg = P.red },
		CmpItemKindStruct = { fg = P.blue },
		CmpItemKindValue = { fg = P.peach },
		CmpItemKindEvent = { fg = P.blue },
		CmpItemKindOperator = { fg = P.blue },
		CmpItemKindTypeParameter = { fg = P.blue },
		CmpItemKindCopilot = { fg = P.teal },
	}
end

return M
