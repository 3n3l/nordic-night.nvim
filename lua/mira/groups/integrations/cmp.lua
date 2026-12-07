local M = {}

M.url = "https://github.com/hrsh7th/nvim-cmp"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		CmpItemAbbr = { fg = palette.overlay2 },
		CmpItemAbbrDeprecated = { fg = palette.overlay0, style = { "strikethrough" } },
		CmpItemKind = { fg = palette.blue },
		CmpItemMenu = { fg = palette.text },
		CmpItemAbbrMatch = { fg = palette.text, style = { "bold" } },
		CmpItemAbbrMatchFuzzy = { fg = palette.text, style = { "bold" } },

		-- kind support
		CmpItemKindSnippet = { fg = palette.mauve },
		CmpItemKindKeyword = { fg = palette.red },
		CmpItemKindText = { fg = palette.teal },
		CmpItemKindMethod = { fg = palette.blue },
		CmpItemKindConstructor = { fg = palette.blue },
		CmpItemKindFunction = { fg = palette.blue },
		CmpItemKindFolder = { fg = palette.blue },
		CmpItemKindModule = { fg = palette.blue },
		CmpItemKindConstant = { fg = palette.peach },
		CmpItemKindField = { fg = palette.green },
		CmpItemKindProperty = { fg = palette.green },
		CmpItemKindEnum = { fg = palette.green },
		CmpItemKindUnit = { fg = palette.green },
		CmpItemKindClass = { fg = palette.yellow },
		CmpItemKindVariable = { fg = palette.flamingo },
		CmpItemKindFile = { fg = palette.blue },
		CmpItemKindInterface = { fg = palette.yellow },
		CmpItemKindColor = { fg = palette.red },
		CmpItemKindReference = { fg = palette.red },
		CmpItemKindEnumMember = { fg = palette.red },
		CmpItemKindStruct = { fg = palette.blue },
		CmpItemKindValue = { fg = palette.peach },
		CmpItemKindEvent = { fg = palette.blue },
		CmpItemKindOperator = { fg = palette.blue },
		CmpItemKindTypeParameter = { fg = palette.blue },
		CmpItemKindCopilot = { fg = palette.teal },
	}
end

return M
